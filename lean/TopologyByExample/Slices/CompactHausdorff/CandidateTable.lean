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
def projection (i : Fin 28) : Fin 303 := (if i.val < 14 then (if i.val < 7 then (if i.val < 3 then (if i.val < 1 then ⟨100, of_decide_eq_true rfl⟩ else (if i.val < 2 then ⟨70, of_decide_eq_true rfl⟩ else ⟨30, of_decide_eq_true rfl⟩)) else (if i.val < 5 then (if i.val < 4 then ⟨296, of_decide_eq_true rfl⟩ else ⟨179, of_decide_eq_true rfl⟩) else (if i.val < 6 then ⟨229, of_decide_eq_true rfl⟩ else ⟨57, of_decide_eq_true rfl⟩))) else (if i.val < 10 then (if i.val < 8 then ⟨105, of_decide_eq_true rfl⟩ else (if i.val < 9 then ⟨107, of_decide_eq_true rfl⟩ else ⟨230, of_decide_eq_true rfl⟩)) else (if i.val < 12 then (if i.val < 11 then ⟨69, of_decide_eq_true rfl⟩ else ⟨211, of_decide_eq_true rfl⟩) else (if i.val < 13 then ⟨231, of_decide_eq_true rfl⟩ else ⟨124, of_decide_eq_true rfl⟩)))) else (if i.val < 21 then (if i.val < 17 then (if i.val < 15 then ⟨51, of_decide_eq_true rfl⟩ else (if i.val < 16 then ⟨200, of_decide_eq_true rfl⟩ else ⟨129, of_decide_eq_true rfl⟩)) else (if i.val < 19 then (if i.val < 18 then ⟨47, of_decide_eq_true rfl⟩ else ⟨131, of_decide_eq_true rfl⟩) else (if i.val < 20 then ⟨219, of_decide_eq_true rfl⟩ else ⟨299, of_decide_eq_true rfl⟩))) else (if i.val < 24 then (if i.val < 22 then ⟨94, of_decide_eq_true rfl⟩ else (if i.val < 23 then ⟨95, of_decide_eq_true rfl⟩ else ⟨151, of_decide_eq_true rfl⟩)) else (if i.val < 26 then (if i.val < 25 then ⟨86, of_decide_eq_true rfl⟩ else ⟨87, of_decide_eq_true rfl⟩) else (if i.val < 27 then ⟨55, of_decide_eq_true rfl⟩ else ⟨50, of_decide_eq_true rfl⟩)))))
end
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The clauses of the encoded Boolean theory, indexed in certificate order. -/
@[expose]
noncomputable def clauses (i : Fin 1651) : List (Literal 303) := (if i.val < 825 then (if i.val < 412 then (if i.val < 206 then (if i.val < 103 then (if i.val < 51 then (if i.val < 25 then (if i.val < 12 then (if i.val < 6 then (if i.val < 3 then (if i.val < 1 then [(⟨0, of_decide_eq_true rfl⟩, false), (⟨249, of_decide_eq_true rfl⟩, true)] else (if i.val < 2 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨3, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)])) else (if i.val < 4 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)] else (if i.val < 5 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)] else [(⟨3, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 9 then (if i.val < 7 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else (if i.val < 8 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)])) else (if i.val < 10 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else (if i.val < 11 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 18 then (if i.val < 15 then (if i.val < 13 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, true)] else (if i.val < 14 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] else [(⟨6, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)])) else (if i.val < 16 then [(⟨6, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, true)] else (if i.val < 17 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else [(⟨7, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 21 then (if i.val < 19 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else (if i.val < 20 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)] else [(⟨7, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, true)])) else (if i.val < 23 then (if i.val < 22 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)] else [(⟨7, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)]) else (if i.val < 24 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨264, of_decide_eq_true rfl⟩, true)] else [(⟨7, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 38 then (if i.val < 31 then (if i.val < 28 then (if i.val < 26 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else (if i.val < 27 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)])) else (if i.val < 29 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else (if i.val < 30 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 34 then (if i.val < 32 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)] else (if i.val < 33 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, true)])) else (if i.val < 36 then (if i.val < 35 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, true), (⟨94, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)]) else (if i.val < 37 then [(⟨9, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)] else [(⟨10, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 44 then (if i.val < 41 then (if i.val < 39 then [(⟨11, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)] else (if i.val < 40 then [(⟨12, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)])) else (if i.val < 42 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)] else (if i.val < 43 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 47 then (if i.val < 45 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else (if i.val < 46 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 49 then (if i.val < 48 then [(⟨15, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)] else [(⟨15, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)]) else (if i.val < 50 then [(⟨15, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else [(⟨15, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 77 then (if i.val < 64 then (if i.val < 57 then (if i.val < 54 then (if i.val < 52 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else (if i.val < 53 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨16, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)])) else (if i.val < 55 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)] else (if i.val < 56 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] else [(⟨16, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 60 then (if i.val < 58 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 59 then [(⟨18, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)] else [(⟨19, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, false)])) else (if i.val < 62 then (if i.val < 61 then [(⟨30, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else [(⟨20, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)]) else (if i.val < 63 then [(⟨20, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨21, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 70 then (if i.val < 67 then (if i.val < 65 then [(⟨266, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)] else (if i.val < 66 then [(⟨21, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)] else [(⟨21, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, true), (⟨262, of_decide_eq_true rfl⟩, true)])) else (if i.val < 68 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else (if i.val < 69 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 73 then (if i.val < 71 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)] else (if i.val < 72 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 75 then (if i.val < 74 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true), (⟨219, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)]) else (if i.val < 76 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true), (⟨219, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨47, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 90 then (if i.val < 83 then (if i.val < 80 then (if i.val < 78 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 79 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)])) else (if i.val < 81 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true)] else (if i.val < 82 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 86 then (if i.val < 84 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)] else (if i.val < 85 then [(⟨25, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)] else [(⟨25, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)])) else (if i.val < 88 then (if i.val < 87 then [(⟨26, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else [(⟨26, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, true)]) else (if i.val < 89 then [(⟨26, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else [(⟨26, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 96 then (if i.val < 93 then (if i.val < 91 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else (if i.val < 92 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false)] else [(⟨29, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, true)])) else (if i.val < 94 then [(⟨30, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else (if i.val < 95 then [(⟨30, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)] else [(⟨30, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true), (⟨31, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 99 then (if i.val < 97 then [(⟨31, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else (if i.val < 98 then [(⟨31, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨31, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false)])) else (if i.val < 101 then (if i.val < 100 then [(⟨33, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨33, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)]) else (if i.val < 102 then [(⟨58, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else [(⟨34, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 154 then (if i.val < 128 then (if i.val < 115 then (if i.val < 109 then (if i.val < 106 then (if i.val < 104 then [(⟨34, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] else (if i.val < 105 then [(⟨34, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else [(⟨34, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)])) else (if i.val < 107 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)] else (if i.val < 108 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, true)] else [(⟨36, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 112 then (if i.val < 110 then [(⟨37, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)] else (if i.val < 111 then [(⟨39, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)])) else (if i.val < 113 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)] else (if i.val < 114 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 121 then (if i.val < 118 then (if i.val < 116 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, true)] else (if i.val < 117 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)])) else (if i.val < 119 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)] else (if i.val < 120 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 124 then (if i.val < 122 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else (if i.val < 123 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)])) else (if i.val < 126 then (if i.val < 125 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)]) else (if i.val < 127 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨186, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 141 then (if i.val < 134 then (if i.val < 131 then (if i.val < 129 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, true)] else (if i.val < 130 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, true)])) else (if i.val < 132 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] else (if i.val < 133 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 137 then (if i.val < 135 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)] else (if i.val < 136 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)])) else (if i.val < 139 then (if i.val < 138 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)]) else (if i.val < 140 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] else [(⟨41, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 147 then (if i.val < 144 then (if i.val < 142 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else (if i.val < 143 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)])) else (if i.val < 145 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨244, of_decide_eq_true rfl⟩, true)] else (if i.val < 146 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 150 then (if i.val < 148 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else (if i.val < 149 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, true), (⟨296, of_decide_eq_true rfl⟩, true)])) else (if i.val < 152 then (if i.val < 151 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)]) else (if i.val < 153 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 180 then (if i.val < 167 then (if i.val < 160 then (if i.val < 157 then (if i.val < 155 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else (if i.val < 156 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)])) else (if i.val < 158 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 159 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 163 then (if i.val < 161 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else (if i.val < 162 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)])) else (if i.val < 165 then (if i.val < 164 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)]) else (if i.val < 166 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 173 then (if i.val < 170 then (if i.val < 168 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)] else (if i.val < 169 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)])) else (if i.val < 171 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)] else (if i.val < 172 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨58, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 176 then (if i.val < 174 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)] else (if i.val < 175 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨217, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨44, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])) else (if i.val < 178 then (if i.val < 177 then [(⟨44, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨44, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)]) else (if i.val < 179 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 193 then (if i.val < 186 then (if i.val < 183 then (if i.val < 181 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)] else (if i.val < 182 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)])) else (if i.val < 184 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)] else (if i.val < 185 then [(⟨47, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] else [(⟨46, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 189 then (if i.val < 187 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else (if i.val < 188 then [(⟨47, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)] else [(⟨47, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)])) else (if i.val < 191 then (if i.val < 190 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, true)]) else (if i.val < 192 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 199 then (if i.val < 196 then (if i.val < 194 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else (if i.val < 195 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)])) else (if i.val < 197 then [(⟨47, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)] else (if i.val < 198 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 202 then (if i.val < 200 then [(⟨200, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] else (if i.val < 201 then [(⟨229, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] else [(⟨216, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, true)])) else (if i.val < 204 then (if i.val < 203 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)]) else (if i.val < 205 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 309 then (if i.val < 257 then (if i.val < 231 then (if i.val < 218 then (if i.val < 212 then (if i.val < 209 then (if i.val < 207 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)] else (if i.val < 208 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)])) else (if i.val < 210 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)] else (if i.val < 211 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 215 then (if i.val < 213 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)] else (if i.val < 214 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)])) else (if i.val < 216 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)] else (if i.val < 217 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 224 then (if i.val < 221 then (if i.val < 219 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else (if i.val < 220 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)])) else (if i.val < 222 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else (if i.val < 223 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 227 then (if i.val < 225 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)] else (if i.val < 226 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)])) else (if i.val < 229 then (if i.val < 228 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)]) else (if i.val < 230 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 244 then (if i.val < 237 then (if i.val < 234 then (if i.val < 232 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, true), (⟨262, of_decide_eq_true rfl⟩, true)] else (if i.val < 233 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)])) else (if i.val < 235 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else (if i.val < 236 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false)] else [(⟨51, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 240 then (if i.val < 238 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false)] else (if i.val < 239 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, false)] else [(⟨52, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])) else (if i.val < 242 then (if i.val < 241 then [(⟨52, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨52, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)]) else (if i.val < 243 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true)] else [(⟨53, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 250 then (if i.val < 247 then (if i.val < 245 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)] else (if i.val < 246 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)] else [(⟨53, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)])) else (if i.val < 248 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨289, of_decide_eq_true rfl⟩, true)] else (if i.val < 249 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨294, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 253 then (if i.val < 251 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else (if i.val < 252 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)])) else (if i.val < 255 then (if i.val < 254 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨202, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)]) else (if i.val < 256 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 283 then (if i.val < 270 then (if i.val < 263 then (if i.val < 260 then (if i.val < 258 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else (if i.val < 259 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨56, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)])) else (if i.val < 261 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, true)] else (if i.val < 262 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 266 then (if i.val < 264 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)] else (if i.val < 265 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)])) else (if i.val < 268 then (if i.val < 267 then [(⟨57, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨57, of_decide_eq_true rfl⟩, false), (⟨292, of_decide_eq_true rfl⟩, true)]) else (if i.val < 269 then [(⟨57, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 276 then (if i.val < 273 then (if i.val < 271 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else (if i.val < 272 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)])) else (if i.val < 274 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else (if i.val < 275 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨291, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 279 then (if i.val < 277 then [(⟨60, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] else (if i.val < 278 then [(⟨60, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨61, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)])) else (if i.val < 281 then (if i.val < 280 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)]) else (if i.val < 282 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 296 then (if i.val < 289 then (if i.val < 286 then (if i.val < 284 then [(⟨62, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 285 then [(⟨62, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨62, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)])) else (if i.val < 287 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true)] else (if i.val < 288 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 292 then (if i.val < 290 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else (if i.val < 291 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)])) else (if i.val < 294 then (if i.val < 293 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)]) else (if i.val < 295 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨175, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 302 then (if i.val < 299 then (if i.val < 297 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] else (if i.val < 298 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true), (⟨72, of_decide_eq_true rfl⟩, true)])) else (if i.val < 300 then [(⟨63, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else (if i.val < 301 then [(⟨63, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 305 then (if i.val < 303 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else (if i.val < 304 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else [(⟨64, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)])) else (if i.val < 307 then (if i.val < 306 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true), (⟨58, of_decide_eq_true rfl⟩, false)]) else (if i.val < 308 then [(⟨66, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)] else [(⟨66, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 360 then (if i.val < 334 then (if i.val < 321 then (if i.val < 315 then (if i.val < 312 then (if i.val < 310 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else (if i.val < 311 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] else [(⟨67, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)])) else (if i.val < 313 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else (if i.val < 314 then [(⟨68, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨68, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 318 then (if i.val < 316 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else (if i.val < 317 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, true)])) else (if i.val < 319 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)] else (if i.val < 320 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 327 then (if i.val < 324 then (if i.val < 322 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)] else (if i.val < 323 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)])) else (if i.val < 325 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else (if i.val < 326 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 330 then (if i.val < 328 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else (if i.val < 329 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)])) else (if i.val < 332 then (if i.val < 331 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)]) else (if i.val < 333 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 347 then (if i.val < 340 then (if i.val < 337 then (if i.val < 335 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else (if i.val < 336 then [(⟨72, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨72, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false)])) else (if i.val < 338 then [(⟨74, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else (if i.val < 339 then [(⟨74, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else [(⟨76, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 343 then (if i.val < 341 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else (if i.val < 342 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false)])) else (if i.val < 345 then (if i.val < 344 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true), (⟨93, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, true)]) else (if i.val < 346 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true), (⟨242, of_decide_eq_true rfl⟩, false)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 353 then (if i.val < 350 then (if i.val < 348 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, true)] else (if i.val < 349 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨262, of_decide_eq_true rfl⟩, true), (⟨106, of_decide_eq_true rfl⟩, false)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true), (⟨53, of_decide_eq_true rfl⟩, true)])) else (if i.val < 351 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else (if i.val < 352 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 356 then (if i.val < 354 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)] else (if i.val < 355 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)])) else (if i.val < 358 then (if i.val < 357 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)]) else (if i.val < 359 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true), (⟨217, of_decide_eq_true rfl⟩, false)])))))) else (if i.val < 386 then (if i.val < 373 then (if i.val < 366 then (if i.val < 363 then (if i.val < 361 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)] else (if i.val < 362 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨106, of_decide_eq_true rfl⟩, false)])) else (if i.val < 364 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else (if i.val < 365 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 369 then (if i.val < 367 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)] else (if i.val < 368 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)])) else (if i.val < 371 then (if i.val < 370 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true), (⟨271, of_decide_eq_true rfl⟩, true)]) else (if i.val < 372 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true), (⟨242, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true), (⟨277, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 379 then (if i.val < 376 then (if i.val < 374 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true), (⟨242, of_decide_eq_true rfl⟩, true)] else (if i.val < 375 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨78, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)])) else (if i.val < 377 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)] else (if i.val < 378 then [(⟨80, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨80, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨226, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 382 then (if i.val < 380 then [(⟨81, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else (if i.val < 381 then [(⟨82, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)])) else (if i.val < 384 then (if i.val < 383 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨228, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨31, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)]) else (if i.val < 385 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 399 then (if i.val < 392 then (if i.val < 389 then (if i.val < 387 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else (if i.val < 388 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)])) else (if i.val < 390 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else (if i.val < 391 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 395 then (if i.val < 393 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else (if i.val < 394 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, true)])) else (if i.val < 397 then (if i.val < 396 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)]) else (if i.val < 398 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 405 then (if i.val < 402 then (if i.val < 400 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else (if i.val < 401 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)])) else (if i.val < 403 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, true)] else (if i.val < 404 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 408 then (if i.val < 406 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] else (if i.val < 407 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, true)])) else (if i.val < 410 then (if i.val < 409 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, true)]) else (if i.val < 411 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)]))))))))) else (if i.val < 618 then (if i.val < 515 then (if i.val < 463 then (if i.val < 437 then (if i.val < 424 then (if i.val < 418 then (if i.val < 415 then (if i.val < 413 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else (if i.val < 414 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)])) else (if i.val < 416 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] else (if i.val < 417 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨120, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 421 then (if i.val < 419 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else (if i.val < 420 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)] else [(⟨120, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)])) else (if i.val < 422 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] else (if i.val < 423 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨135, of_decide_eq_true rfl⟩, true)] else [(⟨84, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 430 then (if i.val < 427 then (if i.val < 425 then [(⟨84, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else (if i.val < 426 then [(⟨84, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true), (⟨8, of_decide_eq_true rfl⟩, true)] else [(⟨85, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, true)])) else (if i.val < 428 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false)] else (if i.val < 429 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else [(⟨86, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 433 then (if i.val < 431 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else (if i.val < 432 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨86, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])) else (if i.val < 435 then (if i.val < 434 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else [(⟨86, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true), (⟨124, of_decide_eq_true rfl⟩, true)]) else (if i.val < 436 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true), (⟨51, of_decide_eq_true rfl⟩, true)] else [(⟨86, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 450 then (if i.val < 443 then (if i.val < 440 then (if i.val < 438 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else (if i.val < 439 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)] else [(⟨87, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)])) else (if i.val < 441 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)] else (if i.val < 442 then [(⟨88, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else [(⟨88, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 446 then (if i.val < 444 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true), (⟨58, of_decide_eq_true rfl⟩, true)] else (if i.val < 445 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, true)] else [(⟨89, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)])) else (if i.val < 448 then (if i.val < 447 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true), (⟨153, of_decide_eq_true rfl⟩, true)] else [(⟨89, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true), (⟨154, of_decide_eq_true rfl⟩, true)]) else (if i.val < 449 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true), (⟨43, of_decide_eq_true rfl⟩, false)] else [(⟨89, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 456 then (if i.val < 453 then (if i.val < 451 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else (if i.val < 452 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)] else [(⟨89, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)])) else (if i.val < 454 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else (if i.val < 455 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true), (⟨217, of_decide_eq_true rfl⟩, false)] else [(⟨89, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 459 then (if i.val < 457 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else (if i.val < 458 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨89, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)])) else (if i.val < 461 then (if i.val < 460 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)]) else (if i.val < 462 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨91, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 489 then (if i.val < 476 then (if i.val < 469 then (if i.val < 466 then (if i.val < 464 then [(⟨92, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else (if i.val < 465 then [(⟨92, of_decide_eq_true rfl⟩, false), (⟨283, of_decide_eq_true rfl⟩, true)] else [(⟨94, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)])) else (if i.val < 467 then [(⟨94, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else (if i.val < 468 then [(⟨94, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨94, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 472 then (if i.val < 470 then [(⟨94, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else (if i.val < 471 then [(⟨94, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, true)] else [(⟨95, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true), (⟨51, of_decide_eq_true rfl⟩, true)])) else (if i.val < 474 then (if i.val < 473 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false)] else [(⟨95, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]) else (if i.val < 475 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 482 then (if i.val < 479 then (if i.val < 477 then [(⟨98, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 478 then [(⟨99, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨99, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)])) else (if i.val < 480 then [(⟨99, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)] else (if i.val < 481 then [(⟨99, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨99, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 485 then (if i.val < 483 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else (if i.val < 484 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])) else (if i.val < 487 then (if i.val < 486 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)]) else (if i.val < 488 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 502 then (if i.val < 495 then (if i.val < 492 then (if i.val < 490 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else (if i.val < 491 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)])) else (if i.val < 493 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, true)] else (if i.val < 494 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 498 then (if i.val < 496 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, true)] else (if i.val < 497 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)])) else (if i.val < 500 then (if i.val < 499 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)]) else (if i.val < 501 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 508 then (if i.val < 505 then (if i.val < 503 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)] else (if i.val < 504 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)])) else (if i.val < 506 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)] else (if i.val < 507 then [(⟨103, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, true)] else [(⟨103, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 511 then (if i.val < 509 then [(⟨103, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else (if i.val < 510 then [(⟨103, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨104, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)])) else (if i.val < 513 then (if i.val < 512 then [(⟨105, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)] else [(⟨105, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)]) else (if i.val < 514 then [(⟨105, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, true)] else [(⟨105, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 566 then (if i.val < 540 then (if i.val < 527 then (if i.val < 521 then (if i.val < 518 then (if i.val < 516 then [(⟨105, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)] else (if i.val < 517 then [(⟨105, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else [(⟨105, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, true)])) else (if i.val < 519 then [(⟨105, of_decide_eq_true rfl⟩, false), (⟨290, of_decide_eq_true rfl⟩, true)] else (if i.val < 520 then [(⟨105, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)] else [(⟨105, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 524 then (if i.val < 522 then [(⟨105, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else (if i.val < 523 then [(⟨266, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨105, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, true)])) else (if i.val < 525 then [(⟨105, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else (if i.val < 526 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else [(⟨105, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 533 then (if i.val < 530 then (if i.val < 528 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else (if i.val < 529 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)])) else (if i.val < 531 then [(⟨107, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)] else (if i.val < 532 then [(⟨107, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] else [(⟨108, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 536 then (if i.val < 534 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)] else (if i.val < 535 then [(⟨109, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else [(⟨109, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)])) else (if i.val < 538 then (if i.val < 537 then [(⟨109, of_decide_eq_true rfl⟩, false), (⟨253, of_decide_eq_true rfl⟩, true)] else [(⟨109, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)]) else (if i.val < 539 then [(⟨110, of_decide_eq_true rfl⟩, false), (⟨286, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 553 then (if i.val < 546 then (if i.val < 543 then (if i.val < 541 then [(⟨112, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)] else (if i.val < 542 then [(⟨113, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else [(⟨113, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)])) else (if i.val < 544 then [(⟨113, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else (if i.val < 545 then [(⟨113, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)] else [(⟨113, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 549 then (if i.val < 547 then [(⟨114, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else (if i.val < 548 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true)] else [(⟨117, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)])) else (if i.val < 551 then (if i.val < 550 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, true)] else [(⟨117, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)]) else (if i.val < 552 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨117, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 559 then (if i.val < 556 then (if i.val < 554 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨252, of_decide_eq_true rfl⟩, true)] else (if i.val < 555 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨119, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)])) else (if i.val < 557 then [(⟨119, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else (if i.val < 558 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else [(⟨121, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 562 then (if i.val < 560 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else (if i.val < 561 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else [(⟨121, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)])) else (if i.val < 564 then (if i.val < 563 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else [(⟨122, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)]) else (if i.val < 565 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨122, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 592 then (if i.val < 579 then (if i.val < 572 then (if i.val < 569 then (if i.val < 567 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)] else (if i.val < 568 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, true)] else [(⟨122, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)])) else (if i.val < 570 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false)] else (if i.val < 571 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] else [(⟨267, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 575 then (if i.val < 573 then [(⟨125, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] else (if i.val < 574 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)])) else (if i.val < 577 then (if i.val < 576 then [(⟨127, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨127, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]) else (if i.val < 578 then [(⟨127, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨127, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 585 then (if i.val < 582 then (if i.val < 580 then [(⟨127, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else (if i.val < 581 then [(⟨127, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)] else [(⟨127, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false)])) else (if i.val < 583 then [(⟨127, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)] else (if i.val < 584 then [(⟨127, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true), (⟨252, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 588 then (if i.val < 586 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else (if i.val < 587 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)])) else (if i.val < 590 then (if i.val < 589 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)]) else (if i.val < 591 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 605 then (if i.val < 598 then (if i.val < 595 then (if i.val < 593 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, true)] else (if i.val < 594 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)])) else (if i.val < 596 then [(⟨130, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)] else (if i.val < 597 then [(⟨131, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨131, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 601 then (if i.val < 599 then [(⟨131, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)] else (if i.val < 600 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, true)] else [(⟨267, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true), (⟨154, of_decide_eq_true rfl⟩, true)])) else (if i.val < 603 then (if i.val < 602 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨133, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)]) else (if i.val < 604 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else [(⟨133, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 611 then (if i.val < 608 then (if i.val < 606 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 607 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else [(⟨133, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)])) else (if i.val < 609 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, true), (⟨185, of_decide_eq_true rfl⟩, true)] else (if i.val < 610 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else [(⟨133, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 614 then (if i.val < 612 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else (if i.val < 613 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, false)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)])) else (if i.val < 616 then (if i.val < 615 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)]) else (if i.val < 617 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 721 then (if i.val < 669 then (if i.val < 643 then (if i.val < 630 then (if i.val < 624 then (if i.val < 621 then (if i.val < 619 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else (if i.val < 620 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)])) else (if i.val < 622 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)] else (if i.val < 623 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 627 then (if i.val < 625 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨116, of_decide_eq_true rfl⟩, false), (⟨205, of_decide_eq_true rfl⟩, false)] else (if i.val < 626 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)])) else (if i.val < 628 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else (if i.val < 629 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 636 then (if i.val < 633 then (if i.val < 631 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else (if i.val < 632 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)])) else (if i.val < 634 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else (if i.val < 635 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 639 then (if i.val < 637 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)] else (if i.val < 638 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)])) else (if i.val < 641 then (if i.val < 640 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)]) else (if i.val < 642 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 656 then (if i.val < 649 then (if i.val < 646 then (if i.val < 644 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, true)] else (if i.val < 645 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)])) else (if i.val < 647 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else (if i.val < 648 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 652 then (if i.val < 650 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true), (⟨116, of_decide_eq_true rfl⟩, false)] else (if i.val < 651 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)])) else (if i.val < 654 then (if i.val < 653 then [(⟨100, of_decide_eq_true rfl⟩, true), (⟨18, of_decide_eq_true rfl⟩, true)] else [(⟨123, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, true)]) else (if i.val < 655 then [(⟨229, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false)] else [(⟨229, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 662 then (if i.val < 659 then (if i.val < 657 then [(⟨137, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] else (if i.val < 658 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, true)] else [(⟨138, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)])) else (if i.val < 660 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)] else (if i.val < 661 then [(⟨139, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else [(⟨139, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 665 then (if i.val < 663 then [(⟨139, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)] else (if i.val < 664 then [(⟨140, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] else [(⟨141, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)])) else (if i.val < 667 then (if i.val < 666 then [(⟨141, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨142, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 668 then [(⟨142, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else [(⟨142, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 695 then (if i.val < 682 then (if i.val < 675 then (if i.val < 672 then (if i.val < 670 then [(⟨142, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] else (if i.val < 671 then [(⟨143, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] else [(⟨144, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, true)])) else (if i.val < 673 then [(⟨144, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)] else (if i.val < 674 then [(⟨145, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)] else [(⟨146, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 678 then (if i.val < 676 then [(⟨146, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else (if i.val < 677 then [(⟨146, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] else [(⟨146, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, true)])) else (if i.val < 680 then (if i.val < 679 then [(⟨146, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)] else [(⟨146, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, true)]) else (if i.val < 681 then [(⟨148, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, true)] else [(⟨153, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨299, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨58, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 688 then (if i.val < 685 then (if i.val < 683 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨299, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, true)] else (if i.val < 684 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨299, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨217, of_decide_eq_true rfl⟩, false)] else [(⟨147, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)])) else (if i.val < 686 then [(⟨147, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else (if i.val < 687 then [(⟨149, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] else [(⟨150, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 691 then (if i.val < 689 then [(⟨150, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, true)] else (if i.val < 690 then [(⟨150, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, true)] else [(⟨150, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)])) else (if i.val < 693 then (if i.val < 692 then [(⟨150, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, true)] else [(⟨150, of_decide_eq_true rfl⟩, false), (⟨292, of_decide_eq_true rfl⟩, true)]) else (if i.val < 694 then [(⟨179, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)] else [(⟨150, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 708 then (if i.val < 701 then (if i.val < 698 then (if i.val < 696 then [(⟨150, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else (if i.val < 697 then [(⟨150, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] else [(⟨151, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)])) else (if i.val < 699 then [(⟨151, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else (if i.val < 700 then [(⟨151, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 704 then (if i.val < 702 then [(⟨151, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else (if i.val < 703 then [(⟨151, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)] else [(⟨151, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)])) else (if i.val < 706 then (if i.val < 705 then [(⟨151, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)] else [(⟨151, of_decide_eq_true rfl⟩, false), (⟨167, of_decide_eq_true rfl⟩, true)]) else (if i.val < 707 then [(⟨151, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)] else [(⟨151, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 714 then (if i.val < 711 then (if i.val < 709 then [(⟨151, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)] else (if i.val < 710 then [(⟨151, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)] else [(⟨152, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)])) else (if i.val < 712 then [(⟨152, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 713 then [(⟨152, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨152, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨157, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 717 then (if i.val < 715 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)] else (if i.val < 716 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, true)] else [(⟨153, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)])) else (if i.val < 719 then (if i.val < 718 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨153, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)]) else (if i.val < 720 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨154, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 773 then (if i.val < 747 then (if i.val < 734 then (if i.val < 727 then (if i.val < 724 then (if i.val < 722 then [(⟨154, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else (if i.val < 723 then [(⟨154, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)] else [(⟨154, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 725 then [(⟨154, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else (if i.val < 726 then [(⟨154, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)] else [(⟨154, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 730 then (if i.val < 728 then [(⟨154, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)] else (if i.val < 729 then [(⟨155, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨155, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, true)])) else (if i.val < 732 then (if i.val < 731 then [(⟨155, of_decide_eq_true rfl⟩, false), (⟨294, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, true)]) else (if i.val < 733 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, false), (⟨167, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 740 then (if i.val < 737 then (if i.val < 735 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else (if i.val < 736 then [(⟨157, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] else [(⟨157, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)])) else (if i.val < 738 then [(⟨158, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, true)] else (if i.val < 739 then [(⟨159, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, true)] else [(⟨160, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 743 then (if i.val < 741 then [(⟨160, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] else (if i.val < 742 then [(⟨160, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, true)] else [(⟨160, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, true)])) else (if i.val < 745 then (if i.val < 744 then [(⟨161, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true)] else [(⟨162, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, true)]) else (if i.val < 746 then [(⟨162, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)] else [(⟨163, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 760 then (if i.val < 753 then (if i.val < 750 then (if i.val < 748 then [(⟨163, of_decide_eq_true rfl⟩, false), (⟨162, of_decide_eq_true rfl⟩, true)] else (if i.val < 749 then [(⟨163, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, true)] else [(⟨164, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, true)])) else (if i.val < 751 then [(⟨164, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] else (if i.val < 752 then [(⟨165, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, true)] else [(⟨165, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 756 then (if i.val < 754 then [(⟨166, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)] else (if i.val < 755 then [(⟨167, of_decide_eq_true rfl⟩, false), (⟨162, of_decide_eq_true rfl⟩, true)] else [(⟨168, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)])) else (if i.val < 758 then (if i.val < 757 then [(⟨168, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, true)] else [(⟨169, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)]) else (if i.val < 759 then [(⟨169, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)] else [(⟨169, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 766 then (if i.val < 763 then (if i.val < 761 then [(⟨170, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, true)] else (if i.val < 762 then [(⟨171, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨171, of_decide_eq_true rfl⟩, false), (⟨295, of_decide_eq_true rfl⟩, true)])) else (if i.val < 764 then [(⟨172, of_decide_eq_true rfl⟩, false), (⟨247, of_decide_eq_true rfl⟩, true)] else (if i.val < 765 then [(⟨173, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, true)] else [(⟨173, of_decide_eq_true rfl⟩, false), (⟨248, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 769 then (if i.val < 767 then [(⟨174, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)] else (if i.val < 768 then [(⟨174, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, true)] else [(⟨175, of_decide_eq_true rfl⟩, false), (⟨174, of_decide_eq_true rfl⟩, true)])) else (if i.val < 771 then (if i.val < 770 then [(⟨175, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)]) else (if i.val < 772 then [(⟨176, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨178, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 799 then (if i.val < 786 then (if i.val < 779 then (if i.val < 776 then (if i.val < 774 then [(⟨178, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else (if i.val < 775 then [(⟨178, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, true)] else [(⟨178, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)])) else (if i.val < 777 then [(⟨179, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else (if i.val < 778 then [(⟨179, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨179, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 782 then (if i.val < 780 then [(⟨179, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, true)] else (if i.val < 781 then [(⟨179, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)] else [(⟨179, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, true)])) else (if i.val < 784 then (if i.val < 783 then [(⟨179, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)] else [(⟨179, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, true)]) else (if i.val < 785 then [(⟨179, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, true)] else [(⟨179, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 792 then (if i.val < 789 then (if i.val < 787 then [(⟨179, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, true)] else (if i.val < 788 then [(⟨179, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else [(⟨179, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])) else (if i.val < 790 then [(⟨179, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else (if i.val < 791 then [(⟨180, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨180, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 795 then (if i.val < 793 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else (if i.val < 794 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)])) else (if i.val < 797 then (if i.val < 796 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 798 then [(⟨182, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 812 then (if i.val < 805 then (if i.val < 802 then (if i.val < 800 then [(⟨182, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else (if i.val < 801 then [(⟨182, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨182, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)])) else (if i.val < 803 then [(⟨182, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else (if i.val < 804 then [(⟨182, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨182, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 808 then (if i.val < 806 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else (if i.val < 807 then [(⟨182, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨182, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨264, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)])) else (if i.val < 810 then (if i.val < 809 then [(⟨182, of_decide_eq_true rfl⟩, false), (⟨264, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)]) else (if i.val < 811 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 818 then (if i.val < 815 then (if i.val < 813 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)] else (if i.val < 814 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)] else [(⟨275, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, false)])) else (if i.val < 816 then [(⟨283, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true), (⟨242, of_decide_eq_true rfl⟩, true)] else (if i.val < 817 then [(⟨221, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 821 then (if i.val < 819 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else (if i.val < 820 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨291, of_decide_eq_true rfl⟩, true)])) else (if i.val < 823 then (if i.val < 822 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)] else [(⟨183, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)]) else (if i.val < 824 then [(⟨183, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else [(⟨183, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true), (⟨85, of_decide_eq_true rfl⟩, true)])))))))))) else (if i.val < 1238 then (if i.val < 1031 then (if i.val < 928 then (if i.val < 876 then (if i.val < 850 then (if i.val < 837 then (if i.val < 831 then (if i.val < 828 then (if i.val < 826 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else (if i.val < 827 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨205, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)])) else (if i.val < 829 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else (if i.val < 830 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 834 then (if i.val < 832 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)] else (if i.val < 833 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)])) else (if i.val < 835 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)] else (if i.val < 836 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, false), (⟨281, of_decide_eq_true rfl⟩, true)] else [(⟨124, of_decide_eq_true rfl⟩, true), (⟨10, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 843 then (if i.val < 840 then (if i.val < 838 then [(⟨266, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨232, of_decide_eq_true rfl⟩, true)] else (if i.val < 839 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨229, of_decide_eq_true rfl⟩, true), (⟨58, of_decide_eq_true rfl⟩, true)])) else (if i.val < 841 then [(⟨266, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true), (⟨47, of_decide_eq_true rfl⟩, true)] else (if i.val < 842 then [(⟨266, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨266, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true), (⟨154, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 846 then (if i.val < 844 then [(⟨266, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true), (⟨154, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 845 then [(⟨266, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true), (⟨198, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨266, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true), (⟨198, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)])) else (if i.val < 848 then (if i.val < 847 then [(⟨229, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true)] else [(⟨186, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)]) else (if i.val < 849 then [(⟨188, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] else [(⟨189, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 863 then (if i.val < 856 then (if i.val < 853 then (if i.val < 851 then [(⟨190, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] else (if i.val < 852 then [(⟨191, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else [(⟨191, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)])) else (if i.val < 854 then [(⟨191, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else (if i.val < 855 then [(⟨191, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)] else [(⟨299, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 859 then (if i.val < 857 then [(⟨192, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)] else (if i.val < 858 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else [(⟨193, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)])) else (if i.val < 861 then (if i.val < 860 then [(⟨193, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)] else [(⟨194, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)]) else (if i.val < 862 then [(⟨194, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨194, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 869 then (if i.val < 866 then (if i.val < 864 then [(⟨194, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 865 then [(⟨194, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, true)] else [(⟨194, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 867 then [(⟨194, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else (if i.val < 868 then [(⟨194, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)] else [(⟨194, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 872 then (if i.val < 870 then [(⟨194, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else (if i.val < 871 then [(⟨194, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else [(⟨194, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)])) else (if i.val < 874 then (if i.val < 873 then [(⟨194, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨195, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, true)]) else (if i.val < 875 then [(⟨196, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨196, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 902 then (if i.val < 889 then (if i.val < 882 then (if i.val < 879 then (if i.val < 877 then [(⟨196, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else (if i.val < 878 then [(⟨196, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, true)] else [(⟨196, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, true)])) else (if i.val < 880 then [(⟨196, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)] else (if i.val < 881 then [(⟨196, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨196, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 885 then (if i.val < 883 then [(⟨196, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else (if i.val < 884 then [(⟨196, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else [(⟨197, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)])) else (if i.val < 887 then (if i.val < 886 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, true)] else [(⟨198, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)]) else (if i.val < 888 then [(⟨198, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else [(⟨198, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 895 then (if i.val < 892 then (if i.val < 890 then [(⟨198, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, true)] else (if i.val < 891 then [(⟨198, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, true)] else [(⟨198, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)])) else (if i.val < 893 then [(⟨198, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true), (⟨279, of_decide_eq_true rfl⟩, true)] else (if i.val < 894 then [(⟨198, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true), (⟨279, of_decide_eq_true rfl⟩, true)] else [(⟨200, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 898 then (if i.val < 896 then [(⟨200, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else (if i.val < 897 then [(⟨200, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else [(⟨200, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)])) else (if i.val < 900 then (if i.val < 899 then [(⟨200, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)] else [(⟨200, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)]) else (if i.val < 901 then [(⟨199, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)] else [(⟨199, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 915 then (if i.val < 908 then (if i.val < 905 then (if i.val < 903 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else (if i.val < 904 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true)])) else (if i.val < 906 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else (if i.val < 907 then [(⟨201, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨201, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 911 then (if i.val < 909 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨106, of_decide_eq_true rfl⟩, false)] else (if i.val < 910 then [(⟨202, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨202, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, true)])) else (if i.val < 913 then (if i.val < 912 then [(⟨202, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)]) else (if i.val < 914 then [(⟨204, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨204, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 921 then (if i.val < 918 then (if i.val < 916 then [(⟨204, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, true)] else (if i.val < 917 then [(⟨204, of_decide_eq_true rfl⟩, false), (⟨202, of_decide_eq_true rfl⟩, true)] else [(⟨204, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, true)])) else (if i.val < 919 then [(⟨204, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else (if i.val < 920 then [(⟨205, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)] else [(⟨207, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 924 then (if i.val < 922 then [(⟨208, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)] else (if i.val < 923 then [(⟨208, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else [(⟨209, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)])) else (if i.val < 926 then (if i.val < 925 then [(⟨210, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)] else [(⟨210, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)]) else (if i.val < 927 then [(⟨211, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)] else [(⟨211, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 979 then (if i.val < 953 then (if i.val < 940 then (if i.val < 934 then (if i.val < 931 then (if i.val < 929 then [(⟨211, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, true)] else (if i.val < 930 then [(⟨212, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨212, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false)])) else (if i.val < 932 then [(⟨212, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true)] else (if i.val < 933 then [(⟨213, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)] else [(⟨213, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 937 then (if i.val < 935 then [(⟨213, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else (if i.val < 936 then [(⟨214, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨214, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)])) else (if i.val < 938 then [(⟨214, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else (if i.val < 939 then [(⟨214, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨215, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 946 then (if i.val < 943 then (if i.val < 941 then [(⟨215, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else (if i.val < 942 then [(⟨215, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨215, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, true)])) else (if i.val < 944 then [(⟨215, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else (if i.val < 945 then [(⟨215, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, true)] else [(⟨215, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 949 then (if i.val < 947 then [(⟨216, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)] else (if i.val < 948 then [(⟨216, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)] else [(⟨216, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)])) else (if i.val < 951 then (if i.val < 950 then [(⟨216, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, true)] else [(⟨216, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)]) else (if i.val < 952 then [(⟨216, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, true)] else [(⟨216, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 966 then (if i.val < 959 then (if i.val < 956 then (if i.val < 954 then [(⟨216, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)] else (if i.val < 955 then [(⟨216, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨205, of_decide_eq_true rfl⟩, true)] else [(⟨216, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)])) else (if i.val < 957 then [(⟨216, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else (if i.val < 958 then [(⟨216, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)] else [(⟨216, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 962 then (if i.val < 960 then [(⟨216, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else (if i.val < 961 then [(⟨216, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else [(⟨216, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)])) else (if i.val < 964 then (if i.val < 963 then [(⟨216, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨216, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)]) else (if i.val < 965 then [(⟨216, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else [(⟨216, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 972 then (if i.val < 969 then (if i.val < 967 then [(⟨217, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] else (if i.val < 968 then [(⟨217, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨217, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)])) else (if i.val < 970 then [(⟨217, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else (if i.val < 971 then [(⟨217, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, false)] else [(⟨217, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true), (⟨262, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 975 then (if i.val < 973 then [(⟨218, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, true)] else (if i.val < 974 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)])) else (if i.val < 977 then (if i.val < 976 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]) else (if i.val < 978 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1005 then (if i.val < 992 then (if i.val < 985 then (if i.val < 982 then (if i.val < 980 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨53, of_decide_eq_true rfl⟩, false)] else (if i.val < 981 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨120, of_decide_eq_true rfl⟩, false)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨106, of_decide_eq_true rfl⟩, false)])) else (if i.val < 983 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, false)] else (if i.val < 984 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨185, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨262, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 988 then (if i.val < 986 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 987 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 990 then (if i.val < 989 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)]) else (if i.val < 991 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 998 then (if i.val < 995 then (if i.val < 993 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)] else (if i.val < 994 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)])) else (if i.val < 996 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else (if i.val < 997 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1001 then (if i.val < 999 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)] else (if i.val < 1000 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1003 then (if i.val < 1002 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1004 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1018 then (if i.val < 1011 then (if i.val < 1008 then (if i.val < 1006 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)] else (if i.val < 1007 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1009 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else (if i.val < 1010 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true), (⟨31, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1014 then (if i.val < 1012 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else (if i.val < 1013 then [(⟨223, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)] else [(⟨223, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, false)])) else (if i.val < 1016 then (if i.val < 1015 then [(⟨226, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨226, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1017 then [(⟨229, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨229, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1024 then (if i.val < 1021 then (if i.val < 1019 then [(⟨229, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else (if i.val < 1020 then [(⟨229, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨228, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1022 then [(⟨228, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, true)] else (if i.val < 1023 then [(⟨229, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨229, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1027 then (if i.val < 1025 then [(⟨229, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)] else (if i.val < 1026 then [(⟨229, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨179, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1029 then (if i.val < 1028 then [(⟨229, of_decide_eq_true rfl⟩, false), (⟨186, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨229, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1030 then [(⟨229, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨229, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 1134 then (if i.val < 1082 then (if i.val < 1056 then (if i.val < 1043 then (if i.val < 1037 then (if i.val < 1034 then (if i.val < 1032 then [(⟨230, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)] else (if i.val < 1033 then [(⟨230, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] else [(⟨230, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1035 then [(⟨230, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, true)] else (if i.val < 1036 then [(⟨230, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨230, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1040 then (if i.val < 1038 then [(⟨231, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else (if i.val < 1039 then [(⟨231, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true), (⟨124, of_decide_eq_true rfl⟩, true)] else [(⟨232, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1041 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false)] else (if i.val < 1042 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨232, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1049 then (if i.val < 1046 then (if i.val < 1044 then [(⟨233, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)] else (if i.val < 1045 then [(⟨234, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨234, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1047 then [(⟨234, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else (if i.val < 1048 then [(⟨234, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else [(⟨234, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1052 then (if i.val < 1050 then [(⟨234, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else (if i.val < 1051 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false)] else [(⟨267, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false)])) else (if i.val < 1054 then (if i.val < 1053 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false)] else [(⟨267, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false)]) else (if i.val < 1055 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else [(⟨234, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1069 then (if i.val < 1062 then (if i.val < 1059 then (if i.val < 1057 then [(⟨234, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else (if i.val < 1058 then [(⟨234, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨236, of_decide_eq_true rfl⟩, true)] else [(⟨235, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1060 then [(⟨236, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] else (if i.val < 1061 then [(⟨236, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, true)] else [(⟨237, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1065 then (if i.val < 1063 then [(⟨237, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] else (if i.val < 1064 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1067 then (if i.val < 1066 then [(⟨239, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else [(⟨240, of_decide_eq_true rfl⟩, false), (⟨174, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1068 then [(⟨241, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, true)] else [(⟨241, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1075 then (if i.val < 1072 then (if i.val < 1070 then [(⟨242, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else (if i.val < 1071 then [(⟨242, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨242, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1073 then [(⟨242, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 1074 then [(⟨242, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false)] else [(⟨242, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1078 then (if i.val < 1076 then [(⟨242, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, true)] else (if i.val < 1077 then [(⟨242, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)] else [(⟨242, of_decide_eq_true rfl⟩, false), (⟨283, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1080 then (if i.val < 1079 then [(⟨242, of_decide_eq_true rfl⟩, false), (⟨295, of_decide_eq_true rfl⟩, true)] else [(⟨256, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1081 then [(⟨256, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)] else [(⟨256, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true), (⟨198, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1108 then (if i.val < 1095 then (if i.val < 1088 then (if i.val < 1085 then (if i.val < 1083 then [(⟨256, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 1084 then [(⟨243, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else [(⟨243, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1086 then [(⟨243, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)] else (if i.val < 1087 then [(⟨243, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)] else [(⟨243, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1091 then (if i.val < 1089 then [(⟨243, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else (if i.val < 1090 then [(⟨243, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, true)] else [(⟨244, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1093 then (if i.val < 1092 then [(⟨244, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨244, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1094 then [(⟨244, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else [(⟨245, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1101 then (if i.val < 1098 then (if i.val < 1096 then [(⟨245, of_decide_eq_true rfl⟩, false), (⟨244, of_decide_eq_true rfl⟩, true)] else (if i.val < 1097 then [(⟨245, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else [(⟨245, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1099 then [(⟨246, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else (if i.val < 1100 then [(⟨246, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, true)] else [(⟨246, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1104 then (if i.val < 1102 then [(⟨247, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] else (if i.val < 1103 then [(⟨248, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)] else [(⟨248, of_decide_eq_true rfl⟩, false), (⟨247, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1106 then (if i.val < 1105 then [(⟨249, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, true)] else [(⟨250, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1107 then [(⟨250, of_decide_eq_true rfl⟩, false), (⟨249, of_decide_eq_true rfl⟩, true)] else [(⟨251, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1121 then (if i.val < 1114 then (if i.val < 1111 then (if i.val < 1109 then [(⟨251, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else (if i.val < 1110 then [(⟨251, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true), (⟨276, of_decide_eq_true rfl⟩, true)] else [(⟨251, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1112 then [(⟨251, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 1113 then [(⟨252, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨253, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1117 then (if i.val < 1115 then [(⟨254, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else (if i.val < 1116 then [(⟨254, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else [(⟨254, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1119 then (if i.val < 1118 then [(⟨254, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨254, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1120 then [(⟨254, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else [(⟨255, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1127 then (if i.val < 1124 then (if i.val < 1122 then [(⟨256, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else (if i.val < 1123 then [(⟨257, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, true)] else [(⟨260, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1125 then [(⟨260, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else (if i.val < 1126 then [(⟨260, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)] else [(⟨260, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1130 then (if i.val < 1128 then [(⟨260, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)] else (if i.val < 1129 then [(⟨260, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, false), (⟨228, of_decide_eq_true rfl⟩, true)] else [(⟨260, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨228, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1132 then (if i.val < 1131 then [(⟨261, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1133 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 1186 then (if i.val < 1160 then (if i.val < 1147 then (if i.val < 1140 then (if i.val < 1137 then (if i.val < 1135 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)] else (if i.val < 1136 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1138 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] else (if i.val < 1139 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1143 then (if i.val < 1141 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)] else (if i.val < 1142 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1145 then (if i.val < 1144 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1146 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1153 then (if i.val < 1150 then (if i.val < 1148 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)] else (if i.val < 1149 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1151 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)] else (if i.val < 1152 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1156 then (if i.val < 1154 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, true)] else (if i.val < 1155 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1158 then (if i.val < 1157 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1159 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨93, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1173 then (if i.val < 1166 then (if i.val < 1163 then (if i.val < 1161 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else (if i.val < 1162 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨290, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1164 then [(⟨264, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else (if i.val < 1165 then [(⟨264, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨264, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1169 then (if i.val < 1167 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else (if i.val < 1168 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1171 then (if i.val < 1170 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1172 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1179 then (if i.val < 1176 then (if i.val < 1174 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)] else (if i.val < 1175 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨286, of_decide_eq_true rfl⟩, true)] else [(⟨266, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1177 then [(⟨266, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else (if i.val < 1178 then [(⟨266, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨266, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1182 then (if i.val < 1180 then [(⟨266, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else (if i.val < 1181 then [(⟨266, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)] else [(⟨266, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1184 then (if i.val < 1183 then [(⟨266, of_decide_eq_true rfl⟩, false), (⟨264, of_decide_eq_true rfl⟩, true)] else [(⟨266, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1185 then [(⟨266, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨266, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1212 then (if i.val < 1199 then (if i.val < 1192 then (if i.val < 1189 then (if i.val < 1187 then [(⟨266, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else (if i.val < 1188 then [(⟨266, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)] else [(⟨266, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1190 then [(⟨266, of_decide_eq_true rfl⟩, false), (⟨205, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, true)] else (if i.val < 1191 then [(⟨266, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)] else [(⟨266, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1195 then (if i.val < 1193 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] else (if i.val < 1194 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)] else [(⟨267, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1197 then (if i.val < 1196 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨162, of_decide_eq_true rfl⟩, true)] else [(⟨267, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1198 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)] else [(⟨267, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1205 then (if i.val < 1202 then (if i.val < 1200 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)] else (if i.val < 1201 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨267, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1203 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else (if i.val < 1204 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1208 then (if i.val < 1206 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else (if i.val < 1207 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else [(⟨268, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1210 then (if i.val < 1209 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else [(⟨268, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1211 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨274, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1225 then (if i.val < 1218 then (if i.val < 1215 then (if i.val < 1213 then [(⟨274, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else (if i.val < 1214 then [(⟨274, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else [(⟨274, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1216 then [(⟨274, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)] else (if i.val < 1217 then [(⟨274, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨275, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1221 then (if i.val < 1219 then [(⟨275, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else (if i.val < 1220 then [(⟨275, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else [(⟨275, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1223 then (if i.val < 1222 then [(⟨275, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨275, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1224 then [(⟨275, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, true)] else [(⟨275, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1231 then (if i.val < 1228 then (if i.val < 1226 then [(⟨275, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)] else (if i.val < 1227 then [(⟨275, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨275, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1229 then [(⟨276, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] else (if i.val < 1230 then [(⟨276, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)] else [(⟨276, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1234 then (if i.val < 1232 then [(⟨276, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)] else (if i.val < 1233 then [(⟨276, of_decide_eq_true rfl⟩, false), (⟨286, of_decide_eq_true rfl⟩, true)] else [(⟨278, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1236 then (if i.val < 1235 then [(⟨278, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else [(⟨279, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true), (⟨47, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1237 then [(⟨279, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨279, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)]))))))))) else (if i.val < 1444 then (if i.val < 1341 then (if i.val < 1289 then (if i.val < 1263 then (if i.val < 1250 then (if i.val < 1244 then (if i.val < 1241 then (if i.val < 1239 then [(⟨279, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else (if i.val < 1240 then [(⟨279, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else [(⟨279, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1242 then [(⟨279, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else (if i.val < 1243 then [(⟨279, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else [(⟨279, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1247 then (if i.val < 1245 then [(⟨279, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)] else (if i.val < 1246 then [(⟨279, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)] else [(⟨279, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1248 then [(⟨279, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else (if i.val < 1249 then [(⟨279, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨279, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1256 then (if i.val < 1253 then (if i.val < 1251 then [(⟨280, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else (if i.val < 1252 then [(⟨280, of_decide_eq_true rfl⟩, false), (⟨281, of_decide_eq_true rfl⟩, true)] else [(⟨281, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1254 then [(⟨281, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)] else (if i.val < 1255 then [(⟨282, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else [(⟨282, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1259 then (if i.val < 1257 then [(⟨283, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)] else (if i.val < 1258 then [(⟨284, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)] else [(⟨285, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1261 then (if i.val < 1260 then [(⟨285, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else [(⟨285, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1262 then [(⟨285, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨286, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1276 then (if i.val < 1269 then (if i.val < 1266 then (if i.val < 1264 then [(⟨287, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)] else (if i.val < 1265 then [(⟨287, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else [(⟨287, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1267 then [(⟨288, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)] else (if i.val < 1268 then [(⟨290, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] else [(⟨291, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1272 then (if i.val < 1270 then [(⟨292, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)] else (if i.val < 1271 then [(⟨292, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else [(⟨293, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1274 then (if i.val < 1273 then [(⟨293, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, true)] else [(⟨293, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1275 then [(⟨293, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else [(⟨293, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1282 then (if i.val < 1279 then (if i.val < 1277 then [(⟨293, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else (if i.val < 1278 then [(⟨293, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)] else [(⟨293, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1280 then [(⟨294, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, true)] else (if i.val < 1281 then [(⟨294, of_decide_eq_true rfl⟩, false), (⟨295, of_decide_eq_true rfl⟩, true)] else [(⟨295, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1285 then (if i.val < 1283 then [(⟨295, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else (if i.val < 1284 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨297, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1287 then (if i.val < 1286 then [(⟨297, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)] else [(⟨298, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1288 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1315 then (if i.val < 1302 then (if i.val < 1295 then (if i.val < 1292 then (if i.val < 1290 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)] else (if i.val < 1291 then [(⟨299, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨299, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1293 then [(⟨299, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] else (if i.val < 1294 then [(⟨299, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨150, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1298 then (if i.val < 1296 then [(⟨299, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, true)] else (if i.val < 1297 then [(⟨299, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨299, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1300 then (if i.val < 1299 then [(⟨299, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨299, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1301 then [(⟨300, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1308 then (if i.val < 1305 then (if i.val < 1303 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else (if i.val < 1304 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1306 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, true)] else (if i.val < 1307 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 1311 then (if i.val < 1309 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)] else (if i.val < 1310 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1313 then (if i.val < 1312 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1314 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1328 then (if i.val < 1321 then (if i.val < 1318 then (if i.val < 1316 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, true)] else (if i.val < 1317 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, false)])) else (if i.val < 1319 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false)] else (if i.val < 1320 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1324 then (if i.val < 1322 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else (if i.val < 1323 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1326 then (if i.val < 1325 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1327 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, false)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1334 then (if i.val < 1331 then (if i.val < 1329 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else (if i.val < 1330 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨31, of_decide_eq_true rfl⟩, false)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1332 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true)] else (if i.val < 1333 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1337 then (if i.val < 1335 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false)] else (if i.val < 1336 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1339 then (if i.val < 1338 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1340 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 1392 then (if i.val < 1366 then (if i.val < 1353 then (if i.val < 1347 then (if i.val < 1344 then (if i.val < 1342 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else (if i.val < 1343 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1345 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else (if i.val < 1346 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1350 then (if i.val < 1348 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else (if i.val < 1349 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, false)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1351 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)] else (if i.val < 1352 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1359 then (if i.val < 1356 then (if i.val < 1354 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else (if i.val < 1355 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1357 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] else (if i.val < 1358 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1362 then (if i.val < 1360 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)] else (if i.val < 1361 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1364 then (if i.val < 1363 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1365 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1379 then (if i.val < 1372 then (if i.val < 1369 then (if i.val < 1367 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else (if i.val < 1368 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, false)])) else (if i.val < 1370 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else (if i.val < 1371 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1375 then (if i.val < 1373 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false)] else (if i.val < 1374 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1377 then (if i.val < 1376 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1378 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1385 then (if i.val < 1382 then (if i.val < 1380 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 1381 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false)])) else (if i.val < 1383 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)] else (if i.val < 1384 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1388 then (if i.val < 1386 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else (if i.val < 1387 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1390 then (if i.val < 1389 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1391 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1418 then (if i.val < 1405 then (if i.val < 1398 then (if i.val < 1395 then (if i.val < 1393 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else (if i.val < 1394 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1396 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 1397 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1401 then (if i.val < 1399 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else (if i.val < 1400 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1403 then (if i.val < 1402 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1404 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1411 then (if i.val < 1408 then (if i.val < 1406 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else (if i.val < 1407 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1409 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)] else (if i.val < 1410 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 1414 then (if i.val < 1412 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false)] else (if i.val < 1413 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1416 then (if i.val < 1415 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1417 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1431 then (if i.val < 1424 then (if i.val < 1421 then (if i.val < 1419 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)] else (if i.val < 1420 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1422 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else (if i.val < 1423 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1427 then (if i.val < 1425 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)] else (if i.val < 1426 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1429 then (if i.val < 1428 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1430 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1437 then (if i.val < 1434 then (if i.val < 1432 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)] else (if i.val < 1433 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1435 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else (if i.val < 1436 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1440 then (if i.val < 1438 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨157, of_decide_eq_true rfl⟩, true)] else (if i.val < 1439 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨162, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1442 then (if i.val < 1441 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨167, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1443 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 1547 then (if i.val < 1495 then (if i.val < 1469 then (if i.val < 1456 then (if i.val < 1450 then (if i.val < 1447 then (if i.val < 1445 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] else (if i.val < 1446 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨174, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨175, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1448 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, true)] else (if i.val < 1449 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1453 then (if i.val < 1451 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else (if i.val < 1452 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1454 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, true)] else (if i.val < 1455 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1462 then (if i.val < 1459 then (if i.val < 1457 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨186, of_decide_eq_true rfl⟩, true)] else (if i.val < 1458 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1460 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, true)] else (if i.val < 1461 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1465 then (if i.val < 1463 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, true)] else (if i.val < 1464 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1467 then (if i.val < 1466 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1468 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨202, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1482 then (if i.val < 1475 then (if i.val < 1472 then (if i.val < 1470 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else (if i.val < 1471 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨205, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1473 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, true)] else (if i.val < 1474 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1478 then (if i.val < 1476 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)] else (if i.val < 1477 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1480 then (if i.val < 1479 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1481 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1488 then (if i.val < 1485 then (if i.val < 1483 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)] else (if i.val < 1484 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1486 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else (if i.val < 1487 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1491 then (if i.val < 1489 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨226, of_decide_eq_true rfl⟩, true)] else (if i.val < 1490 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨228, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1493 then (if i.val < 1492 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1494 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1521 then (if i.val < 1508 then (if i.val < 1501 then (if i.val < 1498 then (if i.val < 1496 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)] else (if i.val < 1497 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1499 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨236, of_decide_eq_true rfl⟩, true)] else (if i.val < 1500 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1504 then (if i.val < 1502 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, true)] else (if i.val < 1503 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1506 then (if i.val < 1505 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨244, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1507 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1514 then (if i.val < 1511 then (if i.val < 1509 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨249, of_decide_eq_true rfl⟩, true)] else (if i.val < 1510 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1512 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, true)] else (if i.val < 1513 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨253, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1517 then (if i.val < 1515 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)] else (if i.val < 1516 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1519 then (if i.val < 1518 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1520 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1534 then (if i.val < 1527 then (if i.val < 1524 then (if i.val < 1522 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)] else (if i.val < 1523 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨264, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1525 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)] else (if i.val < 1526 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1530 then (if i.val < 1528 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, true)] else (if i.val < 1529 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1532 then (if i.val < 1531 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1533 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1540 then (if i.val < 1537 then (if i.val < 1535 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] else (if i.val < 1536 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1538 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨281, of_decide_eq_true rfl⟩, true)] else (if i.val < 1539 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨283, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1543 then (if i.val < 1541 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] else (if i.val < 1542 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨286, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1545 then (if i.val < 1544 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1546 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨290, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨291, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 1599 then (if i.val < 1573 then (if i.val < 1560 then (if i.val < 1553 then (if i.val < 1550 then (if i.val < 1548 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨292, of_decide_eq_true rfl⟩, true)] else (if i.val < 1549 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1551 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)] else (if i.val < 1552 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1556 then (if i.val < 1554 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] else (if i.val < 1555 then [(⟨105, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1558 then (if i.val < 1557 then [(⟨229, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨150, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1559 then [(⟨179, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨267, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1566 then (if i.val < 1563 then (if i.val < 1561 then [(⟨43, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else (if i.val < 1562 then [(⟨234, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1564 then [(⟨231, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else (if i.val < 1565 then [(⟨293, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1569 then (if i.val < 1567 then [(⟨266, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else (if i.val < 1568 then [(⟨286, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨216, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1571 then (if i.val < 1570 then [(⟨48, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1572 then [(⟨47, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨200, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1586 then (if i.val < 1579 then (if i.val < 1576 then (if i.val < 1574 then [(⟨50, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else (if i.val < 1575 then [(⟨198, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨154, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1577 then [(⟨168, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else (if i.val < 1578 then [(⟨274, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨276, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1582 then (if i.val < 1580 then [(⟨299, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else (if i.val < 1581 then [(⟨149, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨57, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1584 then (if i.val < 1583 then [(⟨83, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨110, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1585 then [(⟨227, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨203, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1592 then (if i.val < 1589 then (if i.val < 1587 then [(⟨170, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else (if i.val < 1588 then [(⟨236, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨196, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1590 then [(⟨74, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else (if i.val < 1591 then [(⟨134, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨279, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1595 then (if i.val < 1593 then [(⟨254, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else (if i.val < 1594 then [(⟨275, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨94, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1597 then (if i.val < 1596 then [(⟨219, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1598 then [(⟨221, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨7, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1625 then (if i.val < 1612 then (if i.val < 1605 then (if i.val < 1602 then (if i.val < 1600 then [(⟨127, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else (if i.val < 1601 then [(⟨14, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1603 then [(⟨105, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else (if i.val < 1604 then [(⟨222, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨229, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1608 then (if i.val < 1606 then [(⟨150, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else (if i.val < 1607 then [(⟨179, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨267, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1610 then (if i.val < 1609 then [(⟨43, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨234, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1611 then [(⟨71, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨231, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1618 then (if i.val < 1615 then (if i.val < 1613 then [(⟨293, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else (if i.val < 1614 then [(⟨265, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨266, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1616 then [(⟨286, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else (if i.val < 1617 then [(⟨216, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1621 then (if i.val < 1619 then [(⟨184, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else (if i.val < 1620 then [(⟨47, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨200, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1623 then (if i.val < 1622 then [(⟨50, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨198, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1624 then [(⟨154, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨168, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1638 then (if i.val < 1631 then (if i.val < 1628 then (if i.val < 1626 then [(⟨274, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else (if i.val < 1627 then [(⟨276, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨299, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1629 then [(⟨149, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else (if i.val < 1630 then [(⟨57, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1634 then (if i.val < 1632 then [(⟨110, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else (if i.val < 1633 then [(⟨227, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨203, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1636 then (if i.val < 1635 then [(⟨170, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨236, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1637 then [(⟨196, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨74, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1644 then (if i.val < 1641 then (if i.val < 1639 then [(⟨134, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else (if i.val < 1640 then [(⟨279, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨254, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1642 then [(⟨275, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else (if i.val < 1643 then [(⟨94, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1647 then (if i.val < 1645 then [(⟨45, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else (if i.val < 1646 then [(⟨7, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨127, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1649 then (if i.val < 1648 then [(⟨14, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1650 then [(⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨267, of_decide_eq_true rfl⟩, true)])))))))))))
/-- The coverage subtree at node 2; `checked2` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert2 : Certificate 303 598 1651 := (.reject ⟨1649, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked2 : Certificate.checkMask projection candidates clauses 0 8796093022208 cert2 = true := by
  decide +kernel
/-- The coverage subtree at node 4; `checked4` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert4 : Certificate 303 598 1651 := (.reject ⟨124, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked4 : Certificate.checkMask projection candidates clauses 8796093022208 2361183241434822606848 cert4 = true := by
  decide +kernel
/-- The coverage subtree at node 6; `checked6` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert6 : Certificate 303 598 1651 := (.reject ⟨125, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked6 : Certificate.checkMask projection candidates clauses 2361183250230915629056 348449143727040986586495598010130648530944 cert6 = true := by
  decide +kernel
/-- The coverage subtree at node 8; `checked8` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert8 : Certificate 303 598 1651 := (.reject ⟨126, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked8 : Certificate.checkMask projection candidates clauses 348449143727040986588856781260361564160000 1496577676626844588240573268701473812127674924007424 cert8 = true := by
  decide +kernel
/-- The coverage subtree at node 10; `checked10` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert10 : Certificate 303 598 1651 := (.reject ⟨127, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked10 : Certificate.checkMask projection candidates clauses 1496577676975293731967614255290330593388036488167424 98079714615416886934934209737619787751599303819750539264 cert10 = true := by
  decide +kernel
/-- The coverage subtree at node 12; `checked12` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert12 : Certificate 303 598 1651 := (.reject ⟨128, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked12 : Certificate.checkMask projection candidates clauses 98081211193093862228666177351875078082192691856238706688 100433627766186892221372630771322662657637687111424552206336 cert12 = true := by
  decide +kernel
/-- The coverage subtree at node 14; `checked14` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert14 : Certificate 303 598 1651 := (.reject ⟨129, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked14 : Certificate.checkMask projection candidates clauses 100531708977379986083601296948674537735719879803280790913024 27606985387162255149739023449108101809804435888681546220650096895197184 cert14 = true := by
  decide +kernel
/-- The coverage subtree at node 16; `checked16` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert16 : Certificate 303 598 1651 := (.reject ⟨130, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked16 : Certificate.checkMask projection candidates clauses 27606985387262786858716403435191703106753110426417266100453377686110208 15914343565113172548972231940698266883214596825515126958094847260581103904401068017057792 cert16 = true := by
  decide +kernel
/-- The coverage subtree at node 18; `checked18` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert18 : Certificate 303 598 1651 := (.reject ⟨325, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked18 : Certificate.checkMask projection candidates clauses 15914343565113172576579217327961053741931000260706830064847957686998370004854445703168000 18889465931478580854784 cert18 = true := by
  decide +kernel
/-- The coverage subtree at node 20; `checked20` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert20 : Certificate 303 598 1651 := (.reject ⟨326, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked20 : Certificate.checkMask projection candidates clauses 15914343565113172576579217327961053741931000260706830064847957687017259470785924284022784 713623846352979940529142984724747568191373312 cert20 = true := by
  decide +kernel
/-- The coverage subtree at node 22; `checked22` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert22 : Certificate 303 598 1651 := (.reject ⟨327, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked22 : Certificate.checkMask projection candidates clauses 15914343565113172576579217327961053741931000974330676417827898216160244195533492475396096 12855504354071922204335696738729300820177623950262342682411008 cert22 = true := by
  decide +kernel
/-- The coverage subtree at node 24; `checked24` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert24 : Certificate 303 598 1651 := (.reject ⟨338, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked24 : Certificate.checkMask projection candidates clauses 15914343565113172576579217340816558096002923178666373156557199036337868145795835157807104 9444732965739290427392 cert24 = true := by
  decide +kernel
/-- The coverage subtree at node 27; `checked27` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert27 : Certificate 303 598 1651 := (.reject ⟨657, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked27 : Certificate.checkMask projection candidates clauses 15914343565113172576579217340816558096002923178666373156557199036347312878761574448234496 5575186299632655824069555795830223967092736 cert27 = true := by
  decide +kernel
/-- The coverage subtree at node 29; `checked29` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert29 : Certificate 303 598 1651 := (.reject ⟨686, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked29 : Certificate.checkMask projection candidates clauses 15914343565113172576579217340816558096002923184241559456189854821731242446923664824729600 38685628533511142804291584 cert29 = true := by
  decide +kernel
/-- The coverage subtree at node 32; `checked32` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert32 : Certificate 303 598 1651 := (.reject ⟨877, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked32 : Certificate.checkMask projection candidates clauses 15914343565113172576579217340816558096002923184241559456189854821731244752766674038423552 383123885216472214589586756826262922132352982855974912 cert32 = true := by
  decide +kernel
/-- The coverage subtree at node 34; `checked34` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert34 : Certificate 303 598 1651 := (.reject ⟨774, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked34 : Certificate.checkMask projection candidates clauses 15914343565113172576579217340816558479126808400713774045776611609308540657451454584324096 191561942608236107294793378432474274180010592583024640 cert34 = true := by
  decide +kernel
/-- The coverage subtree at node 36; `checked36` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert36 : Certificate 303 598 1651 := (.reject ⟨775, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked36 : Certificate.checkMask projection candidates clauses 15914343565113172576579217340816558670688751008949881340569990003097188609793844857274368 926336713898529563388567880069503262826159877325124551001286899731507347193856 cert36 = true := by
  decide +kernel
/-- The coverage subtree at node 38; `checked38` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert38 : Certificate 303 598 1651 := (.reject ⟨878, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked38 : Certificate.checkMask projection candidates clauses 15914343566039509290477746904205126550758254271776041217895114515412849281857149894393856 50216813883093446110686315385661370014445071223914586177536 cert38 = true := by
  decide +kernel
/-- The coverage subtree at node 40; `checked40` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert40 : Certificate 303 598 1651 := (.reject ⟨883, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked40 : Certificate.checkMask projection candidates clauses 15914343566039509290477746904255343364641347717886727533280775846741668125412862170497024 231584178474632390847141970017375815706539969331281166764541395684028569354240 cert40 = true := by
  decide +kernel
/-- The coverage subtree at node 42; `checked42` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert42 : Certificate 303 598 1651 := (.reject ⟨1044, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked42 : Certificate.checkMask projection candidates clauses 15914343566271093468952379295102485334658723533593267502612056974820583293428688429776896 1427247692705959881096971595677163338692820992 cert42 = true := by
  decide +kernel
/-- The coverage subtree at node 44; `checked44` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert44 : Certificate 303 598 1651 := (.reject ⟨692, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked44 : Certificate.checkMask projection candidates clauses 15914343566271093468952379295102485334658724960840960208571938033106552742923824812523520 7957171782556586274486115970349133441607298412757563479047423668976178179868736318603264 cert44 = true := by
  decide +kernel
/-- The coverage subtree at node 46; `checked46` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert46 : Certificate 303 598 1651 := (.reject ⟨1045, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked46 : Certificate.checkMask projection candidates clauses 23871515348827679743438495265451618776266023373598523687619361663397104695124358821052416 1766847064778384329583297500742918515827483896914304584349274403602694144 cert46 = true := by
  decide +kernel
/-- The coverage subtree at node 48; `checked48` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert48 : Certificate 303 598 1651 := (.reject ⟨1057, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked48 : Certificate.checkMask projection candidates clauses 23871515348827681510285560043835948359563524116517039515103258539016062816730560113672192 110427941548649020598956093796432407239217743593411811110268589890863104 cert48 = true := by
  decide +kernel
/-- The coverage subtree at node 50; `checked50` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert50 : Certificate 303 598 1651 := (.reject ⟨1066, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked50 : Certificate.checkMask projection candidates clauses 23871515348827681620713501592484968958519617912949446754321002093742247699330947694460928 23945242826029513411849172337909207221711001094193152 cert50 = true := by
  decide +kernel
/-- The coverage subtree at node 52; `checked52` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert52 : Certificate 303 598 1651 := (.reject ⟨766, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked52 : Certificate.checkMask projection candidates clauses 23871515348827681620713501592484968982464860738978960166170174392965828693373746478579712 38685626227668202310074369 cert52 = true := by
  decide +kernel
/-- The coverage subtree at node 54; `checked54` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert54 : Certificate 303 598 1651 := (.reject ⟨0, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked54 : Certificate.checkMask projection candidates clauses 23871515348827681620713501592484968982464860738978960166170174392965828693373746478579713 904625697166532776746648320380374280103671755200355592184490043264131399680 cert54 = true := by
  decide +kernel
/-- The coverage subtree at node 56; `checked56` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert56 : Certificate 303 598 1651 := (.reject ⟨1104, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked56 : Certificate.checkMask projection candidates clauses 23871515348828586246410668125261715630785241113259063837925374709872386955748808299905025 95780971304118053647396689235579950203839397446549504 cert56 = true := by
  decide +kernel
/-- The coverage subtree at node 58; `checked58` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert58 : Certificate 303 598 1651 := (.reject ⟨1273, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked58 : Certificate.checkMask projection candidates clauses 23871515348828586246410668125261715726566212417377117485322063906766710931920003436380161 42535295865155993559149494131281100800 cert58 = true := by
  decide +kernel
/-- The coverage subtree at node 60; `checked60` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert60 : Certificate 303 598 1651 := (.reject ⟨1650, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked60 : Certificate.checkMask projection candidates clauses 23871515348828586246410668125261715726566212417377160020617929024074643853745932407406593 237142198758023568227473377297792835283496928595231875191494758275874291812663296 cert60 = true := by
  decide +kernel
/-- The coverage subtree at node 62; `checked62` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert62 : Certificate 303 598 1651 := (.reject ⟨122, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked62 : Certificate.checkMask projection candidates clauses 23871515585970785004434236352735093024359047700874088615849804176883775901952021909995521 26328072917139296674479506920917608079762459476364946015887818752 cert62 = true := by
  decide +kernel
/-- The coverage subtree at node 64; `checked64` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert64 : Certificate 303 598 1651 := (.reject ⟨160, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked64 : Certificate.checkMask projection candidates clauses 23871515585970785004434262680808010163655722180381009533457883900657626039229835487739905 38685626227672600356585472 cert64 = true := by
  decide +kernel
/-- The coverage subtree at node 66; `checked66` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert66 : Certificate 303 598 1651 := (.reject ⟨161, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked66 : Certificate.checkMask projection candidates clauses 23871515585970785004434262680808010163655722180381009533457883900657626039234233534251009 38685626228231152263495680 cert66 = true := by
  decide +kernel
/-- The coverage subtree at node 68; `checked68` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert68 : Certificate 303 598 1651 := (.reject ⟨162, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked68 : Certificate.checkMask projection candidates clauses 23871515585970785004434262680808010163655722180381009533457883900657626039797183487672321 24519928653854221733733552434443632564127494157247709184 cert68 = true := by
  decide +kernel
/-- The coverage subtree at node 70; `checked70` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert70 : Certificate 303 598 1651 := (.reject ⟨198, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked70 : Certificate.checkMask projection candidates clauses 23871515585970785004434262680808034683584376034602743267010318305604563939623138425307137 12259964326927110866866776217241159095177581179778891776 cert70 = true := by
  decide +kernel
/-- The coverage subtree at node 72; `checked72` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert72 : Certificate 303 598 1651 := (.reject ⟨826, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked72 : Certificate.checkMask projection candidates clauses 23871515585970785004434262680808046943548702961713610133786535508078032889536115894124545 51422017416287688817342786954917203319396122028717573039718400 cert72 = true := by
  decide +kernel
/-- The coverage subtree at node 74; `checked74` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert74 : Certificate 303 598 1651 := (.reject ⟨830, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked74 : Certificate.checkMask projection candidates clauses 23871515585970785004434262732230064359836391779056397088703738788788528690585486623768577 649037146002479681234514351226880 cert74 = true := by
  decide +kernel
/-- The coverage subtree at node 76; `checked76` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert76 : Certificate 303 598 1651 := (.reject ⟨536, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked76 : Certificate.checkMask projection candidates clauses 23871515585970785004434262732230064359836391779056397089352775896105382144151798664921089 14474011154664524427946373126085988481658748083205109190558425669191451279360 cert76 = true := by
  decide +kernel
/-- The coverage subtree at node 78; `checked78` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert78 : Certificate 303 598 1651 := (.reject ⟨831, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked78 : Certificate.checkMask projection candidates clauses 23871515585985259015588927256658010732962477767538055837435980966610314342152787806126081 13803492693581127574869511724554050904902217983026399337993250757672960 cert78 = true := by
  decide +kernel
/-- The coverage subtree at node 80; `checked80` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert80 : Certificate 303 598 1651 := (.reject ⟨935, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked80 : Certificate.checkMask projection candidates clauses 23871515585985259029392419950239138307831989492092106742338198910951087452477836253724673 38685626227949677286785024 cert80 = true := by
  decide +kernel
/-- The coverage subtree at node 82; `checked82` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert82 : Certificate 303 598 1651 := (.reject ⟨191, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked82 : Certificate.checkMask projection candidates clauses 23871515585985259029392419950239138307831989492092106742338198910951087452759311230435329 105312291668557186697918027683670432318933781026776779456621051904 cert82 = true := by
  decide +kernel
/-- The coverage subtree at node 84; `checked84` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert84 : Certificate 303 598 1651 := (.reject ⟨201, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked84 : Certificate.checkMask projection candidates clauses 23871515585985259029392525262530806865018687410119790412770517806046488001870565541412865 52656145834278593348959013841835216159486233326502223829465563136 cert84 = true := by
  decide +kernel
/-- The coverage subtree at node 86; `checked86` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert86 : Certificate 303 598 1651 := (.reject ⟨204, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked86 : Certificate.checkMask projection candidates clauses 23871515585985259029392577918676641143612036369133632247986677253594188276426192696901633 485667223056432267729865476705879726660601709763034880312991788060953739503612198912 cert86 = true := by
  decide +kernel
/-- The coverage subtree at node 88; `checked88` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert88 : Certificate 303 598 1651 := (.reject ⟨331, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked88 : Certificate.checkMask projection candidates clauses 23872001253208315461660307784153347023338696970843395282866990206696623002497493999026177 38685626227668202312171520 cert88 = true := by
  decide +kernel
/-- The coverage subtree at node 90; `checked90` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert90 : Certificate 303 598 1651 := (.reject ⟨936, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked90 : Certificate.checkMask projection candidates clauses 23872001253208315461660307784153347023338696970843395282866990206696623002497494001123329 41103477866897460659486720 cert90 = true := by
  decide +kernel
/-- The coverage subtree at node 92; `checked92` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert92 : Certificate 303 598 1651 := (.reject ⟨947, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked92 : Certificate.checkMask projection candidates clauses 23872001253208315461660307784153347023338696970843395282866990209114474641726752350535681 822752278660603021077484591278675252530053559044458133984378880 cert92 = true := by
  decide +kernel
/-- The coverage subtree at node 94; `checked94` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert94 : Certificate 303 598 1651 := (.reject ⟨948, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked94 : Certificate.checkMask projection candidates clauses 23872001253208315461660308606905625683941718048327986561542242700482407458516684024840193 1645504557321206042154969182557350505021421491861248065658683392 cert94 = true := by
  decide +kernel
/-- The coverage subtree at node 96; `checked96` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert96 : Certificate 303 598 1651 := (.reject ⟨949, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked96 : Certificate.checkMask projection candidates clauses 23872001253208315461660310252410183005147760203297169118892747683218273092096547373449217 215679573337205118357336120696157045389097194065950807517031192068096 cert96 = true := by
  decide +kernel
/-- The coverage subtree at node 98; `checked98` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert98 : Certificate 303 598 1651 := (.reject ⟨964, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked98 : Certificate.checkMask projection candidates clauses 23872001253208315461875989825747388123505096323993326164281844838598597671945376255442945 11417981541647679048504973381823629293372047360 cert98 = true := by
  decide +kernel
/-- The coverage subtree at node 100; `checked100` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert100 : Certificate 303 598 1651 := (.reject ⟨714, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked100 : Certificate.checkMask projection candidates clauses 23872001253208315461875989825747388123505107741974867811960893304886353267906467317415937 38685626245682600819556352 cert100 = true := by
  decide +kernel
/-- The coverage subtree at node 102; `checked102` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert102 : Certificate 303 598 1651 := (.reject ⟨1113, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked102 : Certificate.checkMask projection candidates clauses 23872001253208315461875989825747388123505107741974867811960893304886353285920865826897921 38685626227669301821702144 cert102 = true := by
  decide +kernel
/-- The coverage subtree at node 104; `checked104` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert104 : Certificate 303 598 1651 := (.reject ⟨111, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked104 : Certificate.checkMask projection candidates clauses 23872001253208315461875989825747388123505107741974867811960893304886353285921965338525697 38685626227668752065888256 cert104 = true := by
  decide +kernel
/-- The coverage subtree at node 106; `checked106` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert106 : Certificate 303 598 1651 := (.reject ⟨1192, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked106 : Certificate.checkMask projection candidates clauses 23872001253208315461875989825747388123505107741974867811960893304886353285922515094339585 38685626227668339749027840 cert106 = true := by
  decide +kernel
/-- The coverage subtree at node 108; `checked108` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert108 : Certificate 303 598 1651 := (.reject ⟨109, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked108 : Certificate.checkMask projection candidates clauses 23872001253208315461875989825747388123505107741974867811960893304886353285922652533293057 118571099379011784113736688648896417641748464297615937615090192251771247061368832 cert108 = true := by
  decide +kernel
/-- The coverage subtree at node 110; `checked110` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert110 : Certificate 303 598 1651 := (.reject ⟨537, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked110 : Certificate.checkMask projection candidates clauses 23872001371779414840887773939484076772401525383723332109576830881290919310025697284587521 324518592344052954451358330650624 cert110 = true := by
  decide +kernel
/-- The coverage subtree at node 112; `checked112` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert112 : Certificate 303 598 1651 := (.reject ⟨1180, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked112 : Certificate.checkMask projection candidates clauses 23872001371779414840887773939484076772401525383723332109901349434949346036808853305163777 38987857682571859603750912 cert112 = true := by
  decide +kernel
/-- The coverage subtree at node 114; `checked114` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert114 : Certificate 303 598 1651 := (.reject ⟨375, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked114 : Certificate.checkMask projection candidates clauses 23872001371779414840887773939484076772401525383723332109901349435251577491712510598840321 59285549689505892056868344324448208820874232148807968826887909239719724685721600 cert114 = true := by
  decide +kernel
/-- The coverage subtree at node 116; `checked116` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert116 : Certificate 303 598 1651 := (.reject ⟨194, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked116 : Certificate.checkMask projection candidates clauses 23872001431064964530393665996352421096849734204597564258709318223453860503764032974487553 1298074253319333134800826392379392 cert116 = true := by
  decide +kernel
/-- The coverage subtree at node 118; `checked118` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert118 : Certificate 303 598 1651 := (.reject ⟨538, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked118 : Certificate.checkMask projection candidates clauses 23872001431064964530393665996352421096849734204597564260007392438087567410896657056792577 124330809102446660538845562036705210025114037699336929360116032908916101921335653957632 cert118 = true := by
  decide +kernel
/-- The coverage subtree at node 120; `checked120` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert120 : Certificate 303 598 1651 := (.reject ⟨1182, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked120 : Certificate.checkMask projection candidates clauses 23996332240167411190932511558389126306874848242296901189367508432310857285149790400675841 29642774844752946028434172162224104410437116074403984432786767733693963497897984 cert120 = true := by
  decide +kernel
/-- The coverage subtree at node 122; `checked122` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert122 : Certificate 303 598 1651 := (.reject ⟨1190, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked122 : Certificate.checkMask projection candidates clauses 23996332269810186035685457586823298469098952652734017263771492826411998791175551588499457 13479973333575319897333507543509815336818610896896513908754115198976 cert122 = true := by
  decide +kernel
/-- The coverage subtree at node 124; `checked124` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert124 : Certificate 303 598 1651 := (.reject ⟨1193, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked124 : Certificate.checkMask projection candidates clauses 23996332269810186035698937560156873788996286160277527079108311398623269077416103393624065 2787593149816327931377591011749247498321920 cert124 = true := by
  decide +kernel
/-- The coverage subtree at node 126; `checked126` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert126 : Certificate 303 598 1651 := (.reject ⟨658, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked126 : Certificate.checkMask projection candidates clauses 23996332269810186035698937560156873788996286163065120228924639291315233861497148581871617 696898287454082011858617423688463607136256 cert126 = true := by
  decide +kernel
/-- The coverage subtree at node 128; `checked128` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert128 : Certificate 303 598 1651 := (.reject ⟨662, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked128 : Certificate.checkMask projection candidates clauses 23996332269810186035698937560156873788996286163762018516378721264488225057517409878933505 44601490397061246321757062772964925322035200 cert128 = true := by
  decide +kernel
/-- The coverage subtree at node 130; `checked130` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert130 : Certificate 303 598 1651 := (.reject ⟨664, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked130 : Certificate.checkMask projection candidates clauses 23996332269810186035698937560156873788996286208363508913439967547559661602814132890894337 11150372599265311609453485363992383063064576 cert130 = true := by
  decide +kernel
/-- The coverage subtree at node 132; `checked132` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert132 : Certificate 303 598 1651 := (.reject ⟨665, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked132 : Certificate.checkMask projection candidates clauses 23996332269810186035698937560156873788996286219513881512705279118327520739138313643884545 89202980794122492604828499318261648333996032 cert132 = true := by
  decide +kernel
/-- The coverage subtree at node 134; `checked134` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert134 : Certificate 303 598 1651 := (.reject ⟨670, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked134 : Certificate.checkMask projection candidates clauses 23996332269810186035698937560156873788996286308716862306827771684470393829731759667806209 31082702275611665134711390509176302506278509424834232340029037241448696231485646045184 cert134 = true := by
  decide +kernel
/-- The coverage subtree at node 136; `checked136` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert136 : Certificate 303 598 1651 := (.reject ⟨673, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked136 : Certificate.checkMask projection candidates clauses 24027414972085797700833648950666050091502564818141696539167800683026216298295043003777025 22300745198530623180221344500316563816054784 cert136 = true := by
  decide +kernel
/-- The coverage subtree at node 138; `checked138` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert138 : Certificate 303 598 1651 := (.reject ⟨675, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked138 : Certificate.checkMask projection candidates clauses 24027414972085797700833648950666050091502564840442441737698423824561934570943404509757441 38685626227668477187981312 cert138 = true := by
  decide +kernel
/-- The coverage subtree at node 140; `checked140` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert140 : Certificate 303 598 1651 := (.reject ⟨677, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked140 : Certificate.checkMask projection candidates clauses 24027414972085797700833648950666050091502564840442441737698423824561934570943679387664385 509258994083621521567111422102344540262867098416484062659035112377280951168502378855923712 cert140 = true := by
  decide +kernel
/-- The coverage subtree at node 142; `checked142` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert142 : Certificate 303 598 1651 := (.reject ⟨679, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked142 : Certificate.checkMask projection candidates clauses 533286409055707319267945071053010590354369663256926504396733536163157259511777855933513729 497323236409786642155382248146820840100456150797347717440464015578785724680735685607424 cert142 = true := by
  decide +kernel
/-- The coverage subtree at node 144; `checked144` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert144 : Certificate 303 598 1651 := (.reject ⟨672, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked144 : Certificate.checkMask projection candidates clauses 533783732292117105910100453301157411194470119407723852114174000140050419008790389309046785 38685626227668236669812736 cert144 = true := by
  decide +kernel
/-- The coverage subtree at node 146; `checked146` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert146 : Certificate 303 598 1651 := (.reject ⟨1195, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked146 : Certificate.checkMask projection candidates clauses 533783732292117105910100453301157411194470119407723852114174000140050419008790423668785153 5846006549323611672814778016491359746826040246272 cert146 = true := by
  decide +kernel
/-- The coverage subtree at node 148; `checked148` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert148 : Certificate 303 598 1651 := (.reject ⟨744, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked148 : Certificate.checkMask projection candidates clauses 533783732292117105910100453301157411194475965414273175725846814879381284140869047398957057 411376139330301510538742295639337626284369592636063168147226624 cert148 = true := by
  decide +kernel
/-- The coverage subtree at node 150; `checked150` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert150 : Certificate 303 598 1651 := (.reject ⟨922, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked150 : Certificate.checkMask projection candidates clauses 533783732292117105910100453712533550524777475953015471365184441125065250549264013236109313 14134776518227074636666380005943348126619871175043637291200517812651032576 cert150 = true := by
  decide +kernel
/-- The coverage subtree at node 152; `checked152` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert152 : Certificate 303 598 1651 := (.reject ⟨1272, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked152 : Certificate.checkMask projection candidates clauses 533783732292117120044876971939608187191157481896363597985055616130016915522113623577067521 7237005577332262213973186563042994240829374041602573938092326668696880676864 cert152 = true := by
  decide +kernel
/-- The coverage subtree at node 154; `checked154` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert154 : Certificate 303 598 1651 := (.reject ⟨1277, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked154 : Certificate.checkMask projection candidates clauses 533783732292124357050454304201822160377720524890604427359097218665269381621114118147670017 38685626227668219489943552 cert154 = true := by
  decide +kernel
/-- The coverage subtree at node 170; `checked170` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert170 : Certificate 303 598 1651 := (.reject ⟨652, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked170 : Certificate.checkMask projection candidates clauses 533783732292124357050454304201822160377720524890604427359097218665269381621114135327539201 65509838709172170759666300358536737407104 cert170 = true := by
  decide +kernel
/-- The coverage subtree at node 172; `checked172` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert172 : Certificate 303 598 1651 := (.reject ⟨58, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked172 : Certificate.checkMask projection candidates clauses 533783732292124357050454304201822160377720524890604427359097218665269381621114135327801345 65509838709172170759666300358536737669248 cert172 = true := by
  decide +kernel
/-- The coverage subtree at node 175; `checked175` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert175 : Certificate 303 598 1651 := (.reject ⟨66, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked175 : Certificate.checkMask projection candidates clauses 533783732292124357050454304201822160377720524890604427359097218665269381621114135328325633 7410693711191606500441936870530359479560666311144372912337769248425114985382016 cert175 = true := by
  decide +kernel
/-- The coverage subtree at node 192; `checked192` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert192 : Certificate 303 598 1651 := (.reject ⟨1582, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked192 : Certificate.checkMask projection candidates clauses 533783732292124357050457674195155554207694858267490304812931423308322199192674273279606785 4074072924010857927134926087102566897396500417828359729814198242470541525811722808066130048 cert192 = true := by
  decide +kernel
/-- The coverage subtree at node 194; `checked194` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert194 : Certificate 303 598 1651 := (.reject ⟨145, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked194 : Certificate.checkMask projection candidates clauses 4607855684961096529587349051013911876310631645599362806085212322017084798719347685646401537 971341885754598034710283810575293563630496487228624994093498336168341537336966856832 cert194 = true := by
  decide +kernel
/-- The coverage subtree at node 196; `checked196` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert196 : Certificate 303 598 1651 := (.reject ⟨1630, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked196 : Certificate.checkMask projection candidates clauses 4607855684961096529587349051013911876310631645599362806168289071753642040775835626913923073 8148144876679830099671817463921323219499437205160232231086479141179304125338396220432924800 cert196 = true := by
  decide +kernel
/-- The coverage subtree at node 272; `checked272` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert272 : Certificate 303 598 1651 := (.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨58, of_decide_eq_true rfl⟩
(.reject ⟨839, of_decide_eq_true rfl⟩)
(.split ⟨151, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨230, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨202, of_decide_eq_true rfl⟩
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨263, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨836, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨37, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨36, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨39, of_decide_eq_true rfl⟩)
(.split ⟨232, of_decide_eq_true rfl⟩
(.reject ⟨837, of_decide_eq_true rfl⟩)
(.split ⟨231, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨1041, of_decide_eq_true rfl⟩)
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1218, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1219, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨1220, of_decide_eq_true rfl⟩)
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨476, of_decide_eq_true rfl⟩)
(.split ⟨225, of_decide_eq_true rfl⟩
(.reject ⟨1221, of_decide_eq_true rfl⟩)
(.split ⟨271, of_decide_eq_true rfl⟩
(.reject ⟨1223, of_decide_eq_true rfl⟩)
(.split ⟨272, of_decide_eq_true rfl⟩
(.reject ⟨1224, of_decide_eq_true rfl⟩)
(.split ⟨277, of_decide_eq_true rfl⟩
(.reject ⟨1225, of_decide_eq_true rfl⟩)
(.split ⟨168, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨152, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨171, of_decide_eq_true rfl⟩
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨297, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨296, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨0, of_decide_eq_true rfl⟩)
(.accept ⟨6, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨42, of_decide_eq_true rfl⟩)
(.reject ⟨237, of_decide_eq_true rfl⟩)))
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨1283, of_decide_eq_true rfl⟩)
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨92, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨108, of_decide_eq_true rfl⟩)
(.accept ⟨114, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨145, of_decide_eq_true rfl⟩)
(.reject ⟨237, of_decide_eq_true rfl⟩))))))
(.reject ⟨68, of_decide_eq_true rfl⟩))
(.reject ⟨1300, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨471, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.reject ⟨819, of_decide_eq_true rfl⟩)
(.split ⟨296, of_decide_eq_true rfl⟩
(.accept ⟨8, of_decide_eq_true rfl⟩)
(.accept ⟨116, of_decide_eq_true rfl⟩)))
(.reject ⟨237, of_decide_eq_true rfl⟩))))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨296, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨3, of_decide_eq_true rfl⟩)
(.accept ⟨45, of_decide_eq_true rfl⟩))
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨1283, of_decide_eq_true rfl⟩)
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨92, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨111, of_decide_eq_true rfl⟩)
(.accept ⟨148, of_decide_eq_true rfl⟩)))))
(.reject ⟨68, of_decide_eq_true rfl⟩))
(.reject ⟨1300, of_decide_eq_true rfl⟩))
(.reject ⟨471, of_decide_eq_true rfl⟩))
(.reject ⟨236, of_decide_eq_true rfl⟩))))
(.reject ⟨1285, of_decide_eq_true rfl⟩))
(.reject ⟨729, of_decide_eq_true rfl⟩))
(.reject ⟨761, of_decide_eq_true rfl⟩))
(.reject ⟨735, of_decide_eq_true rfl⟩))
(.reject ⟨710, of_decide_eq_true rfl⟩))
(.reject ⟨684, of_decide_eq_true rfl⟩))
(.reject ⟨1226, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨1217, of_decide_eq_true rfl⟩))
(.reject ⟨814, of_decide_eq_true rfl⟩)))
(.reject ⟨926, of_decide_eq_true rfl⟩))
(.reject ⟨1038, of_decide_eq_true rfl⟩))))))))
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨297, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨296, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨13, of_decide_eq_true rfl⟩)
(.accept ⟨22, of_decide_eq_true rfl⟩))
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨48, of_decide_eq_true rfl⟩)
(.accept ⟨54, of_decide_eq_true rfl⟩)))
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨1283, of_decide_eq_true rfl⟩)
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨92, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨121, of_decide_eq_true rfl⟩)
(.accept ⟨130, of_decide_eq_true rfl⟩))
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨151, of_decide_eq_true rfl⟩)
(.accept ⟨157, of_decide_eq_true rfl⟩))))))
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.split ⟨296, of_decide_eq_true rfl⟩
(.accept ⟨19, of_decide_eq_true rfl⟩)
(.accept ⟨127, of_decide_eq_true rfl⟩))
(.reject ⟨238, of_decide_eq_true rfl⟩))
(.reject ⟨237, of_decide_eq_true rfl⟩)))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨296, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨16, of_decide_eq_true rfl⟩)
(.accept ⟨26, of_decide_eq_true rfl⟩))
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨51, of_decide_eq_true rfl⟩)
(.accept ⟨58, of_decide_eq_true rfl⟩)))
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨1283, of_decide_eq_true rfl⟩)
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨92, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨124, of_decide_eq_true rfl⟩)
(.accept ⟨133, of_decide_eq_true rfl⟩))
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨154, of_decide_eq_true rfl⟩)
(.accept ⟨160, of_decide_eq_true rfl⟩))))))
(.reject ⟨236, of_decide_eq_true rfl⟩))))
(.reject ⟨1285, of_decide_eq_true rfl⟩))
(.split ⟨231, of_decide_eq_true rfl⟩
(.reject ⟨926, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨928, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨296, of_decide_eq_true rfl⟩
(.accept ⟨30, of_decide_eq_true rfl⟩)
(.accept ⟨136, of_decide_eq_true rfl⟩))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨296, of_decide_eq_true rfl⟩
(.accept ⟨34, of_decide_eq_true rfl⟩)
(.accept ⟨139, of_decide_eq_true rfl⟩)))))
(.reject ⟨927, of_decide_eq_true rfl⟩))
(.reject ⟨238, of_decide_eq_true rfl⟩))))
(.reject ⟨68, of_decide_eq_true rfl⟩))
(.reject ⟨1300, of_decide_eq_true rfl⟩))
(.reject ⟨1040, of_decide_eq_true rfl⟩))
(.reject ⟨472, of_decide_eq_true rfl⟩)))
(.reject ⟨1162, of_decide_eq_true rfl⟩))
(.reject ⟨1267, of_decide_eq_true rfl⟩))
(.reject ⟨910, of_decide_eq_true rfl⟩))
(.reject ⟨462, of_decide_eq_true rfl⟩))
(.reject ⟨1264, of_decide_eq_true rfl⟩))
(.reject ⟨440, of_decide_eq_true rfl⟩))
(.reject ⟨252, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.split ⟨231, of_decide_eq_true rfl⟩
(.reject ⟨1031, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1032, of_decide_eq_true rfl⟩)
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨1034, of_decide_eq_true rfl⟩)
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨837, of_decide_eq_true rfl⟩)
(.split ⟨296, of_decide_eq_true rfl⟩
(.split ⟨297, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨62, of_decide_eq_true rfl⟩)
(.reject ⟨927, of_decide_eq_true rfl⟩))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨440, of_decide_eq_true rfl⟩))
(.reject ⟨252, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨150, of_decide_eq_true rfl⟩))
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨530, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.accept ⟨66, of_decide_eq_true rfl⟩)
(.reject ⟨440, of_decide_eq_true rfl⟩))
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨202, of_decide_eq_true rfl⟩
(.reject ⟨253, of_decide_eq_true rfl⟩)
(.split ⟨287, of_decide_eq_true rfl⟩
(.reject ⟨462, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨1263, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨37, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨36, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨39, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.accept ⟨68, of_decide_eq_true rfl⟩)
(.accept ⟨70, of_decide_eq_true rfl⟩)))))))))))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨593, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.accept ⟨77, of_decide_eq_true rfl⟩)
(.accept ⟨88, of_decide_eq_true rfl⟩))
(.reject ⟨440, of_decide_eq_true rfl⟩))
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨202, of_decide_eq_true rfl⟩
(.reject ⟨253, of_decide_eq_true rfl⟩)
(.split ⟨287, of_decide_eq_true rfl⟩
(.reject ⟨462, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨1263, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨37, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨36, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨39, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.accept ⟨79, of_decide_eq_true rfl⟩)
(.accept ⟨81, of_decide_eq_true rfl⟩))
(.split ⟨126, of_decide_eq_true rfl⟩
(.reject ⟨594, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.accept ⟨90, of_decide_eq_true rfl⟩)
(.accept ⟨92, of_decide_eq_true rfl⟩)))))))))))))))))
(.reject ⟨68, of_decide_eq_true rfl⟩))
(.reject ⟨1300, of_decide_eq_true rfl⟩))
(.reject ⟨1284, of_decide_eq_true rfl⟩))
(.reject ⟨1201, of_decide_eq_true rfl⟩)))
(.reject ⟨1035, of_decide_eq_true rfl⟩))))
(.reject ⟨471, of_decide_eq_true rfl⟩))
(.reject ⟨238, of_decide_eq_true rfl⟩))))
(.reject ⟨431, of_decide_eq_true rfl⟩))
(.reject ⟨313, of_decide_eq_true rfl⟩))
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨189, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨202, of_decide_eq_true rfl⟩
(.split ⟨297, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨230, of_decide_eq_true rfl⟩
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨263, of_decide_eq_true rfl⟩
(.split ⟨296, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨149, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.accept ⟨98, of_decide_eq_true rfl⟩)
(.reject ⟨434, of_decide_eq_true rfl⟩))
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.accept ⟨102, of_decide_eq_true rfl⟩)
(.accept ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨1040, of_decide_eq_true rfl⟩)))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.reject ⟨236, of_decide_eq_true rfl⟩))
(.reject ⟨167, of_decide_eq_true rfl⟩))
(.reject ⟨152, of_decide_eq_true rfl⟩)))
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨1283, of_decide_eq_true rfl⟩)
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨92, of_decide_eq_true rfl⟩)
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨836, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨37, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨36, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨39, of_decide_eq_true rfl⟩)
(.split ⟨232, of_decide_eq_true rfl⟩
(.reject ⟨837, of_decide_eq_true rfl⟩)
(.split ⟨231, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨1041, of_decide_eq_true rfl⟩)
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1218, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1219, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨1220, of_decide_eq_true rfl⟩)
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨476, of_decide_eq_true rfl⟩)
(.split ⟨225, of_decide_eq_true rfl⟩
(.reject ⟨1221, of_decide_eq_true rfl⟩)
(.split ⟨271, of_decide_eq_true rfl⟩
(.reject ⟨1223, of_decide_eq_true rfl⟩)
(.split ⟨272, of_decide_eq_true rfl⟩
(.reject ⟨1224, of_decide_eq_true rfl⟩)
(.split ⟨277, of_decide_eq_true rfl⟩
(.reject ⟨1225, of_decide_eq_true rfl⟩)
(.split ⟨168, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨152, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨171, of_decide_eq_true rfl⟩
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨163, of_decide_eq_true rfl⟩)
(.accept ⟨169, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨188, of_decide_eq_true rfl⟩)
(.reject ⟨237, of_decide_eq_true rfl⟩)))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨166, of_decide_eq_true rfl⟩)
(.accept ⟨191, of_decide_eq_true rfl⟩))
(.reject ⟨236, of_decide_eq_true rfl⟩))))
(.reject ⟨729, of_decide_eq_true rfl⟩))
(.reject ⟨761, of_decide_eq_true rfl⟩))
(.reject ⟨735, of_decide_eq_true rfl⟩))
(.reject ⟨710, of_decide_eq_true rfl⟩))
(.reject ⟨684, of_decide_eq_true rfl⟩))
(.reject ⟨1226, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨1217, of_decide_eq_true rfl⟩))
(.reject ⟨814, of_decide_eq_true rfl⟩)))
(.reject ⟨1038, of_decide_eq_true rfl⟩))))))))
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨173, of_decide_eq_true rfl⟩)
(.accept ⟨182, of_decide_eq_true rfl⟩))
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨194, of_decide_eq_true rfl⟩)
(.accept ⟨200, of_decide_eq_true rfl⟩)))
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨179, of_decide_eq_true rfl⟩)
(.reject ⟨238, of_decide_eq_true rfl⟩))
(.reject ⟨237, of_decide_eq_true rfl⟩)))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨176, of_decide_eq_true rfl⟩)
(.accept ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨197, of_decide_eq_true rfl⟩)
(.accept ⟨203, of_decide_eq_true rfl⟩)))
(.reject ⟨236, of_decide_eq_true rfl⟩))))
(.reject ⟨1040, of_decide_eq_true rfl⟩)))))
(.reject ⟨438, of_decide_eq_true rfl⟩)))
(.reject ⟨1162, of_decide_eq_true rfl⟩))
(.reject ⟨1267, of_decide_eq_true rfl⟩))
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.reject ⟨1031, of_decide_eq_true rfl⟩)
(.split ⟨296, of_decide_eq_true rfl⟩
(.reject ⟨167, of_decide_eq_true rfl⟩)
(.reject ⟨1201, of_decide_eq_true rfl⟩)))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.reject ⟨150, of_decide_eq_true rfl⟩)))
(.reject ⟨68, of_decide_eq_true rfl⟩))
(.reject ⟨1300, of_decide_eq_true rfl⟩))
(.reject ⟨1285, of_decide_eq_true rfl⟩))
(.reject ⟨910, of_decide_eq_true rfl⟩))
(.reject ⟨462, of_decide_eq_true rfl⟩))
(.reject ⟨1264, of_decide_eq_true rfl⟩))
(.reject ⟨439, of_decide_eq_true rfl⟩))
(.reject ⟨252, of_decide_eq_true rfl⟩))
(.reject ⟨190, of_decide_eq_true rfl⟩)))
(.reject ⟨164, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨153, of_decide_eq_true rfl⟩)))
(.reject ⟨97, of_decide_eq_true rfl⟩))
(.reject ⟨90, of_decide_eq_true rfl⟩))
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨60, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨93, of_decide_eq_true rfl⟩)
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨92, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨94, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨95, of_decide_eq_true rfl⟩)
(.split ⟨296, of_decide_eq_true rfl⟩
(.reject ⟨148, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨202, of_decide_eq_true rfl⟩
(.split ⟨230, of_decide_eq_true rfl⟩
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨263, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨297, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨836, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨37, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨36, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨39, of_decide_eq_true rfl⟩)
(.split ⟨232, of_decide_eq_true rfl⟩
(.reject ⟨837, of_decide_eq_true rfl⟩)
(.split ⟨231, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨1041, of_decide_eq_true rfl⟩)
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1218, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1219, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨1220, of_decide_eq_true rfl⟩)
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨476, of_decide_eq_true rfl⟩)
(.split ⟨225, of_decide_eq_true rfl⟩
(.reject ⟨1221, of_decide_eq_true rfl⟩)
(.split ⟨271, of_decide_eq_true rfl⟩
(.reject ⟨1223, of_decide_eq_true rfl⟩)
(.split ⟨272, of_decide_eq_true rfl⟩
(.reject ⟨1224, of_decide_eq_true rfl⟩)
(.split ⟨277, of_decide_eq_true rfl⟩
(.reject ⟨1225, of_decide_eq_true rfl⟩)
(.split ⟨168, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨152, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨171, of_decide_eq_true rfl⟩
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨276, of_decide_eq_true rfl⟩)
(.accept ⟨308, of_decide_eq_true rfl⟩))
(.reject ⟨313, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨189, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨394, of_decide_eq_true rfl⟩)
(.accept ⟨418, of_decide_eq_true rfl⟩))))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨279, of_decide_eq_true rfl⟩)
(.accept ⟨311, of_decide_eq_true rfl⟩))
(.reject ⟨313, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨189, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨397, of_decide_eq_true rfl⟩)
(.accept ⟨421, of_decide_eq_true rfl⟩))))))
(.reject ⟨729, of_decide_eq_true rfl⟩))
(.reject ⟨761, of_decide_eq_true rfl⟩))
(.reject ⟨735, of_decide_eq_true rfl⟩))
(.reject ⟨710, of_decide_eq_true rfl⟩))
(.reject ⟨684, of_decide_eq_true rfl⟩))
(.reject ⟨1226, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨1217, of_decide_eq_true rfl⟩))
(.reject ⟨814, of_decide_eq_true rfl⟩)))
(.reject ⟨1038, of_decide_eq_true rfl⟩))))))))
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨282, of_decide_eq_true rfl⟩)
(.accept ⟨288, of_decide_eq_true rfl⟩))
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨314, of_decide_eq_true rfl⟩)
(.accept ⟨320, of_decide_eq_true rfl⟩)))
(.reject ⟨313, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨189, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨400, of_decide_eq_true rfl⟩)
(.accept ⟨406, of_decide_eq_true rfl⟩))
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨424, of_decide_eq_true rfl⟩)
(.accept ⟨430, of_decide_eq_true rfl⟩)))))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨285, of_decide_eq_true rfl⟩)
(.accept ⟨292, of_decide_eq_true rfl⟩))
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨317, of_decide_eq_true rfl⟩)
(.accept ⟨324, of_decide_eq_true rfl⟩)))
(.reject ⟨313, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨189, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨403, of_decide_eq_true rfl⟩)
(.accept ⟨409, of_decide_eq_true rfl⟩))
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨427, of_decide_eq_true rfl⟩)
(.accept ⟨433, of_decide_eq_true rfl⟩)))))))
(.reject ⟨1040, of_decide_eq_true rfl⟩)))
(.reject ⟨1285, of_decide_eq_true rfl⟩))
(.split ⟨231, of_decide_eq_true rfl⟩
(.reject ⟨926, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨928, of_decide_eq_true rfl⟩)
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨1038, of_decide_eq_true rfl⟩)
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.accept ⟨296, of_decide_eq_true rfl⟩)
(.accept ⟨412, of_decide_eq_true rfl⟩))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨57, of_decide_eq_true rfl⟩
(.accept ⟨300, of_decide_eq_true rfl⟩)
(.accept ⟨415, of_decide_eq_true rfl⟩))))
(.reject ⟨1040, of_decide_eq_true rfl⟩))))
(.reject ⟨927, of_decide_eq_true rfl⟩))))
(.reject ⟨1162, of_decide_eq_true rfl⟩))
(.reject ⟨1267, of_decide_eq_true rfl⟩))
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.reject ⟨1031, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1032, of_decide_eq_true rfl⟩)
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨1034, of_decide_eq_true rfl⟩)
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨837, of_decide_eq_true rfl⟩)
(.split ⟨297, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.accept ⟨328, of_decide_eq_true rfl⟩)
(.accept ⟨436, of_decide_eq_true rfl⟩))
(.reject ⟨1284, of_decide_eq_true rfl⟩)))
(.reject ⟨1035, of_decide_eq_true rfl⟩)))
(.reject ⟨927, of_decide_eq_true rfl⟩))))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.reject ⟨150, of_decide_eq_true rfl⟩)))
(.reject ⟨910, of_decide_eq_true rfl⟩))
(.reject ⟨462, of_decide_eq_true rfl⟩))
(.reject ⟨1264, of_decide_eq_true rfl⟩))
(.reject ⟨440, of_decide_eq_true rfl⟩))
(.reject ⟨252, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨530, of_decide_eq_true rfl⟩)
(.split ⟨230, of_decide_eq_true rfl⟩
(.reject ⟨531, of_decide_eq_true rfl⟩)
(.split ⟨231, of_decide_eq_true rfl⟩
(.reject ⟨926, of_decide_eq_true rfl⟩)
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨928, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1032, of_decide_eq_true rfl⟩)
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨837, of_decide_eq_true rfl⟩)
(.split ⟨297, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.accept ⟨332, of_decide_eq_true rfl⟩)
(.reject ⟨440, of_decide_eq_true rfl⟩))
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨202, of_decide_eq_true rfl⟩
(.reject ⟨253, of_decide_eq_true rfl⟩)
(.split ⟨287, of_decide_eq_true rfl⟩
(.reject ⟨462, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨1263, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨37, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨36, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨39, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.accept ⟨334, of_decide_eq_true rfl⟩)
(.accept ⟨336, of_decide_eq_true rfl⟩)))))))))))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨593, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.accept ⟨343, of_decide_eq_true rfl⟩)
(.accept ⟨354, of_decide_eq_true rfl⟩))
(.reject ⟨440, of_decide_eq_true rfl⟩))
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨202, of_decide_eq_true rfl⟩
(.reject ⟨253, of_decide_eq_true rfl⟩)
(.split ⟨287, of_decide_eq_true rfl⟩
(.reject ⟨462, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨1263, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨37, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨36, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨39, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.accept ⟨345, of_decide_eq_true rfl⟩)
(.accept ⟨347, of_decide_eq_true rfl⟩))
(.split ⟨126, of_decide_eq_true rfl⟩
(.reject ⟨594, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.accept ⟨356, of_decide_eq_true rfl⟩)
(.accept ⟨358, of_decide_eq_true rfl⟩)))))))))))))))
(.reject ⟨313, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨189, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.accept ⟨439, of_decide_eq_true rfl⟩)
(.accept ⟨441, of_decide_eq_true rfl⟩))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨55, of_decide_eq_true rfl⟩
(.accept ⟨445, of_decide_eq_true rfl⟩)
(.accept ⟨447, of_decide_eq_true rfl⟩))))
(.reject ⟨590, of_decide_eq_true rfl⟩))
(.reject ⟨439, of_decide_eq_true rfl⟩))))
(.reject ⟨1284, of_decide_eq_true rfl⟩)))
(.reject ⟨1035, of_decide_eq_true rfl⟩))))))))
(.reject ⟨68, of_decide_eq_true rfl⟩))
(.reject ⟨1300, of_decide_eq_true rfl⟩))
(.reject ⟨471, of_decide_eq_true rfl⟩))
(.reject ⟨438, of_decide_eq_true rfl⟩))
(.reject ⟨235, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨177, of_decide_eq_true rfl⟩))
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨134, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨176, of_decide_eq_true rfl⟩)
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.reject ⟨702, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨703, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨704, of_decide_eq_true rfl⟩)
(.split ⟨167, of_decide_eq_true rfl⟩
(.reject ⟨705, of_decide_eq_true rfl⟩)
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨706, of_decide_eq_true rfl⟩)
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨928, of_decide_eq_true rfl⟩)
(.split ⟨230, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨1038, of_decide_eq_true rfl⟩)
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨202, of_decide_eq_true rfl⟩
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨263, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨296, of_decide_eq_true rfl⟩
(.accept ⟨36, of_decide_eq_true rfl⟩)
(.accept ⟨141, of_decide_eq_true rfl⟩))
(.reject ⟨97, of_decide_eq_true rfl⟩))
(.reject ⟨90, of_decide_eq_true rfl⟩))
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨60, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨93, of_decide_eq_true rfl⟩)
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨92, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨94, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨95, of_decide_eq_true rfl⟩)
(.split ⟨296, of_decide_eq_true rfl⟩
(.reject ⟨148, of_decide_eq_true rfl⟩)
(.accept ⟨302, of_decide_eq_true rfl⟩))))))))
(.reject ⟨68, of_decide_eq_true rfl⟩))
(.reject ⟨1300, of_decide_eq_true rfl⟩))
(.reject ⟨1162, of_decide_eq_true rfl⟩))
(.reject ⟨1267, of_decide_eq_true rfl⟩))
(.reject ⟨910, of_decide_eq_true rfl⟩))
(.reject ⟨462, of_decide_eq_true rfl⟩))
(.reject ⟨1264, of_decide_eq_true rfl⟩))
(.reject ⟨1040, of_decide_eq_true rfl⟩)))
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.reject ⟨1032, of_decide_eq_true rfl⟩))))))))
(.reject ⟨471, of_decide_eq_true rfl⟩))
(.reject ⟨238, of_decide_eq_true rfl⟩)))
(.reject ⟨701, of_decide_eq_true rfl⟩))
(.reject ⟨431, of_decide_eq_true rfl⟩))
(.reject ⟨313, of_decide_eq_true rfl⟩))
(.reject ⟨697, of_decide_eq_true rfl⟩))
(.reject ⟨440, of_decide_eq_true rfl⟩))
(.reject ⟨255, of_decide_eq_true rfl⟩))))
(.reject ⟨133, of_decide_eq_true rfl⟩))))
(.reject ⟨598, of_decide_eq_true rfl⟩))
(.reject ⟨308, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked272 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 1018602647467674572143635472337819208630019338973410339336371922446560288123091400078246376 cert272 = true := by
  decide +kernel
/-- The coverage subtree at node 273; `checked273` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert273 : Certificate 303 598 1651 := (.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨202, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.reject ⟨1023, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨189, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨151, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨1024, of_decide_eq_true rfl⟩)
(.split ⟨296, of_decide_eq_true rfl⟩
(.reject ⟨1028, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨1030, of_decide_eq_true rfl⟩)
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨92, of_decide_eq_true rfl⟩)
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨230, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨263, of_decide_eq_true rfl⟩
(.split ⟨297, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨836, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨37, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨36, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨39, of_decide_eq_true rfl⟩)
(.split ⟨232, of_decide_eq_true rfl⟩
(.reject ⟨837, of_decide_eq_true rfl⟩)
(.split ⟨231, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨1041, of_decide_eq_true rfl⟩)
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1218, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1219, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨1220, of_decide_eq_true rfl⟩)
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨476, of_decide_eq_true rfl⟩)
(.split ⟨225, of_decide_eq_true rfl⟩
(.reject ⟨1221, of_decide_eq_true rfl⟩)
(.split ⟨271, of_decide_eq_true rfl⟩
(.reject ⟨1223, of_decide_eq_true rfl⟩)
(.split ⟨272, of_decide_eq_true rfl⟩
(.reject ⟨1224, of_decide_eq_true rfl⟩)
(.split ⟨277, of_decide_eq_true rfl⟩
(.reject ⟨1225, of_decide_eq_true rfl⟩)
(.split ⟨168, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨152, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨171, of_decide_eq_true rfl⟩
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨206, of_decide_eq_true rfl⟩)
(.accept ⟨212, of_decide_eq_true rfl⟩))
(.reject ⟨597, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.accept ⟨240, of_decide_eq_true rfl⟩)
(.accept ⟨243, of_decide_eq_true rfl⟩))
(.reject ⟨237, of_decide_eq_true rfl⟩)))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨209, of_decide_eq_true rfl⟩)
(.accept ⟨246, of_decide_eq_true rfl⟩))
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨596, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨597, of_decide_eq_true rfl⟩)
(.accept ⟨249, of_decide_eq_true rfl⟩))))
(.reject ⟨236, of_decide_eq_true rfl⟩))))
(.reject ⟨729, of_decide_eq_true rfl⟩))
(.reject ⟨761, of_decide_eq_true rfl⟩))
(.reject ⟨735, of_decide_eq_true rfl⟩))
(.reject ⟨710, of_decide_eq_true rfl⟩))
(.reject ⟨684, of_decide_eq_true rfl⟩))
(.reject ⟨1226, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨1217, of_decide_eq_true rfl⟩))
(.reject ⟨814, of_decide_eq_true rfl⟩)))
(.reject ⟨1038, of_decide_eq_true rfl⟩))))))))
(.reject ⟨434, of_decide_eq_true rfl⟩))
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.accept ⟨216, of_decide_eq_true rfl⟩)
(.accept ⟨218, of_decide_eq_true rfl⟩))
(.split ⟨86, of_decide_eq_true rfl⟩
(.accept ⟨225, of_decide_eq_true rfl⟩)
(.accept ⟨227, of_decide_eq_true rfl⟩)))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.accept ⟨231, of_decide_eq_true rfl⟩)
(.accept ⟨233, of_decide_eq_true rfl⟩))
(.reject ⟨238, of_decide_eq_true rfl⟩)))
(.reject ⟨597, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨252, of_decide_eq_true rfl⟩)
(.accept ⟨264, of_decide_eq_true rfl⟩))
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨596, of_decide_eq_true rfl⟩)
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨255, of_decide_eq_true rfl⟩)
(.accept ⟨267, of_decide_eq_true rfl⟩))))
(.reject ⟨429, of_decide_eq_true rfl⟩))
(.reject ⟨237, of_decide_eq_true rfl⟩)))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨222, of_decide_eq_true rfl⟩)
(.accept ⟨237, of_decide_eq_true rfl⟩))
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨258, of_decide_eq_true rfl⟩)
(.accept ⟨270, of_decide_eq_true rfl⟩)))
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨596, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨597, of_decide_eq_true rfl⟩)
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨261, of_decide_eq_true rfl⟩)
(.accept ⟨273, of_decide_eq_true rfl⟩)))))
(.reject ⟨428, of_decide_eq_true rfl⟩))
(.reject ⟨236, of_decide_eq_true rfl⟩))))
(.reject ⟨1040, of_decide_eq_true rfl⟩)))
(.reject ⟨1285, of_decide_eq_true rfl⟩))
(.reject ⟨1162, of_decide_eq_true rfl⟩))
(.reject ⟨1267, of_decide_eq_true rfl⟩))
(.reject ⟨462, of_decide_eq_true rfl⟩))
(.reject ⟨1264, of_decide_eq_true rfl⟩))
(.reject ⟨1201, of_decide_eq_true rfl⟩))
(.reject ⟨164, of_decide_eq_true rfl⟩))
(.reject ⟨153, of_decide_eq_true rfl⟩))
(.reject ⟨97, of_decide_eq_true rfl⟩))
(.reject ⟨90, of_decide_eq_true rfl⟩))
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨60, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨95, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨230, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨263, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨297, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨836, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨37, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨36, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨39, of_decide_eq_true rfl⟩)
(.split ⟨232, of_decide_eq_true rfl⟩
(.reject ⟨837, of_decide_eq_true rfl⟩)
(.split ⟨231, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨1041, of_decide_eq_true rfl⟩)
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1218, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1219, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨1220, of_decide_eq_true rfl⟩)
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨476, of_decide_eq_true rfl⟩)
(.split ⟨225, of_decide_eq_true rfl⟩
(.reject ⟨1221, of_decide_eq_true rfl⟩)
(.split ⟨271, of_decide_eq_true rfl⟩
(.reject ⟨1223, of_decide_eq_true rfl⟩)
(.split ⟨272, of_decide_eq_true rfl⟩
(.reject ⟨1224, of_decide_eq_true rfl⟩)
(.split ⟨277, of_decide_eq_true rfl⟩
(.reject ⟨1225, of_decide_eq_true rfl⟩)
(.split ⟨168, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨152, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨171, of_decide_eq_true rfl⟩
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨472, of_decide_eq_true rfl⟩)
(.accept ⟨506, of_decide_eq_true rfl⟩))
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨596, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨597, of_decide_eq_true rfl⟩)
(.accept ⟨509, of_decide_eq_true rfl⟩))))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨475, of_decide_eq_true rfl⟩)
(.accept ⟨512, of_decide_eq_true rfl⟩))
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨596, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨597, of_decide_eq_true rfl⟩)
(.accept ⟨515, of_decide_eq_true rfl⟩))))))
(.reject ⟨729, of_decide_eq_true rfl⟩))
(.reject ⟨761, of_decide_eq_true rfl⟩))
(.reject ⟨735, of_decide_eq_true rfl⟩))
(.reject ⟨710, of_decide_eq_true rfl⟩))
(.reject ⟨684, of_decide_eq_true rfl⟩))
(.reject ⟨1226, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨1217, of_decide_eq_true rfl⟩))
(.reject ⟨814, of_decide_eq_true rfl⟩)))
(.reject ⟨1038, of_decide_eq_true rfl⟩))))))))
(.reject ⟨434, of_decide_eq_true rfl⟩))
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.accept ⟨478, of_decide_eq_true rfl⟩)
(.accept ⟨480, of_decide_eq_true rfl⟩))
(.split ⟨86, of_decide_eq_true rfl⟩
(.accept ⟨487, of_decide_eq_true rfl⟩)
(.accept ⟨489, of_decide_eq_true rfl⟩)))
(.reject ⟨597, of_decide_eq_true rfl⟩))
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨518, of_decide_eq_true rfl⟩)
(.accept ⟨530, of_decide_eq_true rfl⟩))
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨596, of_decide_eq_true rfl⟩)
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨521, of_decide_eq_true rfl⟩)
(.accept ⟨534, of_decide_eq_true rfl⟩))))
(.reject ⟨429, of_decide_eq_true rfl⟩)))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨484, of_decide_eq_true rfl⟩)
(.accept ⟨494, of_decide_eq_true rfl⟩))
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨524, of_decide_eq_true rfl⟩)
(.accept ⟨538, of_decide_eq_true rfl⟩)))
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨596, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨597, of_decide_eq_true rfl⟩)
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨527, of_decide_eq_true rfl⟩)
(.accept ⟨542, of_decide_eq_true rfl⟩)))))
(.reject ⟨428, of_decide_eq_true rfl⟩))))
(.reject ⟨1040, of_decide_eq_true rfl⟩)))
(.reject ⟨1285, of_decide_eq_true rfl⟩))
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.reject ⟨926, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨928, of_decide_eq_true rfl⟩)
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨1038, of_decide_eq_true rfl⟩)
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.accept ⟨498, of_decide_eq_true rfl⟩)
(.accept ⟨502, of_decide_eq_true rfl⟩))
(.reject ⟨1040, of_decide_eq_true rfl⟩))))
(.reject ⟨597, of_decide_eq_true rfl⟩))
(.reject ⟨927, of_decide_eq_true rfl⟩)))
(.reject ⟨436, of_decide_eq_true rfl⟩)))
(.reject ⟨1162, of_decide_eq_true rfl⟩))
(.reject ⟨1267, of_decide_eq_true rfl⟩))
(.reject ⟨462, of_decide_eq_true rfl⟩))
(.reject ⟨1264, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.split ⟨231, of_decide_eq_true rfl⟩
(.reject ⟨1031, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1032, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨1034, of_decide_eq_true rfl⟩)
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨837, of_decide_eq_true rfl⟩)
(.split ⟨297, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.accept ⟨546, of_decide_eq_true rfl⟩)
(.accept ⟨550, of_decide_eq_true rfl⟩))
(.reject ⟨462, of_decide_eq_true rfl⟩))
(.reject ⟨1264, of_decide_eq_true rfl⟩))
(.reject ⟨927, of_decide_eq_true rfl⟩))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.reject ⟨150, of_decide_eq_true rfl⟩))
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨530, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.accept ⟨554, of_decide_eq_true rfl⟩)
(.accept ⟨558, of_decide_eq_true rfl⟩))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨131, of_decide_eq_true rfl⟩
(.accept ⟨562, of_decide_eq_true rfl⟩)
(.accept ⟨566, of_decide_eq_true rfl⟩))))))
(.reject ⟨1284, of_decide_eq_true rfl⟩)))
(.reject ⟨1035, of_decide_eq_true rfl⟩)))
(.reject ⟨429, of_decide_eq_true rfl⟩)))))
(.reject ⟨235, of_decide_eq_true rfl⟩)))))
(.reject ⟨68, of_decide_eq_true rfl⟩))
(.reject ⟨1300, of_decide_eq_true rfl⟩))))))
(.reject ⟨177, of_decide_eq_true rfl⟩))
(.reject ⟨697, of_decide_eq_true rfl⟩))
(.reject ⟨590, of_decide_eq_true rfl⟩))
(.reject ⟨190, of_decide_eq_true rfl⟩))))
(.reject ⟨911, of_decide_eq_true rfl⟩))
(.reject ⟨440, of_decide_eq_true rfl⟩))
(.reject ⟨257, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked273 : Certificate.checkMask projection candidates clauses 12755999590299040874661994522944773340989934564745892436894407257792688538148577767175487489 1018602647467674572142772754044470388156589994490625711154815533825038989803696084550271464 cert273 = true := by
  decide +kernel
/-- The coverage subtree at node 271; `checked271` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert271 : Certificate 303 598 1651 := .split ⟨229, of_decide_eq_true rfl⟩ cert272 cert273
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked271 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 1018602647467674572142772754044470388156589994490625711154815533825038989803696084550271464 cert271 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 1018602647467674572142772754044470388156589994490625711154815533825038989803696084550271464 12755999590299040874661994522944773340989934564745892436894407257792688538148577767175487489 1018602647467674572143635472337819208630019338973410339336371922446560288123091400078246376 ⟨229, of_decide_eq_true rfl⟩ cert272 cert273 (by decide +kernel) checked272 checked273
/-- The coverage subtree at node 274; `checked274` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert274 : Certificate 303 598 1651 := (.reject ⟨1253, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked274 : Certificate.checkMask projection candidates clauses 12756003475636825326119273643575238167554318505076785912991893372795986717637752862064508929 1018598762129890120684630915120656741118776709676947606875773030200219511995125674133275112 cert274 = true := by
  decide +kernel
/-- The coverage subtree at node 270; `checked270` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert270 : Certificate 303 598 1651 := .split ⟨281, of_decide_eq_true rfl⟩ cert271 cert274
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked270 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 1018598762129890120684630915120656741118776709676947606875773030200219511995125674133275112 cert270 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 1018598762129890120684630915120656741118776709676947606875773030200219511995125674133275112 12756003475636825326119273643575238167554318505076785912991893372795986717637752862064508929 1018602647467674572142772754044470388156589994490625711154815533825038989803696084550271464 ⟨281, of_decide_eq_true rfl⟩ cert271 cert274 (by decide +kernel) checked271 checked274
/-- The coverage subtree at node 275; `checked275` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert275 : Certificate 303 598 1651 := (.reject ⟨1109, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked275 : Certificate.checkMask projection candidates clauses 12755999590299044493163920470782531507109786741760228223399871670438793472878682698932813825 1018598762129886502181842248989549754525495188179827192188752228932593278945625426847973864 cert275 = true := by
  decide +kernel
/-- The coverage subtree at node 269; `checked269` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert269 : Certificate 303 598 1651 := .split ⟨251, of_decide_eq_true rfl⟩ cert270 cert275
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked269 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 1018598762129886502181842248989549754525495188179827192188752228932593278945625426847973864 cert269 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 1018598762129886502181842248989549754525495188179827192188752228932593278945625426847973864 12755999590299044493163920470782531507109786741760228223399871670438793472878682698932813825 1018598762129890120684630915120656741118776709676947606875773030200219511995125674133275112 ⟨251, of_decide_eq_true rfl⟩ cert270 cert275 (by decide +kernel) checked270 checked275
/-- The coverage subtree at node 276; `checked276` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert276 : Certificate 303 598 1651 := (.reject ⟨1231, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked276 : Certificate.checkMask projection candidates clauses 12755999711715846638769198737117793696986436885413535249471570947409442848510700276973043713 1018598640713080738073775316523180578055563523029399751430032150694317670264107601522442728 cert276 = true := by
  decide +kernel
/-- The coverage subtree at node 268; `checked268` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert268 : Certificate 303 598 1651 := .split ⟨276, of_decide_eq_true rfl⟩ cert269 cert276
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked268 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 1018598640713080738073775316523180578055563523029399751430032150694317670264107601522442728 cert268 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 1018598640713080738073775316523180578055563523029399751430032150694317670264107601522442728 12755999711715846638769198737117793696986436885413535249471570947409442848510700276973043713 1018598762129886502181842248989549754525495188179827192188752228932593278945625426847973864 ⟨276, of_decide_eq_true rfl⟩ cert269 cert276 (by decide +kernel) checked269 checked276
/-- The coverage subtree at node 277; `checked277` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert277 : Certificate 303 598 1651 := (.reject ⟨1099, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked277 : Certificate.checkMask projection candidates clauses 12755999590299040987739343950468021613847545267809892821671820269210780559611979334375178241 1018598640713080624995563170706583484724523475482614738471062750654704350481310718794777064 cert277 = true := by
  decide +kernel
/-- The coverage subtree at node 267; `checked267` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert267 : Certificate 303 598 1651 := .split ⟨246, of_decide_eq_true rfl⟩ cert268 cert277
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked267 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 1018598640713080624995563170706583484724523475482614738471062750654704350481310718794777064 cert267 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 1018598640713080624995563170706583484724523475482614738471062750654704350481310718794777064 12755999590299040987739343950468021613847545267809892821671820269210780559611979334375178241 1018598640713080738073775316523180578055563523029399751430032150694317670264107601522442728 ⟨246, of_decide_eq_true rfl⟩ cert268 cert277 (by decide +kernel) checked268 checked277
/-- The coverage subtree at node 278; `checked278` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert278 : Certificate 303 598 1651 := (.reject ⟨1095, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked278 : Certificate.checkMask projection candidates clauses 12755999590299040931200237877559723067182025244036500315192335569190973899720580893011345409 1018598640713080568456457097798284938059003451709222231991578050634897690589912277430944232 cert278 = true := by
  decide +kernel
/-- The coverage subtree at node 266; `checked266` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert266 : Certificate 303 598 1651 := .split ⟨245, of_decide_eq_true rfl⟩ cert267 cert278
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked266 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 1018598640713080568456457097798284938059003451709222231991578050634897690589912277430944232 cert266 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 1018598640713080568456457097798284938059003451709222231991578050634897690589912277430944232 12755999590299040931200237877559723067182025244036500315192335569190973899720580893011345409 1018598640713080624995563170706583484724523475482614738471062750654704350481310718794777064 ⟨245, of_decide_eq_true rfl⟩ cert267 cert278 (by decide +kernel) checked267 checked278
/-- The coverage subtree at node 279; `checked279` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert279 : Certificate 303 598 1651 := (.reject ⟨1091, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked279 : Certificate.checkMask projection candidates clauses 12755999590299040902930684841105573793849265232149804061952593219181070569774881672329428993 1018598640713080540186904061344135664726243439822525978751835700624994360644213056749027816 cert279 = true := by
  decide +kernel
/-- The coverage subtree at node 265; `checked265` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert265 : Certificate 303 598 1651 := .split ⟨244, of_decide_eq_true rfl⟩ cert266 cert279
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked265 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 1018598640713080540186904061344135664726243439822525978751835700624994360644213056749027816 cert265 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 1018598640713080540186904061344135664726243439822525978751835700624994360644213056749027816 12755999590299040902930684841105573793849265232149804061952593219181070569774881672329428993 1018598640713080568456457097798284938059003451709222231991578050634897690589912277430944232 ⟨244, of_decide_eq_true rfl⟩ cert266 cert279 (by decide +kernel) checked266 checked279
/-- The coverage subtree at node 280; `checked280` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert280 : Certificate 303 598 1651 := (.reject ⟨142, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked280 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804857112590181655975532478956532519682294009223033379934566088705 1018598640713080540186904061138447595061092684553154830932166887502152377440015573830451688 cert280 = true := by
  decide +kernel
/-- The coverage subtree at node 264; `checked264` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert264 : Certificate 303 598 1651 := .split ⟨207, of_decide_eq_true rfl⟩ cert265 cert280
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked264 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 1018598640713080540186904061138447595061092684553154830932166887502152377440015573830451688 cert264 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 1018598640713080540186904061138447595061092684553154830932166887502152377440015573830451688 12755999590299040874661131804857112590181655975532478956532519682294009223033379934566088705 1018598640713080540186904061344135664726243439822525978751835700624994360644213056749027816 ⟨207, of_decide_eq_true rfl⟩ cert265 cert280 (by decide +kernel) checked265 checked280
/-- The coverage subtree at node 281; `checked281` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert281 : Certificate 303 598 1651 := (.reject ⟨825, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked281 : Certificate.checkMask projection candidates clauses 12755999620653242315688148537768016814633988136550714668902530888730736141999561907978895361 1018598610358879099159887328021855300943609768265547970742486867942583475269636117499068904 cert281 = true := by
  decide +kernel
/-- The coverage subtree at node 263; `checked263` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert263 : Certificate 303 598 1651 := .split ⟨274, of_decide_eq_true rfl⟩ cert264 cert281
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked263 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 1018598610358879099159887328021855300943609768265547970742486867942583475269636117499068904 cert263 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 1018598610358879099159887328021855300943609768265547970742486867942583475269636117499068904 12755999620653242315688148537768016814633988136550714668902530888730736141999561907978895361 1018598640713080540186904061138447595061092684553154830932166887502152377440015573830451688 ⟨274, of_decide_eq_true rfl⟩ cert264 cert281 (by decide +kernel) checked264 checked281
/-- The coverage subtree at node 282; `checked282` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert282 : Certificate 303 598 1651 := (.reject ⟨674, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked282 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829184650670768129 1018598610358879099159887328021855300943609768265547970742486867942583475269633918475813352 cert282 = true := by
  decide +kernel
/-- The coverage subtree at node 262; `checked262` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert262 : Certificate 303 598 1651 := .split ⟨41, of_decide_eq_true rfl⟩ cert263 cert282
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked262 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 1018598610358879099159887328021855300943609768265547970742486867942583475269633918475813352 cert262 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 1018598610358879099159887328021855300943609768265547970742486867942583475269633918475813352 12755999590299040874661131804651424520516505220263107808712850869171167239829184650670768129 1018598610358879099159887328021855300943609768265547970742486867942583475269636117499068904 ⟨41, of_decide_eq_true rfl⟩ cert263 cert282 (by decide +kernel) checked263 checked282
/-- The coverage subtree at node 283; `checked283` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert283 : Certificate 303 598 1651 := (.reject ⟨468, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked283 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850888978207868395266850033500161 1018598610358879099159887328021855300943609768265547970742486848135542846703549520089825768 cert283 = true := by
  decide +kernel
/-- The coverage subtree at node 261; `checked261` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert261 : Certificate 303 598 1651 := .split ⟨94, of_decide_eq_true rfl⟩ cert262 cert283
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked261 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 1018598610358879099159887328021855300943609768265547970742486848135542846703549520089825768 cert261 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 1018598610358879099159887328021855300943609768265547970742486848135542846703549520089825768 12755999590299040874661131804651424520516505220263107808712850888978207868395266850033500161 1018598610358879099159887328021855300943609768265547970742486867942583475269633918475813352 ⟨94, of_decide_eq_true rfl⟩ cert262 cert283 (by decide +kernel) checked262 checked283
/-- The coverage subtree at node 284; `checked284` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert284 : Certificate 303 598 1651 := (.reject ⟨193, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked284 : Certificate.checkMask projection candidates clauses 12755999590299504043018081069433118804456539971894520888651513431427325070165214104166072321 1018598610358415930802938063240161017003575016634134890803824285879385016367517867571266024 cert284 = true := by
  decide +kernel
/-- The coverage subtree at node 260; `checked260` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert260 : Certificate 303 598 1651 := .split ⟨258, of_decide_eq_true rfl⟩ cert261 cert284
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked260 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 1018598610358415930802938063240161017003575016634134890803824285879385016367517867571266024 cert260 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 1018598610358415930802938063240161017003575016634134890803824285879385016367517867571266024 12755999590299504043018081069433118804456539971894520888651513431427325070165214104166072321 1018598610358879099159887328021855300943609768265547970742486848135542846703549520089825768 ⟨258, of_decide_eq_true rfl⟩ cert261 cert284 (by decide +kernel) checked261 checked284
/-- The coverage subtree at node 285; `checked285` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert285 : Certificate 303 598 1651 := (.reject ⟨192, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked285 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182460237447169 1018598610358415930802938063240161017003575016634134890803824285879385016367517858981331432 cert285 = true := by
  decide +kernel
/-- The coverage subtree at node 259; `checked259` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert259 : Certificate 303 598 1651 := .split ⟨33, of_decide_eq_true rfl⟩ cert260 cert285
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked259 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 1018598610358415930802938063240161017003575016634134890803824285879385016367517858981331432 cert259 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 1018598610358415930802938063240161017003575016634134890803824285879385016367517858981331432 12755999590299040874661131804651424520516505220263107808712850869171167239829182460237447169 1018598610358415930802938063240161017003575016634134890803824285879385016367517867571266024 ⟨33, of_decide_eq_true rfl⟩ cert260 cert285 (by decide +kernel) checked260 checked285
/-- The coverage subtree at node 294; `checked294` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert294 : Certificate 303 598 1651 := (.reject ⟨1293, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked294 : Certificate.checkMask projection candidates clauses 13774517578466283917795354648856113601042239417096075934030921093848357889710850804739211265 80622191172887668715219035471936481208376656567814470318926680532930229908967714308584 cert294 = true := by
  decide +kernel
/-- The coverage subtree at node 296; `checked296` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert296 : Certificate 303 598 1651 := (.reject ⟨1294, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked296 : Certificate.checkMask projection candidates clauses 13774517578466283917795354648856113601042239417096075934030921093848357890287311557042634753 80622191172887668715219035471936481208376656567814470318926685368632931906732109709800 cert296 = true := by
  decide +kernel
/-- The coverage subtree at node 298; `checked298` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert298 : Certificate 303 598 1651 := (.reject ⟨380, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked298 : Certificate.checkMask projection candidates clauses 13774517578466283917795354648856113601042239417096075934030921093853193593565770073741459457 80622191172887668715219035471936481208376656567814470319085136857958182123402498785768 cert298 = true := by
  decide +kernel
/-- The coverage subtree at node 300; `checked300` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert300 : Certificate 303 598 1651 := (.reject ⟨820, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked300 : Certificate.checkMask projection candidates clauses 13774517578466283917795354648856113601042239417096075934030921252309518622094445260829360129 4059208082451180805958277020646503202012025862946596209842638495678205629548482415149544 cert300 = true := by
  decide +kernel
/-- The coverage subtree at node 302; `checked302` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert302 : Certificate 303 598 1651 := (.reject ⟨1295, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked302 : Certificate.checkMask projection candidates clauses 13778496164357562210932597706841288167763043066302454715770444964124663898070545527833624577 88392866741790584998896883099230556834946283924023028403933930171885270589036244877800 cert302 = true := by
  decide +kernel
/-- The coverage subtree at node 304; `checked304` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert304 : Certificate 303 598 1651 := (.reject ⟨1255, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked304 : Certificate.checkMask projection candidates clauses 13778503935033131113848881384688915461838669635929810924328529971374302853687686348667617281 80622194878234524309337289026208001486389707872453979619424729795572341701435559363048 cert304 = true := by
  decide +kernel
/-- The coverage subtree at node 306; `checked306` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert306 : Certificate 303 598 1651 := (.reject ⟨1296, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked306 : Certificate.checkMask projection candidates clauses 13778503935036836460704475502942469733358947648981115563837830469423565496375939568816095233 80622191172887668715219035471936481208376656567814470318926680532929653450414434140648 cert306 = true := by
  decide +kernel
/-- The coverage subtree at node 308; `checked308` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert308 : Certificate 303 598 1651 := (.reject ⟨144, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked308 : Certificate.checkMask projection candidates clauses 13778503935036836460704475502942469733358947648981115563837830469423565496375941767839350785 80622191172915938268255489621209813968388543264067710061276690436259599147436092801512 cert308 = true := by
  decide +kernel
/-- The coverage subtree at node 310; `checked310` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert310 : Certificate 303 598 1651 := (.reject ⟨1299, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked310 : Certificate.checkMask projection candidates clauses 13778503935036836488974028539396619006691707660867811817077572819433468826321640988521267201 80743607978651776782151501841112951140041806995255229039004918808538334966040736416232 cert310 = true := by
  decide +kernel
/-- The coverage subtree at node 312; `checked312` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert312 : Certificate 303 598 1651 := (.reject ⟨1231, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked312 : Certificate.checkMask projection candidates clauses 13778504056453642253082095471862988183161639326018239257836292897671744435003158813846798337 80652545374328695731952152064230598691292944174674659998946240101831823827671742267880 cert312 = true := by
  decide +kernel
/-- The coverage subtree at node 314; `checked314` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert314 : Certificate 303 598 1651 := (.reject ⟨202, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked314 : Certificate.checkMask projection candidates clauses 13778504086807843694109112204979580477279122242305846118025972917231313337173538270178181121 80622191172944207821291943770483146728400429960320949803626700339589544846656774717928 cert314 = true := by
  decide +kernel
/-- The coverage subtree at node 316; `checked316` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert316 : Certificate 303 598 1651 := (.reject ⟨1212, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked316 : Certificate.checkMask projection candidates clauses 13778504086807843750648218277887879023944642266079238624505457617251119997064936711542013953 80622191172887668715219035471936481208376656567814802625925626761897879399980480971240 cert316 = true := by
  decide +kernel
/-- The coverage subtree at node 318; `checked318` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert318 : Certificate 303 598 1651 := (.reject ⟨1214, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked318 : Certificate.checkMask projection candidates clauses 13778504086807843750648218277887879023944642266079238624837764616197348965290888476612100097 80622191172887668715219241160006146359131925938962289987739803374912857645698329461224 cert318 = true := by
  decide +kernel
/-- The coverage subtree at node 320; `checked320` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert320 : Certificate 303 598 1651 := (.reject ⟨920, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked320 : Certificate.checkMask projection candidates clauses 13778504086807843750648218278093567093609793021348609772657433429320190948495085959530676225 80682899575769722748685268656524716174209231781534849678965799670733994207128073650664 cert320 = true := by
  decide +kernel
/-- The coverage subtree at node 324; `checked324` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert324 : Certificate 303 598 1651 := (.reject ⟨1218, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked324 : Certificate.checkMask projection candidates clauses 13778504147516246632702251744326751681844758853923823493036793468439328752835844872193441793 80622191172887668715219035471936481208376656567814470324007186454156854096401416700394 cert324 = true := by
  decide +kernel
/-- The coverage subtree at node 326; `checked326` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert326 : Certificate 303 598 1651 := (.reject ⟨1219, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked326 : Certificate.checkMask projection candidates clauses 13778504147516246632702251744326751681844758853923823493036793468439328752835844872193441795 80622191172887668715219035471936481208376656567814470324007186454156854096401416831464 cert326 = true := by
  decide +kernel
/-- The coverage subtree at node 328; `checked328` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert328 : Certificate 303 598 1651 := (.reject ⟨1220, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked328 : Certificate.checkMask projection candidates clauses 13778504147516246632702251744326751681844758853923823493036793468439328752835844872193572867 80622191172887668715219035471936481208376656567814470324324099104213911446775592501736 cert328 = true := by
  decide +kernel
/-- The coverage subtree at node 330; `checked330` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert330 : Certificate 303 598 1651 := (.reject ⟨476, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked330 : Certificate.checkMask projection candidates clauses 13778504147516246632702251744326751681844758853923823493036793785351978809893195246369374211 80622191172887668715219035471936481208376656567814470326542487654613312899394823111144 cert330 = true := by
  decide +kernel
/-- The coverage subtree at node 332; `checked332` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert332 : Certificate 303 598 1651 := (.reject ⟨1221, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked332 : Certificate.checkMask projection candidates clauses 13778504147516246632702251744326751681844758853923823493036796320653179266351998239775784963 80622191172887668769138928806237760797710686741853731671281475299237999058608637198824 cert332 = true := by
  decide +kernel
/-- The coverage subtree at node 334; `checked334` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert334 : Certificate 303 598 1651 := (.reject ⟨1223, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked334 : Certificate.checkMask projection candidates clauses 13778504147516246632702305664220085983124348187953997532298143594942024347496960446996283395 80625985448067797092310675045973245893741192518671994034009631400269625393833458123240 cert334 = true := by
  decide +kernel
/-- The coverage subtree at node 336; `checked336` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert336 : Certificate 303 598 1651 := (.reject ⟨1224, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked336 : Certificate.checkMask projection candidates clauses 13778504151310521812830682755859660019889033552489948389821853597386970460268257879037706243 80629779723247925469402314620010010579105728469529517744012076346382396691265499546088 cert336 = true := by
  decide +kernel
/-- The coverage subtree at node 338; `checked338` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert338 : Certificate 303 598 1651 := (.reject ⟨1225, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked338 : Certificate.checkMask projection candidates clauses 13778504158899072173087436939138808093418404281561850104869273602276862685810852743120551939 80865024784415884849083968210289421071706957422695987764163663005374217132052067762664 cert338 = true := by
  decide +kernel
/-- The coverage subtree at node 340; `checked340` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert340 : Certificate 303 598 1651 := (.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨58, of_decide_eq_true rfl⟩
(.reject ⟨839, of_decide_eq_true rfl⟩)
(.split ⟨151, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨230, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨202, of_decide_eq_true rfl⟩
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨263, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨246, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨297, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨836, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨37, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨36, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨39, of_decide_eq_true rfl⟩)
(.split ⟨232, of_decide_eq_true rfl⟩
(.reject ⟨837, of_decide_eq_true rfl⟩)
(.split ⟨231, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨296, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨2, of_decide_eq_true rfl⟩)
(.accept ⟨10, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨44, of_decide_eq_true rfl⟩)
(.reject ⟨237, of_decide_eq_true rfl⟩)))
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨1283, of_decide_eq_true rfl⟩)
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨92, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨110, of_decide_eq_true rfl⟩)
(.accept ⟨118, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨147, of_decide_eq_true rfl⟩)
(.reject ⟨237, of_decide_eq_true rfl⟩))))))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨296, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨5, of_decide_eq_true rfl⟩)
(.accept ⟨47, of_decide_eq_true rfl⟩))
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨1283, of_decide_eq_true rfl⟩)
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨92, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨113, of_decide_eq_true rfl⟩)
(.accept ⟨150, of_decide_eq_true rfl⟩)))))
(.reject ⟨236, of_decide_eq_true rfl⟩))))
(.reject ⟨1038, of_decide_eq_true rfl⟩))))))))
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨296, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨15, of_decide_eq_true rfl⟩)
(.accept ⟨24, of_decide_eq_true rfl⟩))
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨50, of_decide_eq_true rfl⟩)
(.accept ⟨56, of_decide_eq_true rfl⟩)))
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨1283, of_decide_eq_true rfl⟩)
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨92, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨123, of_decide_eq_true rfl⟩)
(.accept ⟨132, of_decide_eq_true rfl⟩))
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨153, of_decide_eq_true rfl⟩)
(.accept ⟨159, of_decide_eq_true rfl⟩))))))
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.split ⟨296, of_decide_eq_true rfl⟩
(.accept ⟨21, of_decide_eq_true rfl⟩)
(.accept ⟨129, of_decide_eq_true rfl⟩))
(.reject ⟨238, of_decide_eq_true rfl⟩))
(.reject ⟨237, of_decide_eq_true rfl⟩)))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨296, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨18, of_decide_eq_true rfl⟩)
(.accept ⟨28, of_decide_eq_true rfl⟩))
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨53, of_decide_eq_true rfl⟩)
(.accept ⟨60, of_decide_eq_true rfl⟩)))
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨1283, of_decide_eq_true rfl⟩)
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨92, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨126, of_decide_eq_true rfl⟩)
(.accept ⟨135, of_decide_eq_true rfl⟩))
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨156, of_decide_eq_true rfl⟩)
(.accept ⟨162, of_decide_eq_true rfl⟩))))))
(.reject ⟨236, of_decide_eq_true rfl⟩))))
(.reject ⟨1040, of_decide_eq_true rfl⟩)))
(.reject ⟨1285, of_decide_eq_true rfl⟩))
(.split ⟨231, of_decide_eq_true rfl⟩
(.reject ⟨926, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨928, of_decide_eq_true rfl⟩)
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨1038, of_decide_eq_true rfl⟩)
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨296, of_decide_eq_true rfl⟩
(.accept ⟨32, of_decide_eq_true rfl⟩)
(.accept ⟨138, of_decide_eq_true rfl⟩))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨296, of_decide_eq_true rfl⟩
(.accept ⟨38, of_decide_eq_true rfl⟩)
(.accept ⟨143, of_decide_eq_true rfl⟩))))
(.reject ⟨1040, of_decide_eq_true rfl⟩))))
(.reject ⟨927, of_decide_eq_true rfl⟩))
(.reject ⟨238, of_decide_eq_true rfl⟩))))
(.reject ⟨68, of_decide_eq_true rfl⟩))
(.reject ⟨1300, of_decide_eq_true rfl⟩))
(.reject ⟨1099, of_decide_eq_true rfl⟩))
(.reject ⟨467, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨471, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.reject ⟨819, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨836, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨37, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨36, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨39, of_decide_eq_true rfl⟩)
(.split ⟨232, of_decide_eq_true rfl⟩
(.reject ⟨837, of_decide_eq_true rfl⟩)
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨297, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨246, of_decide_eq_true rfl⟩
(.split ⟨296, of_decide_eq_true rfl⟩
(.accept ⟨11, of_decide_eq_true rfl⟩)
(.accept ⟨119, of_decide_eq_true rfl⟩))
(.reject ⟨1099, of_decide_eq_true rfl⟩))
(.split ⟨246, of_decide_eq_true rfl⟩
(.reject ⟨203, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨466, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨67, of_decide_eq_true rfl⟩)
(.split ⟨296, of_decide_eq_true rfl⟩
(.accept ⟨12, of_decide_eq_true rfl⟩)
(.accept ⟨120, of_decide_eq_true rfl⟩))))))
(.reject ⟨1285, of_decide_eq_true rfl⟩))
(.reject ⟨926, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨472, of_decide_eq_true rfl⟩))
(.reject ⟨238, of_decide_eq_true rfl⟩))
(.reject ⟨237, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.reject ⟨236, of_decide_eq_true rfl⟩))))
(.reject ⟨1162, of_decide_eq_true rfl⟩))
(.reject ⟨1267, of_decide_eq_true rfl⟩))
(.reject ⟨910, of_decide_eq_true rfl⟩))
(.reject ⟨462, of_decide_eq_true rfl⟩))
(.reject ⟨1264, of_decide_eq_true rfl⟩))
(.reject ⟨440, of_decide_eq_true rfl⟩))
(.reject ⟨252, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.split ⟨231, of_decide_eq_true rfl⟩
(.reject ⟨1031, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1032, of_decide_eq_true rfl⟩)
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨1034, of_decide_eq_true rfl⟩)
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨837, of_decide_eq_true rfl⟩)
(.split ⟨246, of_decide_eq_true rfl⟩
(.split ⟨296, of_decide_eq_true rfl⟩
(.split ⟨297, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨64, of_decide_eq_true rfl⟩)
(.reject ⟨927, of_decide_eq_true rfl⟩))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨440, of_decide_eq_true rfl⟩))
(.reject ⟨252, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨150, of_decide_eq_true rfl⟩))
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨530, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.accept ⟨72, of_decide_eq_true rfl⟩)
(.reject ⟨440, of_decide_eq_true rfl⟩))
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨202, of_decide_eq_true rfl⟩
(.reject ⟨253, of_decide_eq_true rfl⟩)
(.split ⟨287, of_decide_eq_true rfl⟩
(.reject ⟨462, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨1263, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨37, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨36, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨39, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.accept ⟨73, of_decide_eq_true rfl⟩)
(.accept ⟨74, of_decide_eq_true rfl⟩)))))))))))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨593, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.accept ⟨83, of_decide_eq_true rfl⟩)
(.accept ⟨94, of_decide_eq_true rfl⟩))
(.reject ⟨440, of_decide_eq_true rfl⟩))
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨202, of_decide_eq_true rfl⟩
(.reject ⟨253, of_decide_eq_true rfl⟩)
(.split ⟨287, of_decide_eq_true rfl⟩
(.reject ⟨462, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨1263, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨37, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨36, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨39, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.accept ⟨84, of_decide_eq_true rfl⟩)
(.accept ⟨85, of_decide_eq_true rfl⟩))
(.split ⟨126, of_decide_eq_true rfl⟩
(.reject ⟨594, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.accept ⟨95, of_decide_eq_true rfl⟩)
(.accept ⟨96, of_decide_eq_true rfl⟩)))))))))))))))))
(.reject ⟨68, of_decide_eq_true rfl⟩))
(.reject ⟨1300, of_decide_eq_true rfl⟩))
(.reject ⟨1284, of_decide_eq_true rfl⟩))
(.reject ⟨1201, of_decide_eq_true rfl⟩))
(.reject ⟨1099, of_decide_eq_true rfl⟩)))
(.reject ⟨1035, of_decide_eq_true rfl⟩))))
(.reject ⟨467, of_decide_eq_true rfl⟩))
(.reject ⟨471, of_decide_eq_true rfl⟩))
(.reject ⟨238, of_decide_eq_true rfl⟩))))
(.reject ⟨431, of_decide_eq_true rfl⟩))
(.reject ⟨313, of_decide_eq_true rfl⟩))
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨189, of_decide_eq_true rfl⟩)
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨202, of_decide_eq_true rfl⟩
(.split ⟨297, of_decide_eq_true rfl⟩
(.split ⟨230, of_decide_eq_true rfl⟩
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨263, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨246, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨296, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨149, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.accept ⟨100, of_decide_eq_true rfl⟩)
(.reject ⟨434, of_decide_eq_true rfl⟩))
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.accept ⟨106, of_decide_eq_true rfl⟩)
(.accept ⟨107, of_decide_eq_true rfl⟩))
(.reject ⟨1040, of_decide_eq_true rfl⟩)))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.reject ⟨236, of_decide_eq_true rfl⟩))
(.reject ⟨167, of_decide_eq_true rfl⟩))
(.reject ⟨152, of_decide_eq_true rfl⟩)))
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨1283, of_decide_eq_true rfl⟩)
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨92, of_decide_eq_true rfl⟩)
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨836, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨37, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨36, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨39, of_decide_eq_true rfl⟩)
(.split ⟨232, of_decide_eq_true rfl⟩
(.reject ⟨837, of_decide_eq_true rfl⟩)
(.split ⟨231, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨165, of_decide_eq_true rfl⟩)
(.accept ⟨171, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨190, of_decide_eq_true rfl⟩)
(.reject ⟨237, of_decide_eq_true rfl⟩)))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨168, of_decide_eq_true rfl⟩)
(.accept ⟨193, of_decide_eq_true rfl⟩))
(.reject ⟨236, of_decide_eq_true rfl⟩))))
(.reject ⟨1038, of_decide_eq_true rfl⟩))))))))
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨175, of_decide_eq_true rfl⟩)
(.accept ⟨184, of_decide_eq_true rfl⟩))
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨196, of_decide_eq_true rfl⟩)
(.accept ⟨202, of_decide_eq_true rfl⟩)))
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨181, of_decide_eq_true rfl⟩)
(.reject ⟨238, of_decide_eq_true rfl⟩))
(.reject ⟨237, of_decide_eq_true rfl⟩)))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨178, of_decide_eq_true rfl⟩)
(.accept ⟨187, of_decide_eq_true rfl⟩))
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨199, of_decide_eq_true rfl⟩)
(.accept ⟨205, of_decide_eq_true rfl⟩)))
(.reject ⟨236, of_decide_eq_true rfl⟩))))
(.reject ⟨1040, of_decide_eq_true rfl⟩)))))
(.reject ⟨438, of_decide_eq_true rfl⟩)))
(.reject ⟨68, of_decide_eq_true rfl⟩))
(.reject ⟨1300, of_decide_eq_true rfl⟩))
(.reject ⟨1099, of_decide_eq_true rfl⟩))
(.reject ⟨467, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨190, of_decide_eq_true rfl⟩)
(.split ⟨246, of_decide_eq_true rfl⟩
(.reject ⟨203, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨466, of_decide_eq_true rfl⟩)
(.split ⟨300, of_decide_eq_true rfl⟩
(.reject ⟨68, of_decide_eq_true rfl⟩)
(.split ⟨232, of_decide_eq_true rfl⟩
(.reject ⟨469, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨471, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨836, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨37, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨36, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨39, of_decide_eq_true rfl⟩)
(.split ⟨296, of_decide_eq_true rfl⟩
(.accept ⟨101, of_decide_eq_true rfl⟩)
(.accept ⟨172, of_decide_eq_true rfl⟩)))))))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨434, of_decide_eq_true rfl⟩))
(.reject ⟨472, of_decide_eq_true rfl⟩))
(.reject ⟨238, of_decide_eq_true rfl⟩))
(.reject ⟨237, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.reject ⟨236, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨1162, of_decide_eq_true rfl⟩))
(.reject ⟨1267, of_decide_eq_true rfl⟩))
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.reject ⟨1031, of_decide_eq_true rfl⟩)
(.split ⟨296, of_decide_eq_true rfl⟩
(.reject ⟨167, of_decide_eq_true rfl⟩)
(.reject ⟨1201, of_decide_eq_true rfl⟩)))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.reject ⟨150, of_decide_eq_true rfl⟩)))
(.reject ⟨1285, of_decide_eq_true rfl⟩))
(.reject ⟨910, of_decide_eq_true rfl⟩))
(.reject ⟨462, of_decide_eq_true rfl⟩))
(.reject ⟨1264, of_decide_eq_true rfl⟩))
(.reject ⟨439, of_decide_eq_true rfl⟩))
(.reject ⟨252, of_decide_eq_true rfl⟩)))
(.reject ⟨164, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨153, of_decide_eq_true rfl⟩)))
(.reject ⟨100, of_decide_eq_true rfl⟩))
(.reject ⟨97, of_decide_eq_true rfl⟩))
(.reject ⟨90, of_decide_eq_true rfl⟩))
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨60, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨93, of_decide_eq_true rfl⟩)
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨92, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨94, of_decide_eq_true rfl⟩)
(.split ⟨296, of_decide_eq_true rfl⟩
(.reject ⟨148, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨246, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨202, of_decide_eq_true rfl⟩
(.split ⟨230, of_decide_eq_true rfl⟩
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨263, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨297, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨836, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨37, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨36, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨39, of_decide_eq_true rfl⟩)
(.split ⟨232, of_decide_eq_true rfl⟩
(.reject ⟨837, of_decide_eq_true rfl⟩)
(.split ⟨231, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨278, of_decide_eq_true rfl⟩)
(.accept ⟨310, of_decide_eq_true rfl⟩))
(.reject ⟨313, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨189, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨396, of_decide_eq_true rfl⟩)
(.accept ⟨420, of_decide_eq_true rfl⟩))))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨281, of_decide_eq_true rfl⟩)
(.accept ⟨313, of_decide_eq_true rfl⟩))
(.reject ⟨313, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨189, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨399, of_decide_eq_true rfl⟩)
(.accept ⟨423, of_decide_eq_true rfl⟩))))))
(.reject ⟨1038, of_decide_eq_true rfl⟩))))))))
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨284, of_decide_eq_true rfl⟩)
(.accept ⟨290, of_decide_eq_true rfl⟩))
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨316, of_decide_eq_true rfl⟩)
(.accept ⟨322, of_decide_eq_true rfl⟩)))
(.reject ⟨313, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨189, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨402, of_decide_eq_true rfl⟩)
(.accept ⟨408, of_decide_eq_true rfl⟩))
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨426, of_decide_eq_true rfl⟩)
(.accept ⟨432, of_decide_eq_true rfl⟩)))))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨287, of_decide_eq_true rfl⟩)
(.accept ⟨294, of_decide_eq_true rfl⟩))
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨319, of_decide_eq_true rfl⟩)
(.accept ⟨326, of_decide_eq_true rfl⟩)))
(.reject ⟨313, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨189, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨405, of_decide_eq_true rfl⟩)
(.accept ⟨411, of_decide_eq_true rfl⟩))
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨429, of_decide_eq_true rfl⟩)
(.accept ⟨435, of_decide_eq_true rfl⟩)))))))
(.reject ⟨1040, of_decide_eq_true rfl⟩)))
(.reject ⟨1285, of_decide_eq_true rfl⟩))
(.split ⟨231, of_decide_eq_true rfl⟩
(.reject ⟨926, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨928, of_decide_eq_true rfl⟩)
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨1038, of_decide_eq_true rfl⟩)
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.accept ⟨298, of_decide_eq_true rfl⟩)
(.accept ⟨414, of_decide_eq_true rfl⟩))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨57, of_decide_eq_true rfl⟩
(.accept ⟨304, of_decide_eq_true rfl⟩)
(.accept ⟨417, of_decide_eq_true rfl⟩))))
(.reject ⟨1040, of_decide_eq_true rfl⟩))))
(.reject ⟨927, of_decide_eq_true rfl⟩))))
(.reject ⟨1162, of_decide_eq_true rfl⟩))
(.reject ⟨1267, of_decide_eq_true rfl⟩))
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.reject ⟨1031, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1032, of_decide_eq_true rfl⟩)
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨1034, of_decide_eq_true rfl⟩)
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨837, of_decide_eq_true rfl⟩)
(.split ⟨297, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.accept ⟨330, of_decide_eq_true rfl⟩)
(.accept ⟨438, of_decide_eq_true rfl⟩))
(.reject ⟨1284, of_decide_eq_true rfl⟩)))
(.reject ⟨1035, of_decide_eq_true rfl⟩)))
(.reject ⟨927, of_decide_eq_true rfl⟩))))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.reject ⟨150, of_decide_eq_true rfl⟩)))
(.reject ⟨910, of_decide_eq_true rfl⟩))
(.reject ⟨462, of_decide_eq_true rfl⟩))
(.reject ⟨1264, of_decide_eq_true rfl⟩))
(.reject ⟨440, of_decide_eq_true rfl⟩))
(.reject ⟨252, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨530, of_decide_eq_true rfl⟩)
(.split ⟨230, of_decide_eq_true rfl⟩
(.reject ⟨531, of_decide_eq_true rfl⟩)
(.split ⟨231, of_decide_eq_true rfl⟩
(.reject ⟨926, of_decide_eq_true rfl⟩)
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨928, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1032, of_decide_eq_true rfl⟩)
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨837, of_decide_eq_true rfl⟩)
(.split ⟨297, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.accept ⟨338, of_decide_eq_true rfl⟩)
(.reject ⟨440, of_decide_eq_true rfl⟩))
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨202, of_decide_eq_true rfl⟩
(.reject ⟨253, of_decide_eq_true rfl⟩)
(.split ⟨287, of_decide_eq_true rfl⟩
(.reject ⟨462, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨1263, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨37, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨36, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨39, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.accept ⟨339, of_decide_eq_true rfl⟩)
(.accept ⟨340, of_decide_eq_true rfl⟩)))))))))))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨593, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.accept ⟨349, of_decide_eq_true rfl⟩)
(.accept ⟨360, of_decide_eq_true rfl⟩))
(.reject ⟨440, of_decide_eq_true rfl⟩))
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨202, of_decide_eq_true rfl⟩
(.reject ⟨253, of_decide_eq_true rfl⟩)
(.split ⟨287, of_decide_eq_true rfl⟩
(.reject ⟨462, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨1263, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨37, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨36, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨39, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.accept ⟨350, of_decide_eq_true rfl⟩)
(.accept ⟨351, of_decide_eq_true rfl⟩))
(.split ⟨126, of_decide_eq_true rfl⟩
(.reject ⟨594, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.accept ⟨361, of_decide_eq_true rfl⟩)
(.accept ⟨362, of_decide_eq_true rfl⟩)))))))))))))))
(.reject ⟨313, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨189, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.accept ⟨443, of_decide_eq_true rfl⟩)
(.accept ⟨444, of_decide_eq_true rfl⟩))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨55, of_decide_eq_true rfl⟩
(.accept ⟨449, of_decide_eq_true rfl⟩)
(.accept ⟨450, of_decide_eq_true rfl⟩))))
(.reject ⟨590, of_decide_eq_true rfl⟩))
(.reject ⟨439, of_decide_eq_true rfl⟩))))
(.reject ⟨1284, of_decide_eq_true rfl⟩)))
(.reject ⟨1035, of_decide_eq_true rfl⟩))))))))
(.reject ⟨68, of_decide_eq_true rfl⟩))
(.reject ⟨1300, of_decide_eq_true rfl⟩))
(.reject ⟨1099, of_decide_eq_true rfl⟩))
(.reject ⟨467, of_decide_eq_true rfl⟩))
(.reject ⟨471, of_decide_eq_true rfl⟩))
(.reject ⟨438, of_decide_eq_true rfl⟩))
(.reject ⟨235, of_decide_eq_true rfl⟩))))))))
(.reject ⟨177, of_decide_eq_true rfl⟩))
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨134, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨176, of_decide_eq_true rfl⟩)
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.reject ⟨702, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨703, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨704, of_decide_eq_true rfl⟩)
(.split ⟨167, of_decide_eq_true rfl⟩
(.reject ⟨705, of_decide_eq_true rfl⟩)
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨706, of_decide_eq_true rfl⟩)
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨928, of_decide_eq_true rfl⟩)
(.split ⟨230, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨1038, of_decide_eq_true rfl⟩)
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨246, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨202, of_decide_eq_true rfl⟩
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨263, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨296, of_decide_eq_true rfl⟩
(.accept ⟨39, of_decide_eq_true rfl⟩)
(.accept ⟨144, of_decide_eq_true rfl⟩))
(.reject ⟨100, of_decide_eq_true rfl⟩))
(.reject ⟨97, of_decide_eq_true rfl⟩))
(.reject ⟨90, of_decide_eq_true rfl⟩))
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨60, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨93, of_decide_eq_true rfl⟩)
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨92, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨94, of_decide_eq_true rfl⟩)
(.split ⟨296, of_decide_eq_true rfl⟩
(.reject ⟨148, of_decide_eq_true rfl⟩)
(.accept ⟨305, of_decide_eq_true rfl⟩)))))))
(.reject ⟨68, of_decide_eq_true rfl⟩))
(.reject ⟨1300, of_decide_eq_true rfl⟩))
(.reject ⟨1162, of_decide_eq_true rfl⟩))
(.reject ⟨1267, of_decide_eq_true rfl⟩))
(.reject ⟨910, of_decide_eq_true rfl⟩))
(.reject ⟨462, of_decide_eq_true rfl⟩))
(.reject ⟨1264, of_decide_eq_true rfl⟩))
(.reject ⟨1099, of_decide_eq_true rfl⟩))
(.reject ⟨1040, of_decide_eq_true rfl⟩)))
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.reject ⟨1032, of_decide_eq_true rfl⟩))))))))
(.reject ⟨467, of_decide_eq_true rfl⟩))
(.reject ⟨471, of_decide_eq_true rfl⟩))
(.reject ⟨238, of_decide_eq_true rfl⟩)))
(.reject ⟨701, of_decide_eq_true rfl⟩))
(.reject ⟨431, of_decide_eq_true rfl⟩))
(.reject ⟨313, of_decide_eq_true rfl⟩))
(.reject ⟨697, of_decide_eq_true rfl⟩))
(.reject ⟨440, of_decide_eq_true rfl⟩))
(.reject ⟨255, of_decide_eq_true rfl⟩))))
(.reject ⟨133, of_decide_eq_true rfl⟩))))
(.reject ⟨598, of_decide_eq_true rfl⟩))
(.reject ⟨308, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked340 : Certificate.checkMask projection candidates clauses 13778504401732683701303570804071546446358267611862704986386713758753413903173888393771614211 80622191172887669577937328820756954637721139352442651880395807975455173491716944675304 cert340 = true := by
  decide +kernel
/-- The coverage subtree at node 341; `checked341` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert341 : Certificate 303 598 1651 := (.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨202, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.reject ⟨1023, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨189, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨151, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨1024, of_decide_eq_true rfl⟩)
(.split ⟨296, of_decide_eq_true rfl⟩
(.reject ⟨1028, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨1030, of_decide_eq_true rfl⟩)
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨92, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨230, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨263, of_decide_eq_true rfl⟩
(.split ⟨297, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨246, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨836, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨37, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨36, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨39, of_decide_eq_true rfl⟩)
(.split ⟨232, of_decide_eq_true rfl⟩
(.reject ⟨837, of_decide_eq_true rfl⟩)
(.split ⟨231, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨208, of_decide_eq_true rfl⟩)
(.accept ⟨214, of_decide_eq_true rfl⟩))
(.reject ⟨597, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.accept ⟨242, of_decide_eq_true rfl⟩)
(.accept ⟨245, of_decide_eq_true rfl⟩))
(.reject ⟨237, of_decide_eq_true rfl⟩)))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨211, of_decide_eq_true rfl⟩)
(.accept ⟨248, of_decide_eq_true rfl⟩))
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨596, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨597, of_decide_eq_true rfl⟩)
(.accept ⟨251, of_decide_eq_true rfl⟩))))
(.reject ⟨236, of_decide_eq_true rfl⟩))))
(.reject ⟨1038, of_decide_eq_true rfl⟩))))))))
(.reject ⟨434, of_decide_eq_true rfl⟩))
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.accept ⟨220, of_decide_eq_true rfl⟩)
(.accept ⟨221, of_decide_eq_true rfl⟩))
(.split ⟨86, of_decide_eq_true rfl⟩
(.accept ⟨229, of_decide_eq_true rfl⟩)
(.accept ⟨230, of_decide_eq_true rfl⟩)))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.accept ⟨235, of_decide_eq_true rfl⟩)
(.accept ⟨236, of_decide_eq_true rfl⟩))
(.reject ⟨238, of_decide_eq_true rfl⟩)))
(.reject ⟨597, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨254, of_decide_eq_true rfl⟩)
(.accept ⟨266, of_decide_eq_true rfl⟩))
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨596, of_decide_eq_true rfl⟩)
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨257, of_decide_eq_true rfl⟩)
(.accept ⟨269, of_decide_eq_true rfl⟩))))
(.reject ⟨429, of_decide_eq_true rfl⟩))
(.reject ⟨237, of_decide_eq_true rfl⟩)))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨224, of_decide_eq_true rfl⟩)
(.accept ⟨239, of_decide_eq_true rfl⟩))
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨260, of_decide_eq_true rfl⟩)
(.accept ⟨272, of_decide_eq_true rfl⟩)))
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨596, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨597, of_decide_eq_true rfl⟩)
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨263, of_decide_eq_true rfl⟩)
(.accept ⟨275, of_decide_eq_true rfl⟩)))))
(.reject ⟨428, of_decide_eq_true rfl⟩))
(.reject ⟨236, of_decide_eq_true rfl⟩))))
(.reject ⟨1040, of_decide_eq_true rfl⟩)))
(.reject ⟨68, of_decide_eq_true rfl⟩))
(.reject ⟨1300, of_decide_eq_true rfl⟩))
(.reject ⟨1099, of_decide_eq_true rfl⟩))
(.reject ⟨467, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨190, of_decide_eq_true rfl⟩)
(.split ⟨246, of_decide_eq_true rfl⟩
(.reject ⟨203, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨466, of_decide_eq_true rfl⟩)
(.split ⟨300, of_decide_eq_true rfl⟩
(.reject ⟨68, of_decide_eq_true rfl⟩)
(.split ⟨232, of_decide_eq_true rfl⟩
(.reject ⟨469, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨471, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.accept ⟨215, of_decide_eq_true rfl⟩)
(.reject ⟨597, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨434, of_decide_eq_true rfl⟩))
(.reject ⟨472, of_decide_eq_true rfl⟩))
(.reject ⟨238, of_decide_eq_true rfl⟩))
(.reject ⟨237, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.reject ⟨236, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨1285, of_decide_eq_true rfl⟩))
(.reject ⟨1162, of_decide_eq_true rfl⟩))
(.reject ⟨1267, of_decide_eq_true rfl⟩))
(.reject ⟨462, of_decide_eq_true rfl⟩))
(.reject ⟨1264, of_decide_eq_true rfl⟩))
(.reject ⟨1201, of_decide_eq_true rfl⟩))
(.reject ⟨164, of_decide_eq_true rfl⟩))
(.reject ⟨153, of_decide_eq_true rfl⟩))
(.reject ⟨100, of_decide_eq_true rfl⟩))
(.reject ⟨97, of_decide_eq_true rfl⟩))
(.reject ⟨90, of_decide_eq_true rfl⟩))
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨60, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨246, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨230, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨263, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨297, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨836, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨37, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨36, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨39, of_decide_eq_true rfl⟩)
(.split ⟨232, of_decide_eq_true rfl⟩
(.reject ⟨837, of_decide_eq_true rfl⟩)
(.split ⟨231, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨474, of_decide_eq_true rfl⟩)
(.accept ⟨508, of_decide_eq_true rfl⟩))
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨596, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨597, of_decide_eq_true rfl⟩)
(.accept ⟨511, of_decide_eq_true rfl⟩))))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨477, of_decide_eq_true rfl⟩)
(.accept ⟨514, of_decide_eq_true rfl⟩))
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨596, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨597, of_decide_eq_true rfl⟩)
(.accept ⟨517, of_decide_eq_true rfl⟩))))))
(.reject ⟨1038, of_decide_eq_true rfl⟩))))))))
(.reject ⟨434, of_decide_eq_true rfl⟩))
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.accept ⟨482, of_decide_eq_true rfl⟩)
(.accept ⟨483, of_decide_eq_true rfl⟩))
(.split ⟨86, of_decide_eq_true rfl⟩
(.accept ⟨491, of_decide_eq_true rfl⟩)
(.accept ⟨492, of_decide_eq_true rfl⟩)))
(.reject ⟨597, of_decide_eq_true rfl⟩))
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨520, of_decide_eq_true rfl⟩)
(.accept ⟨532, of_decide_eq_true rfl⟩))
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨596, of_decide_eq_true rfl⟩)
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨523, of_decide_eq_true rfl⟩)
(.accept ⟨536, of_decide_eq_true rfl⟩))))
(.reject ⟨429, of_decide_eq_true rfl⟩)))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨486, of_decide_eq_true rfl⟩)
(.accept ⟨496, of_decide_eq_true rfl⟩))
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨526, of_decide_eq_true rfl⟩)
(.accept ⟨540, of_decide_eq_true rfl⟩)))
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨596, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨597, of_decide_eq_true rfl⟩)
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨529, of_decide_eq_true rfl⟩)
(.accept ⟨544, of_decide_eq_true rfl⟩)))))
(.reject ⟨428, of_decide_eq_true rfl⟩))))
(.reject ⟨1040, of_decide_eq_true rfl⟩)))
(.reject ⟨1285, of_decide_eq_true rfl⟩))
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.reject ⟨926, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨928, of_decide_eq_true rfl⟩)
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨1038, of_decide_eq_true rfl⟩)
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.accept ⟨500, of_decide_eq_true rfl⟩)
(.accept ⟨504, of_decide_eq_true rfl⟩))
(.reject ⟨1040, of_decide_eq_true rfl⟩))))
(.reject ⟨597, of_decide_eq_true rfl⟩))
(.reject ⟨927, of_decide_eq_true rfl⟩)))
(.reject ⟨436, of_decide_eq_true rfl⟩)))
(.reject ⟨1162, of_decide_eq_true rfl⟩))
(.reject ⟨1267, of_decide_eq_true rfl⟩))
(.reject ⟨462, of_decide_eq_true rfl⟩))
(.reject ⟨1264, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.split ⟨231, of_decide_eq_true rfl⟩
(.reject ⟨1031, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1032, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨1034, of_decide_eq_true rfl⟩)
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨837, of_decide_eq_true rfl⟩)
(.split ⟨297, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.accept ⟨548, of_decide_eq_true rfl⟩)
(.accept ⟨552, of_decide_eq_true rfl⟩))
(.reject ⟨462, of_decide_eq_true rfl⟩))
(.reject ⟨1264, of_decide_eq_true rfl⟩))
(.reject ⟨927, of_decide_eq_true rfl⟩))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.reject ⟨150, of_decide_eq_true rfl⟩))
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨530, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.accept ⟨556, of_decide_eq_true rfl⟩)
(.accept ⟨560, of_decide_eq_true rfl⟩))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨131, of_decide_eq_true rfl⟩
(.accept ⟨564, of_decide_eq_true rfl⟩)
(.accept ⟨568, of_decide_eq_true rfl⟩))))))
(.reject ⟨1284, of_decide_eq_true rfl⟩)))
(.reject ⟨1035, of_decide_eq_true rfl⟩)))
(.reject ⟨429, of_decide_eq_true rfl⟩)))))
(.reject ⟨68, of_decide_eq_true rfl⟩))
(.reject ⟨1300, of_decide_eq_true rfl⟩))
(.reject ⟨1099, of_decide_eq_true rfl⟩))
(.reject ⟨467, of_decide_eq_true rfl⟩))
(.reject ⟨471, of_decide_eq_true rfl⟩))
(.reject ⟨235, of_decide_eq_true rfl⟩))))))))
(.reject ⟨177, of_decide_eq_true rfl⟩))
(.reject ⟨697, of_decide_eq_true rfl⟩))
(.reject ⟨590, of_decide_eq_true rfl⟩))))
(.reject ⟨911, of_decide_eq_true rfl⟩))
(.reject ⟨440, of_decide_eq_true rfl⟩))
(.reject ⟨257, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked341 : Certificate.checkMask projection candidates clauses 13778504401732683701304433522364895266831696956345489614568270147374935201493283709299589123 80622191172887668715219035471936481208376656567814470324007186454156854096401416700392 cert341 = true := by
  decide +kernel
/-- The coverage subtree at node 339; `checked339` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert339 : Certificate 303 598 1651 := .split ⟨229, of_decide_eq_true rfl⟩ cert340 cert341
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked339 : Certificate.checkMask projection candidates clauses 13778504401732683701303570804071546446358267611862704986386713758753413903173888393771614211 80622191172887668715219035471936481208376656567814470324007186454156854096401416700392 cert339 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13778504401732683701303570804071546446358267611862704986386713758753413903173888393771614211 80622191172887668715219035471936481208376656567814470324007186454156854096401416700392 13778504401732683701304433522364895266831696956345489614568270147374935201493283709299589123 80622191172887669577937328820756954637721139352442651880395807975455173491716944675304 ⟨229, of_decide_eq_true rfl⟩ cert340 cert341 (by decide +kernel) checked340 checked341
/-- The coverage subtree at node 337; `checked337` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert337 : Certificate 303 598 1651 := .split ⟨277, of_decide_eq_true rfl⟩ cert338 cert339
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked337 : Certificate.checkMask projection candidates clauses 13778504158899072173087436939138808093418404281561850104869273602276862685810852743120551939 80622191172887668715219035471936481208376656567814470324007186454156854096401416700392 cert337 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13778504158899072173087436939138808093418404281561850104869273602276862685810852743120551939 80622191172887668715219035471936481208376656567814470324007186454156854096401416700392 13778504401732683701303570804071546446358267611862704986386713758753413903173888393771614211 80865024784415884849083968210289421071706957422695987764163663005374217132052067762664 ⟨277, of_decide_eq_true rfl⟩ cert338 cert339 (by decide +kernel) checked338 checked339
/-- The coverage subtree at node 335; `checked335` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert335 : Certificate 303 598 1651 := .split ⟨272, of_decide_eq_true rfl⟩ cert336 cert337
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked335 : Certificate.checkMask projection candidates clauses 13778504151310521812830682755859660019889033552489948389821853597386970460268257879037706243 80622191172887668715219035471936481208376656567814470324007186454156854096401416700392 cert335 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13778504151310521812830682755859660019889033552489948389821853597386970460268257879037706243 80622191172887668715219035471936481208376656567814470324007186454156854096401416700392 13778504158899072173087436939138808093418404281561850104869273602276862685810852743120551939 80629779723247925469402314620010010579105728469529517744012076346382396691265499546088 ⟨272, of_decide_eq_true rfl⟩ cert336 cert337 (by decide +kernel) checked336 checked337
/-- The coverage subtree at node 333; `checked333` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert333 : Certificate 303 598 1651 := .split ⟨271, of_decide_eq_true rfl⟩ cert334 cert335
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked333 : Certificate.checkMask projection candidates clauses 13778504147516246632702305664220085983124348187953997532298143594942024347496960446996283395 80622191172887668715219035471936481208376656567814470324007186454156854096401416700392 cert333 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13778504147516246632702305664220085983124348187953997532298143594942024347496960446996283395 80622191172887668715219035471936481208376656567814470324007186454156854096401416700392 13778504151310521812830682755859660019889033552489948389821853597386970460268257879037706243 80625985448067797092310675045973245893741192518671994034009631400269625393833458123240 ⟨271, of_decide_eq_true rfl⟩ cert334 cert335 (by decide +kernel) checked334 checked335
/-- The coverage subtree at node 331; `checked331` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert331 : Certificate 303 598 1651 := .split ⟨225, of_decide_eq_true rfl⟩ cert332 cert333
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked331 : Certificate.checkMask projection candidates clauses 13778504147516246632702251744326751681844758853923823493036796320653179266351998239775784963 80622191172887668715219035471936481208376656567814470324007186454156854096401416700392 cert331 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13778504147516246632702251744326751681844758853923823493036796320653179266351998239775784963 80622191172887668715219035471936481208376656567814470324007186454156854096401416700392 13778504147516246632702305664220085983124348187953997532298143594942024347496960446996283395 80622191172887668769138928806237760797710686741853731671281475299237999058608637198824 ⟨225, of_decide_eq_true rfl⟩ cert332 cert333 (by decide +kernel) checked332 checked333
/-- The coverage subtree at node 329; `checked329` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert329 : Certificate 303 598 1651 := .split ⟨101, of_decide_eq_true rfl⟩ cert330 cert331
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked329 : Certificate.checkMask projection candidates clauses 13778504147516246632702251744326751681844758853923823493036793785351978809893195246369374211 80622191172887668715219035471936481208376656567814470324007186454156854096401416700392 cert329 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13778504147516246632702251744326751681844758853923823493036793785351978809893195246369374211 80622191172887668715219035471936481208376656567814470324007186454156854096401416700392 13778504147516246632702251744326751681844758853923823493036796320653179266351998239775784963 80622191172887668715219035471936481208376656567814470326542487654613312899394823111144 ⟨101, of_decide_eq_true rfl⟩ cert330 cert331 (by decide +kernel) checked330 checked331
/-- The coverage subtree at node 327; `checked327` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert327 : Certificate 303 598 1651 := .split ⟨98, of_decide_eq_true rfl⟩ cert328 cert329
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked327 : Certificate.checkMask projection candidates clauses 13778504147516246632702251744326751681844758853923823493036793468439328752835844872193572867 80622191172887668715219035471936481208376656567814470324007186454156854096401416700392 cert327 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13778504147516246632702251744326751681844758853923823493036793468439328752835844872193572867 80622191172887668715219035471936481208376656567814470324007186454156854096401416700392 13778504147516246632702251744326751681844758853923823493036793785351978809893195246369374211 80622191172887668715219035471936481208376656567814470324324099104213911446775592501736 ⟨98, of_decide_eq_true rfl⟩ cert328 cert329 (by decide +kernel) checked328 checked329
/-- The coverage subtree at node 325; `checked325` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert325 : Certificate 303 598 1651 := .split ⟨17, of_decide_eq_true rfl⟩ cert326 cert327
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked325 : Certificate.checkMask projection candidates clauses 13778504147516246632702251744326751681844758853923823493036793468439328752835844872193441795 80622191172887668715219035471936481208376656567814470324007186454156854096401416700392 cert325 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13778504147516246632702251744326751681844758853923823493036793468439328752835844872193441795 80622191172887668715219035471936481208376656567814470324007186454156854096401416700392 13778504147516246632702251744326751681844758853923823493036793468439328752835844872193572867 80622191172887668715219035471936481208376656567814470324007186454156854096401416831464 ⟨17, of_decide_eq_true rfl⟩ cert326 cert327 (by decide +kernel) checked326 checked327
/-- The coverage subtree at node 323; `checked323` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert323 : Certificate 303 598 1651 := .split ⟨1, of_decide_eq_true rfl⟩ cert324 cert325
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked323 : Certificate.checkMask projection candidates clauses 13778504147516246632702251744326751681844758853923823493036793468439328752835844872193441793 80622191172887668715219035471936481208376656567814470324007186454156854096401416700392 cert323 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13778504147516246632702251744326751681844758853923823493036793468439328752835844872193441793 80622191172887668715219035471936481208376656567814470324007186454156854096401416700392 13778504147516246632702251744326751681844758853923823493036793468439328752835844872193441795 80622191172887668715219035471936481208376656567814470324007186454156854096401416700394 ⟨1, of_decide_eq_true rfl⟩ cert324 cert325 (by decide +kernel) checked324 checked325
/-- The coverage subtree at node 342; `checked342` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert342 : Certificate 303 598 1651 := (.reject ⟨1217, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked342 : Certificate.checkMask projection candidates clauses 13778504147516246632702251744326751681844758853923823493036798539041729665753450859006263297 80622191172887668715219035471936481208376656567814470318936584053243936490414603878888 cert342 = true := by
  decide +kernel
/-- The coverage subtree at node 322; `checked322` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert322 : Certificate 303 598 1651 := .split ⟨102, of_decide_eq_true rfl⟩ cert323 cert342
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked322 : Certificate.checkMask projection candidates clauses 13778504147516246632702251744326751681844758853923823493036793468439328752835844872193441793 80622191172887668715219035471936481208376656567814470318936584053243936490414603878888 cert322 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13778504147516246632702251744326751681844758853923823493036793468439328752835844872193441793 80622191172887668715219035471936481208376656567814470318936584053243936490414603878888 13778504147516246632702251744326751681844758853923823493036798539041729665753450859006263297 80622191172887668715219035471936481208376656567814470324007186454156854096401416700392 ⟨102, of_decide_eq_true rfl⟩ cert323 cert342 (by decide +kernel) checked323 checked342
/-- The coverage subtree at node 343; `checked343` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert343 : Certificate 303 598 1651 := (.reject ⟨814, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked343 : Certificate.checkMask projection candidates clauses 13778504147516246632702251744326751681844758853923823493036793478342849067118887071386435585 80622191172887668715219035471936481208376656567814470318926680532929653448215410885096 cert343 = true := by
  decide +kernel
/-- The coverage subtree at node 321; `checked321` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert321 : Certificate 303 598 1651 := .split ⟨93, of_decide_eq_true rfl⟩ cert322 cert343
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked321 : Certificate.checkMask projection candidates clauses 13778504147516246632702251744326751681844758853923823493036793468439328752835844872193441793 80622191172887668715219035471936481208376656567814470318926680532929653448215410885096 cert321 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13778504147516246632702251744326751681844758853923823493036793468439328752835844872193441793 80622191172887668715219035471936481208376656567814470318926680532929653448215410885096 13778504147516246632702251744326751681844758853923823493036793478342849067118887071386435585 80622191172887668715219035471936481208376656567814470318936584053243936490414603878888 ⟨93, of_decide_eq_true rfl⟩ cert322 cert343 (by decide +kernel) checked322 checked343
/-- The coverage subtree at node 319; `checked319` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert319 : Certificate 303 598 1651 := .split ⟨275, of_decide_eq_true rfl⟩ cert320 cert321
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked319 : Certificate.checkMask projection candidates clauses 13778504086807843750648218278093567093609793021348609772657433429320190948495085959530676225 80622191172887668715219035471936481208376656567814470318926680532929653448215410885096 cert319 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13778504086807843750648218278093567093609793021348609772657433429320190948495085959530676225 80622191172887668715219035471936481208376656567814470318926680532929653448215410885096 13778504147516246632702251744326751681844758853923823493036793468439328752835844872193441793 80682899575769722748685268656524716174209231781534849678965799670733994207128073650664 ⟨275, of_decide_eq_true rfl⟩ cert320 cert321 (by decide +kernel) checked320 checked321
/-- The coverage subtree at node 317; `checked317` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert317 : Certificate 303 598 1651 := .split ⟨207, of_decide_eq_true rfl⟩ cert318 cert319
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked317 : Certificate.checkMask projection candidates clauses 13778504086807843750648218277887879023944642266079238624837764616197348965290888476612100097 80622191172887668715219035471936481208376656567814470318926680532929653448215410885096 cert317 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13778504086807843750648218277887879023944642266079238624837764616197348965290888476612100097 80622191172887668715219035471936481208376656567814470318926680532929653448215410885096 13778504086807843750648218278093567093609793021348609772657433429320190948495085959530676225 80622191172887668715219241160006146359131925938962289987739803374912857645698329461224 ⟨207, of_decide_eq_true rfl⟩ cert318 cert319 (by decide +kernel) checked318 checked319
/-- The coverage subtree at node 315; `checked315` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert315 : Certificate 303 598 1651 := .split ⟨118, of_decide_eq_true rfl⟩ cert316 cert317
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked315 : Certificate.checkMask projection candidates clauses 13778504086807843750648218277887879023944642266079238624505457617251119997064936711542013953 80622191172887668715219035471936481208376656567814470318926680532929653448215410885096 cert315 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13778504086807843750648218277887879023944642266079238624505457617251119997064936711542013953 80622191172887668715219035471936481208376656567814470318926680532929653448215410885096 13778504086807843750648218277887879023944642266079238624837764616197348965290888476612100097 80622191172887668715219035471936481208376656567814802625925626761897879399980480971240 ⟨118, of_decide_eq_true rfl⟩ cert316 cert317 (by decide +kernel) checked316 checked317
/-- The coverage subtree at node 313; `checked313` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert313 : Certificate 303 598 1651 := .split ⟨245, of_decide_eq_true rfl⟩ cert314 cert315
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked313 : Certificate.checkMask projection candidates clauses 13778504086807843694109112204979580477279122242305846118025972917231313337173538270178181121 80622191172887668715219035471936481208376656567814470318926680532929653448215410885096 cert313 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13778504086807843694109112204979580477279122242305846118025972917231313337173538270178181121 80622191172887668715219035471936481208376656567814470318926680532929653448215410885096 13778504086807843750648218277887879023944642266079238624505457617251119997064936711542013953 80622191172944207821291943770483146728400429960320949803626700339589544846656774717928 ⟨245, of_decide_eq_true rfl⟩ cert314 cert315 (by decide +kernel) checked314 checked315
/-- The coverage subtree at node 311; `checked311` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert311 : Certificate 303 598 1651 := .split ⟨274, of_decide_eq_true rfl⟩ cert312 cert313
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked311 : Certificate.checkMask projection candidates clauses 13778504056453642253082095471862988183161639326018239257836292897671744435003158813846798337 80622191172887668715219035471936481208376656567814470318926680532929653448215410885096 cert311 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13778504056453642253082095471862988183161639326018239257836292897671744435003158813846798337 80622191172887668715219035471936481208376656567814470318926680532929653448215410885096 13778504086807843694109112204979580477279122242305846118025972917231313337173538270178181121 80652545374328695731952152064230598691292944174674659998946240101831823827671742267880 ⟨274, of_decide_eq_true rfl⟩ cert312 cert313 (by decide +kernel) checked312 checked313
/-- The coverage subtree at node 309; `checked309` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert309 : Certificate 303 598 1651 := .split ⟨276, of_decide_eq_true rfl⟩ cert310 cert311
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked309 : Certificate.checkMask projection candidates clauses 13778503935036836488974028539396619006691707660867811817077572819433468826321640988521267201 80622191172887668715219035471936481208376656567814470318926680532929653448215410885096 cert309 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13778503935036836488974028539396619006691707660867811817077572819433468826321640988521267201 80622191172887668715219035471936481208376656567814470318926680532929653448215410885096 13778504056453642253082095471862988183161639326018239257836292897671744435003158813846798337 80743607978651776782151501841112951140041806995255229039004918808538334966040736416232 ⟨276, of_decide_eq_true rfl⟩ cert310 cert311 (by decide +kernel) checked310 checked311
/-- The coverage subtree at node 307; `checked307` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert307 : Certificate 303 598 1651 := .split ⟨244, of_decide_eq_true rfl⟩ cert308 cert309
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked307 : Certificate.checkMask projection candidates clauses 13778503935036836460704475502942469733358947648981115563837830469423565496375941767839350785 80622191172887668715219035471936481208376656567814470318926680532929653448215410885096 cert307 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13778503935036836460704475502942469733358947648981115563837830469423565496375941767839350785 80622191172887668715219035471936481208376656567814470318926680532929653448215410885096 13778503935036836488974028539396619006691707660867811817077572819433468826321640988521267201 80622191172915938268255489621209813968388543264067710061276690436259599147436092801512 ⟨244, of_decide_eq_true rfl⟩ cert308 cert309 (by decide +kernel) checked308 checked309
/-- The coverage subtree at node 305; `checked305` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert305 : Certificate 303 598 1651 := .split ⟨41, of_decide_eq_true rfl⟩ cert306 cert307
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked305 : Certificate.checkMask projection candidates clauses 13778503935036836460704475502942469733358947648981115563837830469423565496375939568816095233 80622191172887668715219035471936481208376656567814470318926680532929653448215410885096 cert305 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13778503935036836460704475502942469733358947648981115563837830469423565496375939568816095233 80622191172887668715219035471936481208376656567814470318926680532929653448215410885096 13778503935036836460704475502942469733358947648981115563837830469423565496375941767839350785 80622191172887668715219035471936481208376656567814470318926680532929653450414434140648 ⟨41, of_decide_eq_true rfl⟩ cert306 cert307 (by decide +kernel) checked306 checked307
/-- The coverage subtree at node 303; `checked303` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert303 : Certificate 303 598 1651 := .split ⟨261, of_decide_eq_true rfl⟩ cert304 cert305
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked303 : Certificate.checkMask projection candidates clauses 13778503935033131113848881384688915461838669635929810924328529971374302853687686348667617281 80622191172887668715219035471936481208376656567814470318926680532929653448215410885096 cert303 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13778503935033131113848881384688915461838669635929810924328529971374302853687686348667617281 80622191172887668715219035471936481208376656567814470318926680532929653448215410885096 13778503935036836460704475502942469733358947648981115563837830469423565496375939568816095233 80622194878234524309337289026208001486389707872453979619424729795572341701435559363048 ⟨261, of_decide_eq_true rfl⟩ cert304 cert305 (by decide +kernel) checked304 checked305
/-- The coverage subtree at node 301; `checked301` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert301 : Certificate 303 598 1651 := .split ⟨282, of_decide_eq_true rfl⟩ cert302 cert303
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked301 : Certificate.checkMask projection candidates clauses 13778496164357562210932597706841288167763043066302454715770444964124663898070545527833624577 80622191172887668715219035471936481208376656567814470318926680532929653448215410885096 cert301 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13778496164357562210932597706841288167763043066302454715770444964124663898070545527833624577 80622191172887668715219035471936481208376656567814470318926680532929653448215410885096 13778503935033131113848881384688915461838669635929810924328529971374302853687686348667617281 88392866741790584998896883099230556834946283924023028403933930171885270589036244877800 ⟨282, of_decide_eq_true rfl⟩ cert302 cert303 (by decide +kernel) checked302 checked303
/-- The coverage subtree at node 299; `checked299` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert299 : Certificate 303 598 1651 := .split ⟨291, of_decide_eq_true rfl⟩ cert300 cert301
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked299 : Certificate.checkMask projection candidates clauses 13774517578466283917795354648856113601042239417096075934030921252309518622094445260829360129 80622191172887668715219035471936481208376656567814470318926680532929653448215410885096 cert299 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13774517578466283917795354648856113601042239417096075934030921252309518622094445260829360129 80622191172887668715219035471936481208376656567814470318926680532929653448215410885096 13778496164357562210932597706841288167763043066302454715770444964124663898070545527833624577 4059208082451180805958277020646503202012025862946596209842638495678205629548482415149544 ⟨291, of_decide_eq_true rfl⟩ cert300 cert301 (by decide +kernel) checked300 checked301
/-- The coverage subtree at node 297; `checked297` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert297 : Certificate 303 598 1651 := .split ⟨97, of_decide_eq_true rfl⟩ cert298 cert299
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked297 : Certificate.checkMask projection candidates clauses 13774517578466283917795354648856113601042239417096075934030921093853193593565770073741459457 80622191172887668715219035471936481208376656567814470318926680532929653448215410885096 cert297 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13774517578466283917795354648856113601042239417096075934030921093853193593565770073741459457 80622191172887668715219035471936481208376656567814470318926680532929653448215410885096 13774517578466283917795354648856113601042239417096075934030921252309518622094445260829360129 80622191172887668715219035471936481208376656567814470319085136857958182123402498785768 ⟨97, of_decide_eq_true rfl⟩ cert298 cert299 (by decide +kernel) checked298 checked299
/-- The coverage subtree at node 295; `checked295` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert295 : Certificate 303 598 1651 := .split ⟨82, of_decide_eq_true rfl⟩ cert296 cert297
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked295 : Certificate.checkMask projection candidates clauses 13774517578466283917795354648856113601042239417096075934030921093848357890287311557042634753 80622191172887668715219035471936481208376656567814470318926680532929653448215410885096 cert295 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13774517578466283917795354648856113601042239417096075934030921093848357890287311557042634753 80622191172887668715219035471936481208376656567814470318926680532929653448215410885096 13774517578466283917795354648856113601042239417096075934030921093853193593565770073741459457 80622191172887668715219035471936481208376656567814470318926685368632931906732109709800 ⟨82, of_decide_eq_true rfl⟩ cert296 cert297 (by decide +kernel) checked296 checked297
/-- The coverage subtree at node 293; `checked293` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert293 : Certificate 303 598 1651 := .split ⟨59, of_decide_eq_true rfl⟩ cert294 cert295
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked293 : Certificate.checkMask projection candidates clauses 13774517578466283917795354648856113601042239417096075934030921093848357889710850804739211265 80622191172887668715219035471936481208376656567814470318926680532929653448215410885096 cert293 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13774517578466283917795354648856113601042239417096075934030921093848357889710850804739211265 80622191172887668715219035471936481208376656567814470318926680532929653448215410885096 13774517578466283917795354648856113601042239417096075934030921093848357890287311557042634753 80622191172887668715219035471936481208376656567814470318926680532930229908967714308584 ⟨59, of_decide_eq_true rfl⟩ cert294 cert295 (by decide +kernel) checked294 checked295
/-- The coverage subtree at node 344; `checked344` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert344 : Certificate 303 598 1651 := (.reject ⟨729, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked344 : Certificate.checkMask projection candidates clauses 13774517578466283917795354648856113601042239462768002100621637287713508912094695168987103233 80622191172887668715219035471936481208330984641647879602732815381907269603851162993128 cert344 = true := by
  decide +kernel
/-- The coverage subtree at node 292; `checked292` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert292 : Certificate 303 598 1651 := .split ⟨155, of_decide_eq_true rfl⟩ cert293 cert344
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked292 : Certificate.checkMask projection candidates clauses 13774517578466283917795354648856113601042239417096075934030921093848357889710850804739211265 80622191172887668715219035471936481208330984641647879602732815381907269603851162993128 cert292 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13774517578466283917795354648856113601042239417096075934030921093848357889710850804739211265 80622191172887668715219035471936481208330984641647879602732815381907269603851162993128 13774517578466283917795354648856113601042239462768002100621637287713508912094695168987103233 80622191172887668715219035471936481208376656567814470318926680532929653448215410885096 ⟨155, of_decide_eq_true rfl⟩ cert293 cert344 (by decide +kernel) checked293 checked344
/-- The coverage subtree at node 345; `checked345` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert345 : Certificate 303 598 1651 := (.reject ⟨761, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked345 : Certificate.checkMask projection candidates clauses 13774517578466283917795354648856113601045232572449329623207402240385760837335106154587226113 80622191172887668715219035471936478215175631387958703121586277978959645348501314978280 cert345 = true := by
  decide +kernel
/-- The coverage subtree at node 291; `checked291` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert291 : Certificate 303 598 1651 := .split ⟨171, of_decide_eq_true rfl⟩ cert292 cert345
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked291 : Certificate.checkMask projection candidates clauses 13774517578466283917795354648856113601042239417096075934030921093848357889710850804739211265 80622191172887668715219035471936478215175631387958703121586277978959645348501314978280 cert291 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13774517578466283917795354648856113601042239417096075934030921093848357889710850804739211265 80622191172887668715219035471936478215175631387958703121586277978959645348501314978280 13774517578466283917795354648856113601045232572449329623207402240385760837335106154587226113 80622191172887668715219035471936481208330984641647879602732815381907269603851162993128 ⟨171, of_decide_eq_true rfl⟩ cert292 cert345 (by decide +kernel) checked292 checked345
/-- The coverage subtree at node 346; `checked346` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert346 : Certificate 303 598 1651 := (.reject ⟨735, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked346 : Certificate.checkMask projection candidates clauses 13774517578466283917795354648856113601042239599783780600393785869308961979246228261730779137 80622191172887668715219035471936478214992943683292340256810817374870109971044323410408 cert346 = true := by
  decide +kernel
/-- The coverage subtree at node 290; `checked290` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert290 : Certificate 303 598 1651 := .split ⟨157, of_decide_eq_true rfl⟩ cert291 cert346
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked290 : Certificate.checkMask projection candidates clauses 13774517578466283917795354648856113601042239417096075934030921093848357889710850804739211265 80622191172887668715219035471936478214992943683292340256810817374870109971044323410408 cert290 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13774517578466283917795354648856113601042239417096075934030921093848357889710850804739211265 80622191172887668715219035471936478214992943683292340256810817374870109971044323410408 13774517578466283917795354648856113601042239599783780600393785869308961979246228261730779137 80622191172887668715219035471936478215175631387958703121586277978959645348501314978280 ⟨157, of_decide_eq_true rfl⟩ cert291 cert346 (by decide +kernel) checked291 checked346
/-- The coverage subtree at node 347; `checked347` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert347 : Certificate 303 598 1651 := (.reject ⟨710, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked347 : Certificate.checkMask projection candidates clauses 13774517578466283917795354648856113601042239422805066704854760618081501767508831350270197761 80622191172887668715219035471936478214987234692521516417286584230992311990498792423912 cert347 = true := by
  decide +kernel
/-- The coverage subtree at node 289; `checked289` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert289 : Certificate 303 598 1651 := .split ⟨152, of_decide_eq_true rfl⟩ cert290 cert347
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked289 : Certificate.checkMask projection candidates clauses 13774517578466283917795354648856113601042239417096075934030921093848357889710850804739211265 80622191172887668715219035471936478214987234692521516417286584230992311990498792423912 cert289 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13774517578466283917795354648856113601042239417096075934030921093848357889710850804739211265 80622191172887668715219035471936478214987234692521516417286584230992311990498792423912 13774517578466283917795354648856113601042239422805066704854760618081501767508831350270197761 80622191172887668715219035471936478214992943683292340256810817374870109971044323410408 ⟨152, of_decide_eq_true rfl⟩ cert290 cert347 (by decide +kernel) checked290 checked347
/-- The coverage subtree at node 348; `checked348` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert348 : Certificate 303 598 1651 := (.reject ⟨684, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked348 : Certificate.checkMask projection candidates clauses 13774517578466283917795354648856113601042239417274481895619166078980643635892037696787054593 80622191172887668715219035471936478214987056286559928172301451945246130803606744580584 cert348 = true := by
  decide +kernel
/-- The coverage subtree at node 288; `checked288` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert288 : Certificate 303 598 1651 := .split ⟨147, of_decide_eq_true rfl⟩ cert289 cert348
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked288 : Certificate.checkMask projection candidates clauses 13774517578466283917795354648856113601042239417096075934030921093848357889710850804739211265 80622191172887668715219035471936478214987056286559928172301451945246130803606744580584 cert288 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13774517578466283917795354648856113601042239417096075934030921093848357889710850804739211265 80622191172887668715219035471936478214987056286559928172301451945246130803606744580584 13774517578466283917795354648856113601042239417274481895619166078980643635892037696787054593 80622191172887668715219035471936478214987234692521516417286584230992311990498792423912 ⟨147, of_decide_eq_true rfl⟩ cert289 cert348 (by decide +kernel) checked289 checked348
/-- The coverage subtree at node 349; `checked349` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert349 : Certificate 303 598 1651 := (.reject ⟨755, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked349 : Certificate.checkMask projection candidates clauses 13774517578466283917795354648856113601042613561515232645177981237165533258163882723470213121 80622191172887668715219035471936477840842637129848781112158134769877677771688013578728 cert349 = true := by
  decide +kernel
/-- The coverage subtree at node 287; `checked287` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert287 : Certificate 303 598 1651 := .split ⟨168, of_decide_eq_true rfl⟩ cert288 cert349
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked287 : Certificate.checkMask projection candidates clauses 13774517578466283917795354648856113601042239417096075934030921093848357889710850804739211265 80622191172887668715219035471936477840842637129848781112158134769877677771688013578728 cert287 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13774517578466283917795354648856113601042239417096075934030921093848357889710850804739211265 80622191172887668715219035471936477840842637129848781112158134769877677771688013578728 13774517578466283917795354648856113601042613561515232645177981237165533258163882723470213121 80622191172887668715219035471936478214987056286559928172301451945246130803606744580584 ⟨168, of_decide_eq_true rfl⟩ cert288 cert349 (by decide +kernel) checked288 checked349
/-- The coverage subtree at node 350; `checked350` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert350 : Certificate 303 598 1651 := (.reject ⟨724, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked350 : Certificate.checkMask projection candidates clauses 13774517578466283917795354648856113601042239439932039017326279190780933400902772986863157249 80622191172887668715219035471936477840819801166765485754061202194366485849505889632744 cert350 = true := by
  decide +kernel
/-- The coverage subtree at node 286; `checked286` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert286 : Certificate 303 598 1651 := .split ⟨154, of_decide_eq_true rfl⟩ cert287 cert350
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked286 : Certificate.checkMask projection candidates clauses 13774517578466283917795354648856113601042239417096075934030921093848357889710850804739211265 80622191172887668715219035471936477840819801166765485754061202194366485849505889632744 cert286 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13774517578466283917795354648856113601042239417096075934030921093848357889710850804739211265 80622191172887668715219035471936477840819801166765485754061202194366485849505889632744 13774517578466283917795354648856113601042239439932039017326279190780933400902772986863157249 80622191172887668715219035471936477840842637129848781112158134769877677771688013578728 ⟨154, of_decide_eq_true rfl⟩ cert287 cert350 (by decide +kernel) checked287 checked350
/-- The coverage subtree at node 258; `checked258` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert258 : Certificate 303 598 1651 := .split ⟨299, of_decide_eq_true rfl⟩ cert259 cert286
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked258 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172887668715219035471936477840819801166765485754061202194366485849505889632744 cert258 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172887668715219035471936477840819801166765485754061202194366485849505889632744 13774517578466283917795354648856113601042239417096075934030921093848357889710850804739211265 1018598610358415930802938063240161017003575016634134890803824285879385016367517858981331432 ⟨299, of_decide_eq_true rfl⟩ cert259 cert286 (by decide +kernel) checked259 checked286
/-- The coverage subtree at node 351; `checked351` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert351 : Certificate 303 598 1651 := (.reject ⟨859, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked351 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651437074719975993624635480291697284503999444540071379716538369 80622191172887668715219035459382274370046439639093906907645869362161774960577820606952 cert351 = true := by
  decide +kernel
/-- The coverage subtree at node 257; `checked257` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert257 : Certificate 303 598 1651 := .split ⟨193, of_decide_eq_true rfl⟩ cert258 cert351
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked257 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172887668715219035459382274370046439639093906907645869362161774960577820606952 cert257 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172887668715219035459382274370046439639093906907645869362161774960577820606952 12755999590299040874661131804651437074719975993624635480291697284503999444540071379716538369 80622191172887668715219035471936477840819801166765485754061202194366485849505889632744 ⟨193, of_decide_eq_true rfl⟩ cert258 cert351 (by decide +kernel) checked258 checked351
/-- The coverage subtree at node 352; `checked352` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert352 : Certificate 303 598 1651 := (.reject ⟨474, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked352 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850948399329754093520045191462913 80622191172887668715219035459382274370046439639093906907566641199647510622984276656616 cert352 = true := by
  decide +kernel
/-- The coverage subtree at node 256; `checked256` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert256 : Certificate 303 598 1651 := .split ⟨96, of_decide_eq_true rfl⟩ cert257 cert352
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked256 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172887668715219035459382274370046439639093906907566641199647510622984276656616 cert256 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172887668715219035459382274370046439639093906907566641199647510622984276656616 12755999590299040874661131804651424520516505220263107808712850948399329754093520045191462913 80622191172887668715219035459382274370046439639093906907645869362161774960577820606952 ⟨96, of_decide_eq_true rfl⟩ cert257 cert352 (by decide +kernel) checked257 checked352
/-- The coverage subtree at node 353; `checked353` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert353 : Certificate 303 598 1651 := (.reject ⟨425, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked353 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869190510052943016518442811393 80622191172887668715219035459382274370046439639093906907566621856834396788917481357800 cert353 = true := by
  decide +kernel
/-- The coverage subtree at node 255; `checked255` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert255 : Certificate 303 598 1651 := .split ⟨84, of_decide_eq_true rfl⟩ cert256 cert353
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked255 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172887668715219035459382274370046439639093906907566621856834396788917481357800 cert255 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172887668715219035459382274370046439639093906907566621856834396788917481357800 12755999590299040874661131804651424520516505220263107808712850869190510052943016518442811393 80622191172887668715219035459382274370046439639093906907566641199647510622984276656616 ⟨84, of_decide_eq_true rfl⟩ cert256 cert353 (by decide +kernel) checked256 checked353
/-- The coverage subtree at node 354; `checked354` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert354 : Certificate 303 598 1651 := (.reject ⟨31, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked354 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512833 80622191172887668715219035459382274370046439639093906907566621856834396788917481357544 cert354 = true := by
  decide +kernel
/-- The coverage subtree at node 254; `checked254` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert254 : Certificate 303 598 1651 := .split ⟨8, of_decide_eq_true rfl⟩ cert255 cert354
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked254 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172887668715219035459382274370046439639093906907566621856834396788917481357544 cert254 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172887668715219035459382274370046439639093906907566621856834396788917481357544 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512833 80622191172887668715219035459382274370046439639093906907566621856834396788917481357800 ⟨8, of_decide_eq_true rfl⟩ cert255 cert354 (by decide +kernel) checked255 checked354
/-- The coverage subtree at node 355; `checked355` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert355 : Certificate 303 598 1651 := (.split ⟨231, of_decide_eq_true rfl⟩
(.reject ⟨143, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨152, of_decide_eq_true rfl⟩
(.split ⟨168, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨171, of_decide_eq_true rfl⟩
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨299, of_decide_eq_true rfl⟩
(.reject ⟨882, of_decide_eq_true rfl⟩)
(.split ⟨154, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.reject ⟨983, of_decide_eq_true rfl⟩)
(.split ⟨191, of_decide_eq_true rfl⟩
(.split ⟨274, of_decide_eq_true rfl⟩
(.reject ⟨992, of_decide_eq_true rfl⟩)
(.split ⟨245, of_decide_eq_true rfl⟩
(.reject ⟨202, of_decide_eq_true rfl⟩)
(.split ⟨217, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨1038, of_decide_eq_true rfl⟩)
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨256, of_decide_eq_true rfl⟩
(.split ⟨244, of_decide_eq_true rfl⟩
(.reject ⟨1095, of_decide_eq_true rfl⟩)
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨1091, of_decide_eq_true rfl⟩)
(.split ⟨246, of_decide_eq_true rfl⟩
(.split ⟨251, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨1184, of_decide_eq_true rfl⟩)
(.split ⟨276, of_decide_eq_true rfl⟩
(.reject ⟨1211, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.reject ⟨1212, of_decide_eq_true rfl⟩)
(.split ⟨82, of_decide_eq_true rfl⟩
(.reject ⟨1046, of_decide_eq_true rfl⟩)
(.split ⟨97, of_decide_eq_true rfl⟩
(.reject ⟨380, of_decide_eq_true rfl⟩)
(.split ⟨291, of_decide_eq_true rfl⟩
(.reject ⟨820, of_decide_eq_true rfl⟩)
(.split ⟨207, of_decide_eq_true rfl⟩
(.reject ⟨1214, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨920, of_decide_eq_true rfl⟩)
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1218, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1219, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨1220, of_decide_eq_true rfl⟩)
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨476, of_decide_eq_true rfl⟩)
(.split ⟨225, of_decide_eq_true rfl⟩
(.reject ⟨1221, of_decide_eq_true rfl⟩)
(.split ⟨271, of_decide_eq_true rfl⟩
(.reject ⟨1223, of_decide_eq_true rfl⟩)
(.split ⟨272, of_decide_eq_true rfl⟩
(.reject ⟨1224, of_decide_eq_true rfl⟩)
(.split ⟨277, of_decide_eq_true rfl⟩
(.reject ⟨1225, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.reject ⟨1293, of_decide_eq_true rfl⟩)
(.split ⟨282, of_decide_eq_true rfl⟩
(.reject ⟨1295, of_decide_eq_true rfl⟩)
(.split ⟨261, of_decide_eq_true rfl⟩
(.reject ⟨1255, of_decide_eq_true rfl⟩)
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨229, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨58, of_decide_eq_true rfl⟩
(.reject ⟨839, of_decide_eq_true rfl⟩)
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨296, of_decide_eq_true rfl⟩
(.split ⟨151, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨193, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨202, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨230, of_decide_eq_true rfl⟩
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨263, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨297, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨25, of_decide_eq_true rfl⟩)
(.accept ⟨57, of_decide_eq_true rfl⟩))
(.reject ⟨1285, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨33, of_decide_eq_true rfl⟩)
(.reject ⟨927, of_decide_eq_true rfl⟩)))
(.reject ⟨1162, of_decide_eq_true rfl⟩))
(.reject ⟨1267, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1032, of_decide_eq_true rfl⟩)
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨65, of_decide_eq_true rfl⟩)
(.reject ⟨927, of_decide_eq_true rfl⟩))))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨425, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.reject ⟨26, of_decide_eq_true rfl⟩))
(.split ⟨230, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨263, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨297, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨29, of_decide_eq_true rfl⟩)
(.accept ⟨61, of_decide_eq_true rfl⟩))
(.reject ⟨1285, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨40, of_decide_eq_true rfl⟩)
(.reject ⟨927, of_decide_eq_true rfl⟩)))
(.reject ⟨1162, of_decide_eq_true rfl⟩))
(.reject ⟨1267, of_decide_eq_true rfl⟩)))
(.reject ⟨150, of_decide_eq_true rfl⟩)))
(.reject ⟨910, of_decide_eq_true rfl⟩))
(.reject ⟨462, of_decide_eq_true rfl⟩))
(.reject ⟨1264, of_decide_eq_true rfl⟩))
(.reject ⟨440, of_decide_eq_true rfl⟩))
(.reject ⟨252, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨530, of_decide_eq_true rfl⟩)
(.split ⟨230, of_decide_eq_true rfl⟩
(.reject ⟨531, of_decide_eq_true rfl⟩)
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨928, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1032, of_decide_eq_true rfl⟩)
(.split ⟨297, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.accept ⟨75, of_decide_eq_true rfl⟩)
(.reject ⟨440, of_decide_eq_true rfl⟩))
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨202, of_decide_eq_true rfl⟩
(.reject ⟨253, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.reject ⟨256, of_decide_eq_true rfl⟩)
(.accept ⟨76, of_decide_eq_true rfl⟩)))))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨593, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨425, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.reject ⟨26, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.accept ⟨86, of_decide_eq_true rfl⟩)
(.reject ⟨155, of_decide_eq_true rfl⟩))
(.reject ⟨440, of_decide_eq_true rfl⟩))
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨202, of_decide_eq_true rfl⟩
(.reject ⟨253, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.reject ⟨256, of_decide_eq_true rfl⟩)
(.split ⟨287, of_decide_eq_true rfl⟩
(.reject ⟨462, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨1263, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨37, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨36, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨39, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.accept ⟨87, of_decide_eq_true rfl⟩)
(.accept ⟨97, of_decide_eq_true rfl⟩))))))))))))))
(.reject ⟨1284, of_decide_eq_true rfl⟩)))))))
(.reject ⟨858, of_decide_eq_true rfl⟩))
(.reject ⟨177, of_decide_eq_true rfl⟩))
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨134, of_decide_eq_true rfl⟩)
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨703, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨704, of_decide_eq_true rfl⟩)
(.split ⟨167, of_decide_eq_true rfl⟩
(.reject ⟨705, of_decide_eq_true rfl⟩)
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨706, of_decide_eq_true rfl⟩)
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨928, of_decide_eq_true rfl⟩)
(.split ⟨230, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.accept ⟨41, of_decide_eq_true rfl⟩)
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.reject ⟨1032, of_decide_eq_true rfl⟩))))))))
(.reject ⟨701, of_decide_eq_true rfl⟩))
(.reject ⟨440, of_decide_eq_true rfl⟩))
(.reject ⟨255, of_decide_eq_true rfl⟩)))
(.reject ⟨133, of_decide_eq_true rfl⟩)))
(.reject ⟨995, of_decide_eq_true rfl⟩))
(.reject ⟨100, of_decide_eq_true rfl⟩))
(.reject ⟨97, of_decide_eq_true rfl⟩))
(.reject ⟨90, of_decide_eq_true rfl⟩))
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨60, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨93, of_decide_eq_true rfl⟩)
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨92, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨94, of_decide_eq_true rfl⟩)
(.split ⟨296, of_decide_eq_true rfl⟩
(.reject ⟨148, of_decide_eq_true rfl⟩)
(.split ⟨151, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨193, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨202, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨230, of_decide_eq_true rfl⟩
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨263, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨297, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨291, of_decide_eq_true rfl⟩)
(.accept ⟨323, of_decide_eq_true rfl⟩))
(.reject ⟨1285, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨299, of_decide_eq_true rfl⟩)
(.reject ⟨927, of_decide_eq_true rfl⟩)))
(.reject ⟨1162, of_decide_eq_true rfl⟩))
(.reject ⟨1267, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1032, of_decide_eq_true rfl⟩)
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨331, of_decide_eq_true rfl⟩)
(.reject ⟨927, of_decide_eq_true rfl⟩))))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨425, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.reject ⟨26, of_decide_eq_true rfl⟩))
(.split ⟨230, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨263, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨297, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨295, of_decide_eq_true rfl⟩)
(.accept ⟨327, of_decide_eq_true rfl⟩))
(.reject ⟨1285, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨306, of_decide_eq_true rfl⟩)
(.reject ⟨927, of_decide_eq_true rfl⟩)))
(.reject ⟨1162, of_decide_eq_true rfl⟩))
(.reject ⟨1267, of_decide_eq_true rfl⟩)))
(.reject ⟨150, of_decide_eq_true rfl⟩)))
(.reject ⟨910, of_decide_eq_true rfl⟩))
(.reject ⟨462, of_decide_eq_true rfl⟩))
(.reject ⟨1264, of_decide_eq_true rfl⟩))
(.reject ⟨440, of_decide_eq_true rfl⟩))
(.reject ⟨252, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨530, of_decide_eq_true rfl⟩)
(.split ⟨230, of_decide_eq_true rfl⟩
(.reject ⟨531, of_decide_eq_true rfl⟩)
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨928, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1032, of_decide_eq_true rfl⟩)
(.split ⟨297, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.accept ⟨341, of_decide_eq_true rfl⟩)
(.reject ⟨440, of_decide_eq_true rfl⟩))
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨202, of_decide_eq_true rfl⟩
(.reject ⟨253, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.reject ⟨256, of_decide_eq_true rfl⟩)
(.accept ⟨342, of_decide_eq_true rfl⟩)))))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨593, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨425, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.reject ⟨26, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.accept ⟨352, of_decide_eq_true rfl⟩)
(.reject ⟨155, of_decide_eq_true rfl⟩))
(.reject ⟨440, of_decide_eq_true rfl⟩))
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨202, of_decide_eq_true rfl⟩
(.reject ⟨253, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.reject ⟨256, of_decide_eq_true rfl⟩)
(.split ⟨287, of_decide_eq_true rfl⟩
(.reject ⟨462, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨1263, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨37, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨36, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨39, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.accept ⟨353, of_decide_eq_true rfl⟩)
(.accept ⟨363, of_decide_eq_true rfl⟩))))))))))))))
(.reject ⟨1284, of_decide_eq_true rfl⟩)))))))
(.reject ⟨858, of_decide_eq_true rfl⟩))
(.reject ⟨177, of_decide_eq_true rfl⟩))
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨134, of_decide_eq_true rfl⟩)
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨703, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨704, of_decide_eq_true rfl⟩)
(.split ⟨167, of_decide_eq_true rfl⟩
(.reject ⟨705, of_decide_eq_true rfl⟩)
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨706, of_decide_eq_true rfl⟩)
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨928, of_decide_eq_true rfl⟩)
(.split ⟨230, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.accept ⟨307, of_decide_eq_true rfl⟩)
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.reject ⟨1032, of_decide_eq_true rfl⟩))))))))
(.reject ⟨701, of_decide_eq_true rfl⟩))
(.reject ⟨440, of_decide_eq_true rfl⟩))
(.reject ⟨255, of_decide_eq_true rfl⟩)))
(.reject ⟨133, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨313, of_decide_eq_true rfl⟩))
(.reject ⟨974, of_decide_eq_true rfl⟩)))
(.reject ⟨598, of_decide_eq_true rfl⟩))
(.reject ⟨308, of_decide_eq_true rfl⟩))
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨202, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨990, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨307, of_decide_eq_true rfl⟩)
(.split ⟨57, of_decide_eq_true rfl⟩
(.reject ⟨1023, of_decide_eq_true rfl⟩)
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨296, of_decide_eq_true rfl⟩
(.reject ⟨149, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨189, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨151, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨193, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨995, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨60, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨93, of_decide_eq_true rfl⟩)
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨92, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨94, of_decide_eq_true rfl⟩)
(.split ⟨230, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨263, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨493, of_decide_eq_true rfl⟩)
(.accept ⟨501, of_decide_eq_true rfl⟩))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨497, of_decide_eq_true rfl⟩)
(.accept ⟨505, of_decide_eq_true rfl⟩))))
(.reject ⟨597, of_decide_eq_true rfl⟩))
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨297, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.accept ⟨533, of_decide_eq_true rfl⟩)
(.accept ⟨537, of_decide_eq_true rfl⟩))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨131, of_decide_eq_true rfl⟩
(.accept ⟨541, of_decide_eq_true rfl⟩)
(.accept ⟨545, of_decide_eq_true rfl⟩))))
(.reject ⟨1284, of_decide_eq_true rfl⟩))
(.reject ⟨927, of_decide_eq_true rfl⟩)))
(.reject ⟨1162, of_decide_eq_true rfl⟩))
(.reject ⟨1267, of_decide_eq_true rfl⟩))
(.reject ⟨462, of_decide_eq_true rfl⟩))
(.reject ⟨1264, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1032, of_decide_eq_true rfl⟩)
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨1034, of_decide_eq_true rfl⟩)
(.split ⟨297, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.accept ⟨549, of_decide_eq_true rfl⟩)
(.accept ⟨553, of_decide_eq_true rfl⟩))
(.reject ⟨462, of_decide_eq_true rfl⟩))
(.reject ⟨1264, of_decide_eq_true rfl⟩))
(.reject ⟨927, of_decide_eq_true rfl⟩))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.reject ⟨150, of_decide_eq_true rfl⟩))
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨530, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.accept ⟨557, of_decide_eq_true rfl⟩)
(.accept ⟨561, of_decide_eq_true rfl⟩))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨131, of_decide_eq_true rfl⟩
(.accept ⟨565, of_decide_eq_true rfl⟩)
(.accept ⟨569, of_decide_eq_true rfl⟩))))))
(.reject ⟨1284, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨858, of_decide_eq_true rfl⟩))
(.reject ⟨177, of_decide_eq_true rfl⟩))
(.reject ⟨697, of_decide_eq_true rfl⟩))
(.reject ⟨425, of_decide_eq_true rfl⟩))))
(.reject ⟨25, of_decide_eq_true rfl⟩)))))
(.reject ⟨911, of_decide_eq_true rfl⟩))
(.reject ⟨155, of_decide_eq_true rfl⟩))
(.reject ⟨440, of_decide_eq_true rfl⟩))
(.reject ⟨257, of_decide_eq_true rfl⟩)))
(.reject ⟨68, of_decide_eq_true rfl⟩))
(.reject ⟨1300, of_decide_eq_true rfl⟩)))))))))))))
(.reject ⟨1217, of_decide_eq_true rfl⟩))
(.reject ⟨814, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨1108, of_decide_eq_true rfl⟩))
(.reject ⟨1099, of_decide_eq_true rfl⟩))))
(.reject ⟨1080, of_decide_eq_true rfl⟩))
(.reject ⟨1040, of_decide_eq_true rfl⟩)))
(.reject ⟨993, of_decide_eq_true rfl⟩))))
(.reject ⟨985, of_decide_eq_true rfl⟩)))
(.reject ⟨724, of_decide_eq_true rfl⟩)))
(.reject ⟨729, of_decide_eq_true rfl⟩))
(.reject ⟨761, of_decide_eq_true rfl⟩))
(.reject ⟨735, of_decide_eq_true rfl⟩))
(.reject ⟨684, of_decide_eq_true rfl⟩))
(.reject ⟨570, of_decide_eq_true rfl⟩))
(.reject ⟨712, of_decide_eq_true rfl⟩))
(.reject ⟨10, of_decide_eq_true rfl⟩))
(.reject ⟨85, of_decide_eq_true rfl⟩))
(.reject ⟨610, of_decide_eq_true rfl⟩))
(.reject ⟨467, of_decide_eq_true rfl⟩))
(.reject ⟨471, of_decide_eq_true rfl⟩))
(.reject ⟨437, of_decide_eq_true rfl⟩))
(.reject ⟨238, of_decide_eq_true rfl⟩)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked355 : Certificate.checkMask projection candidates clauses 12755999590299040874661132647149757868973998803607329278076309420331930444222072486135332865 80622191172887668714376537126033816876463095417624543449015461093630003898882993537256 cert355 = true := by
  decide +kernel
/-- The coverage subtree at node 253; `checked253` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert253 : Certificate 303 598 1651 := .split ⟨219, of_decide_eq_true rfl⟩ cert254 cert355
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked253 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172887668714376537126033816876463095417624543449015461093630003898882993537256 cert253 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172887668714376537126033816876463095417624543449015461093630003898882993537256 12755999590299040874661132647149757868973998803607329278076309420331930444222072486135332865 80622191172887668715219035459382274370046439639093906907566621856834396788917481357544 ⟨219, of_decide_eq_true rfl⟩ cert254 cert355 (by decide +kernel) checked254 checked355
/-- The coverage subtree at node 356; `checked356` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert356 : Certificate 303 598 1651 := (.reject ⟨1068, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked356 : Certificate.checkMask projection candidates clauses 12755999590299040878194825934208193179683100221748944840367818662922405156072394854232752129 80622191172884135020246980357374650281461609580592888481221709855713760686480408297704 cert356 = true := by
  decide +kernel
/-- The coverage subtree at node 252; `checked252` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert252 : Certificate 303 598 1651 := .split ⟨241, of_decide_eq_true rfl⟩ cert253 cert356
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked252 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172884135020246980357374650281461609580592888481221709855713760686480408297704 cert252 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172884135020246980357374650281461609580592888481221709855713760686480408297704 12755999590299040878194825934208193179683100221748944840367818662922405156072394854232752129 80622191172887668714376537126033816876463095417624543449015461093630003898882993537256 ⟨241, of_decide_eq_true rfl⟩ cert253 cert356 (by decide +kernel) checked253 checked356
/-- The coverage subtree at node 357; `checked357` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert357 : Certificate 303 598 1651 := (.reject ⟨13, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked357 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512609 80622191172884135020246980357374650281461609580592888481221709855713760686480408297672 cert357 = true := by
  decide +kernel
/-- The coverage subtree at node 251; `checked251` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert251 : Certificate 303 598 1651 := .split ⟨5, of_decide_eq_true rfl⟩ cert252 cert357
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked251 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172884135020246980357374650281461609580592888481221709855713760686480408297672 cert251 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172884135020246980357374650281461609580592888481221709855713760686480408297672 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512609 80622191172884135020246980357374650281461609580592888481221709855713760686480408297704 ⟨5, of_decide_eq_true rfl⟩ cert252 cert357 (by decide +kernel) checked252 checked357
/-- The coverage subtree at node 358; `checked358` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert358 : Certificate 303 598 1651 := (.reject ⟨1063, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked358 : Certificate.checkMask projection candidates clauses 12755999590299040875102843570846020602912329595448837437669721843390071979359584001970667521 80622191172883693308480785761292254457086423850963931610247490950974230284930085142728 cert358 = true := by
  decide +kernel
/-- The coverage subtree at node 250; `checked250` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert250 : Certificate 303 598 1651 := .split ⟨238, of_decide_eq_true rfl⟩ cert251 cert358
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked250 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172883693308480785761292254457086423850963931610247490950974230284930085142728 cert250 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172883693308480785761292254457086423850963931610247490950974230284930085142728 12755999590299040875102843570846020602912329595448837437669721843390071979359584001970667521 80622191172884135020246980357374650281461609580592888481221709855713760686480408297672 ⟨238, of_decide_eq_true rfl⟩ cert251 cert358 (by decide +kernel) checked251 checked358
/-- The coverage subtree at node 359; `checked359` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert359 : Certificate 303 598 1651 := (.reject ⟨1014, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked359 : Certificate.checkMask projection candidates clauses 12755999590299040874661239644438093123075683888323455887235545417748857402119106866088509441 80622191172883693200640999092689695278418363502885408915698913260811940360515644145864 cert359 = true := by
  decide +kernel
/-- The coverage subtree at node 249; `checked249` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert249 : Certificate 303 598 1651 := .split ⟨226, of_decide_eq_true rfl⟩ cert250 cert359
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked249 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172883693200640999092689695278418363502885408915698913260811940360515644145864 cert249 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172883693200640999092689695278418363502885408915698913260811940360515644145864 12755999590299040874661239644438093123075683888323455887235545417748857402119106866088509441 80622191172883693308480785761292254457086423850963931610247490950974230284930085142728 ⟨226, of_decide_eq_true rfl⟩ cert250 cert359 (by decide +kernel) checked250 checked359
/-- The coverage subtree at node 360; `checked360` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert360 : Certificate 303 598 1651 := (.reject ⟨333, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked360 : Certificate.checkMask projection candidates clauses 12755999590299040875544555337040616685308153970634567066626592817608976718889985552293822465 80622191172882809777108609900524903629667992043627495173750475451332879557414997835976 cert360 = true := by
  decide +kernel
/-- The coverage subtree at node 248; `checked248` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert248 : Certificate 303 598 1651 := .split ⟨239, of_decide_eq_true rfl⟩ cert249 cert360
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked248 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172882809777108609900524903629667992043627495173750475451332879557414997835976 cert248 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172882809777108609900524903629667992043627495173750475451332879557414997835976 12755999590299040875544555337040616685308153970634567066626592817608976718889985552293822465 80622191172883693200640999092689695278418363502885408915698913260811940360515644145864 ⟨239, of_decide_eq_true rfl⟩ cert249 cert360 (by decide +kernel) checked249 checked360
/-- The coverage subtree at node 361; `checked361` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert361 : Certificate 303 598 1651 := (.reject ⟨14, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked361 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512641 80622191172882809777108609900524903629667992043627495173750475451332879557414997835912 cert361 = true := by
  decide +kernel
/-- The coverage subtree at node 247; `checked247` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert247 : Certificate 303 598 1651 := .split ⟨6, of_decide_eq_true rfl⟩ cert248 cert361
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked247 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172882809777108609900524903629667992043627495173750475451332879557414997835912 cert247 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172882809777108609900524903629667992043627495173750475451332879557414997835912 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512641 80622191172882809777108609900524903629667992043627495173750475451332879557414997835976 ⟨6, of_decide_eq_true rfl⟩ cert248 cert361 (by decide +kernel) checked248 checked361
/-- The coverage subtree at node 362; `checked362` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert362 : Certificate 303 598 1651 := (.reject ⟨299, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked362 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167249052554488502288385 80622191172882809777108609900524903629667992043627495173750475451323656185378143060104 cert362 = true := by
  decide +kernel
/-- The coverage subtree at node 246; `checked246` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert246 : Certificate 303 598 1651 := .split ⟨63, of_decide_eq_true rfl⟩ cert247 cert362
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked246 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172882809777108609900524903629667992043627495173750475451323656185378143060104 cert246 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172882809777108609900524903629667992043627495173750475451323656185378143060104 12755999590299040874661131804651424520516505220263107808712850869171167249052554488502288385 80622191172882809777108609900524903629667992043627495173750475451332879557414997835912 ⟨63, of_decide_eq_true rfl⟩ cert247 cert362 (by decide +kernel) checked247 checked362
/-- The coverage subtree at node 363; `checked363` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert363 : Certificate 303 598 1651 := (.reject ⟨259, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked363 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239901240045685440513 80622191172882809777108609900524903629667992043627495173750475451323584127784105132168 cert363 = true := by
  decide +kernel
/-- The coverage subtree at node 245; `checked245` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert245 : Certificate 303 598 1651 := .split ⟨56, of_decide_eq_true rfl⟩ cert246 cert363
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked245 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172882809777108609900524903629667992043627495173750475451323584127784105132168 cert245 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172882809777108609900524903629667992043627495173750475451323584127784105132168 12755999590299040874661131804651424520516505220263107808712850869171167239901240045685440513 80622191172882809777108609900524903629667992043627495173750475451323656185378143060104 ⟨56, of_decide_eq_true rfl⟩ cert246 cert363 (by decide +kernel) checked246 checked363
/-- The coverage subtree at node 364; `checked364` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert364 : Certificate 303 598 1651 := (.reject ⟨303, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked364 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167258275926525357064193 80622191172882809777108609900524903629667992043627495173750475451305137383710395580552 cert364 = true := by
  decide +kernel
/-- The coverage subtree at node 244; `checked244` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert244 : Certificate 303 598 1651 := .split ⟨64, of_decide_eq_true rfl⟩ cert245 cert364
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked244 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172882809777108609900524903629667992043627495173750475451305137383710395580552 cert244 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172882809777108609900524903629667992043627495173750475451305137383710395580552 12755999590299040874661131804651424520516505220263107808712850869171167258275926525357064193 80622191172882809777108609900524903629667992043627495173750475451323584127784105132168 ⟨64, of_decide_eq_true rfl⟩ cert245 cert364 (by decide +kernel) checked245 checked364
/-- The coverage subtree at node 365; `checked365` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert365 : Certificate 303 598 1651 := (.reject ⟨946, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked365 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263108148995217790109630703203789883415724033 80622191172882809777108609900524903629667992043287212806829536987841762776278627369096 cert365 = true := by
  decide +kernel
/-- The coverage subtree at node 243; `checked243` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert243 : Certificate 303 598 1651 := .split ⟨128, of_decide_eq_true rfl⟩ cert244 cert365
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked243 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172882809777108609900524903629667992043287212806829536987841762776278627369096 cert243 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172882809777108609900524903629667992043287212806829536987841762776278627369096 12755999590299040874661131804651424520516505220263108148995217790109630703203789883415724033 80622191172882809777108609900524903629667992043627495173750475451305137383710395580552 ⟨128, of_decide_eq_true rfl⟩ cert244 cert365 (by decide +kernel) checked244 checked365
/-- The coverage subtree at node 366; `checked366` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert366 : Certificate 303 598 1651 := (.reject ⟨900, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked366 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804652227989538634715400878789759021450472428341326073848065163265 80622191172882809777108609097055881500172854272306166636248235726740265884882209718408 cert366 = true := by
  decide +kernel
/-- The coverage subtree at node 242; `checked242` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert242 : Certificate 303 598 1651 := .split ⟨199, of_decide_eq_true rfl⟩ cert243 cert366
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked242 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172882809777108609097055881500172854272306166636248235726740265884882209718408 cert242 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172882809777108609097055881500172854272306166636248235726740265884882209718408 12755999590299040874661131804652227989538634715400878789759021450472428341326073848065163265 80622191172882809777108609900524903629667992043287212806829536987841762776278627369096 ⟨199, of_decide_eq_true rfl⟩ cert243 cert366 (by decide +kernel) checked243 checked366
/-- The coverage subtree at node 367; `checked367` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert367 : Certificate 303 598 1651 := (.reject ⟨757, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked367 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520517253509101421231006971155805517976735246289109516289 80622191172882809777108609097055880751884015958883872515961601376003359821044747714696 cert367 = true := by
  decide +kernel
/-- The coverage subtree at node 241; `checked241` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert241 : Certificate 303 598 1651 := .split ⟨169, of_decide_eq_true rfl⟩ cert242 cert367
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked241 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172882809777108609097055880751884015958883872515961601376003359821044747714696 cert241 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172882809777108609097055880751884015958883872515961601376003359821044747714696 12755999590299040874661131804651424520517253509101421231006971155805517976735246289109516289 80622191172882809777108609097055881500172854272306166636248235726740265884882209718408 ⟨169, of_decide_eq_true rfl⟩ cert242 cert367 (by decide +kernel) checked242 checked367
/-- The coverage subtree at node 368; `checked368` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert368 : Certificate 303 598 1651 := (.reject ⟨753, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked368 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516598756367896986499615905000461081942440431330263041 80622191172882809777108609097055880658347911169706085750925772082161246563065064964232 cert368 = true := by
  decide +kernel
/-- The coverage subtree at node 240; `checked240` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert240 : Certificate 303 598 1651 := .split ⟨166, of_decide_eq_true rfl⟩ cert241 cert368
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked240 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172882809777108609097055880658347911169706085750925772082161246563065064964232 cert240 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172882809777108609097055880658347911169706085750925772082161246563065064964232 12755999590299040874661131804651424520516598756367896986499615905000461081942440431330263041 80622191172882809777108609097055880751884015958883872515961601376003359821044747714696 ⟨166, of_decide_eq_true rfl⟩ cert241 cert368 (by decide +kernel) checked241 checked368
/-- The coverage subtree at node 369; `checked369` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert369 : Certificate 303 598 1651 := (.reject ⟨751, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked369 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516551988315502397606233387085814160885811441488887809 80622191172882809777108609097055880611579858775117192368407857435240189934075223589000 cert369 = true := by
  decide +kernel
/-- The coverage subtree at node 239; `checked239` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert239 : Certificate 303 598 1651 := .split ⟨165, of_decide_eq_true rfl⟩ cert240 cert369
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked239 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172882809777108609097055880611579858775117192368407857435240189934075223589000 cert239 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172882809777108609097055880611579858775117192368407857435240189934075223589000 12755999590299040874661131804651424520516551988315502397606233387085814160885811441488887809 80622191172882809777108609097055880658347911169706085750925772082161246563065064964232 ⟨165, of_decide_eq_true rfl⟩ cert240 cert369 (by decide +kernel) checked240 checked369
/-- The coverage subtree at node 370; `checked370` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert370 : Certificate 303 598 1651 := (.reject ⟨743, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked370 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516508143266382470518687276540832672395221763512598529 80622191172882809777108609097055880608656855500455386532000487769807623894763358503048 cert370 = true := by
  decide +kernel
/-- The coverage subtree at node 238; `checked238` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert238 : Certificate 303 598 1651 := .split ⟨161, of_decide_eq_true rfl⟩ cert239 cert370
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked238 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172882809777108609097055880608656855500455386532000487769807623894763358503048 cert238 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172882809777108609097055880608656855500455386532000487769807623894763358503048 12755999590299040874661131804651424520516508143266382470518687276540832672395221763512598529 80622191172882809777108609097055880611579858775117192368407857435240189934075223589000 ⟨161, of_decide_eq_true rfl⟩ cert239 cert370 (by decide +kernel) checked239 checked370
/-- The coverage subtree at node 371; `checked371` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert371 : Certificate 303 598 1651 := (.reject ⟨749, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked371 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516528604289305103159542128128490700357496946568200193 80622191172882809777108609097055880585272829303160939840741530446347095580268437815432 cert371 = true := by
  decide +kernel
/-- The coverage subtree at node 237; `checked237` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert237 : Certificate 303 598 1651 := .split ⟨164, of_decide_eq_true rfl⟩ cert238 cert371
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked237 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172882809777108609097055880585272829303160939840741530446347095580268437815432 cert237 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172882809777108609097055880585272829303160939840741530446347095580268437815432 12755999590299040874661131804651424520516528604289305103159542128128490700357496946568200193 80622191172882809777108609097055880608656855500455386532000487769807623894763358503048 ⟨164, of_decide_eq_true rfl⟩ cert238 cert371 (by decide +kernel) checked238 checked371
/-- The coverage subtree at node 372; `checked372` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert372 : Certificate 303 598 1651 := (.reject ⟨738, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked372 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505951013926474164309971013583597970692279613784065 80622191172882809777108609097055880584542078484495488381639688029988954070440471543944 cert372 = true := by
  decide +kernel
/-- The coverage subtree at node 236; `checked236` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert236 : Certificate 303 598 1651 := .split ⟨159, of_decide_eq_true rfl⟩ cert237 cert372
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked236 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172882809777108609097055880584542078484495488381639688029988954070440471543944 cert236 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172882809777108609097055880584542078484495488381639688029988954070440471543944 12755999590299040874661131804651424520516505951013926474164309971013583597970692279613784065 80622191172882809777108609097055880585272829303160939840741530446347095580268437815432 ⟨159, of_decide_eq_true rfl⟩ cert237 cert372 (by decide +kernel) checked237 checked372
/-- The coverage subtree at node 373; `checked373` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert373 : Certificate 303 598 1651 := (.reject ⟨737, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked373 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505585638517141438580420092375418899937365630648321 80622191172882809777108609097055880584176703075162762652088766821809883315526488408200 cert373 = true := by
  decide +kernel
/-- The coverage subtree at node 235; `checked235` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert235 : Certificate 303 598 1651 := .split ⟨158, of_decide_eq_true rfl⟩ cert236 cert373
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked235 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172882809777108609097055880584176703075162762652088766821809883315526488408200 cert235 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172882809777108609097055880584176703075162762652088766821809883315526488408200 12755999590299040874661131804651424520516505585638517141438580420092375418899937365630648321 80622191172882809777108609097055880584542078484495488381639688029988954070440471543944 ⟨158, of_decide_eq_true rfl⟩ cert236 cert373 (by decide +kernel) checked236 checked373
/-- The coverage subtree at node 374; `checked374` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert374 : Certificate 303 598 1651 := (.reject ⟨746, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked374 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516516912276206455936196498649828970093339699107856385 80622191172882809777108609097055880572484689976515539306459288160079619158279028064392 cert374 = true := by
  decide +kernel
/-- The coverage subtree at node 234; `checked234` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert234 : Certificate 303 598 1651 := .split ⟨163, of_decide_eq_true rfl⟩ cert235 cert374
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked234 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172882809777108609097055880572484689976515539306459288160079619158279028064392 cert234 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172882809777108609097055880572484689976515539306459288160079619158279028064392 12755999590299040874661131804651424520516516912276206455936196498649828970093339699107856385 80622191172882809777108609097055880584176703075162762652088766821809883315526488408200 ⟨163, of_decide_eq_true rfl⟩ cert235 cert374 (by decide +kernel) checked235 checked374
/-- The coverage subtree at node 375; `checked375` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert375 : Certificate 303 598 1651 := (.reject ⟨545, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked375 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808723235462888236895086243444305952769 80622191172882809777108609097055880572484689976515528921865571090424362097286369624200 cert375 = true := by
  decide +kernel
/-- The coverage subtree at node 233; `checked233` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert233 : Certificate 303 598 1651 := .split ⟨113, of_decide_eq_true rfl⟩ cert234 cert375
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked233 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172882809777108609097055880572484689976515528921865571090424362097286369624200 cert233 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172882809777108609097055880572484689976515528921865571090424362097286369624200 12755999590299040874661131804651424520516505220263107808723235462888236895086243444305952769 80622191172882809777108609097055880572484689976515539306459288160079619158279028064392 ⟨113, of_decide_eq_true rfl⟩ cert234 cert375 (by decide +kernel) checked234 checked375
/-- The coverage subtree at node 376; `checked376` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert376 : Certificate 303 598 1651 := (.reject ⟨539, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked376 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808715447017600434653643447699812122625 80622191172882809777108609097055880572484689976515526325717141823010547832038205014152 cert376 = true := by
  decide +kernel
/-- The coverage subtree at node 232; `checked232` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert232 : Certificate 303 598 1651 := .split ⟨111, of_decide_eq_true rfl⟩ cert233 cert376
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked232 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172882809777108609097055880572484689976515526325717141823010547832038205014152 cert232 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172882809777108609097055880572484689976515526325717141823010547832038205014152 12755999590299040874661131804651424520516505220263107808715447017600434653643447699812122625 80622191172882809777108609097055880572484689976515528921865571090424362097286369624200 ⟨111, of_decide_eq_true rfl⟩ cert233 cert376 (by decide +kernel) checked233 checked376
/-- The coverage subtree at node 377; `checked377` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert377 : Certificate 303 598 1651 := (.reject ⟨330, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked377 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808718043166029702067457712947976732673 80622191172882809777108609097055880572484689976515521133420283288182919301541875794056 cert377 = true := by
  decide +kernel
/-- The coverage subtree at node 231; `checked231` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert231 : Certificate 303 598 1651 := .split ⟨112, of_decide_eq_true rfl⟩ cert232 cert377
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked231 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172882809777108609097055880572484689976515521133420283288182919301541875794056 cert231 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172882809777108609097055880572484689976515521133420283288182919301541875794056 12755999590299040874661131804651424520516505220263107808718043166029702067457712947976732673 80622191172882809777108609097055880572484689976515526325717141823010547832038205014152 ⟨112, of_decide_eq_true rfl⟩ cert232 cert377 (by decide +kernel) checked232 checked377
/-- The coverage subtree at node 378; `checked378` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert378 : Certificate 303 598 1651 := (.reject ⟨105, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked378 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804653031458560764210538649770805192031773689442822965244482813953 80622191172882809777108607490117836313494414434553428792257680765979925518749040492680 cert378 = true := by
  decide +kernel
/-- The coverage subtree at node 230; `checked230` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert230 : Certificate 303 598 1651 := .split ⟨200, of_decide_eq_true rfl⟩ cert231 cert378
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked230 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172882809777108607490117836313494414434553428792257680765979925518749040492680 cert230 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172882809777108607490117836313494414434553428792257680765979925518749040492680 12755999590299040874661131804653031458560764210538649770805192031773689442822965244482813953 80622191172882809777108609097055880572484689976515521133420283288182919301541875794056 ⟨200, of_decide_eq_true rfl⟩ cert231 cert378 (by decide +kernel) checked231 checked378
/-- The coverage subtree at node 379; `checked379` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert379 : Certificate 303 598 1651 := (.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨51, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨60, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨93, of_decide_eq_true rfl⟩)
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨92, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨94, of_decide_eq_true rfl⟩)
(.split ⟨296, of_decide_eq_true rfl⟩
(.reject ⟨148, of_decide_eq_true rfl⟩)
(.split ⟨219, of_decide_eq_true rfl⟩
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨514, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨37, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨36, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨39, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨515, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.reject ⟨516, of_decide_eq_true rfl⟩)
(.split ⟨287, of_decide_eq_true rfl⟩
(.reject ⟨517, of_decide_eq_true rfl⟩)
(.split ⟨290, of_decide_eq_true rfl⟩
(.reject ⟨518, of_decide_eq_true rfl⟩)
(.split ⟨297, of_decide_eq_true rfl⟩
(.reject ⟨519, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨521, of_decide_eq_true rfl⟩)
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨530, of_decide_eq_true rfl⟩)
(.split ⟨230, of_decide_eq_true rfl⟩
(.reject ⟨531, of_decide_eq_true rfl⟩)
(.split ⟨193, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.reject ⟨926, of_decide_eq_true rfl⟩)
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨928, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1032, of_decide_eq_true rfl⟩)
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨837, of_decide_eq_true rfl⟩)
(.split ⟨246, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨299, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨95, of_decide_eq_true rfl⟩)
(.split ⟨258, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨274, of_decide_eq_true rfl⟩
(.split ⟨207, of_decide_eq_true rfl⟩
(.split ⟨244, of_decide_eq_true rfl⟩
(.split ⟨245, of_decide_eq_true rfl⟩
(.split ⟨276, of_decide_eq_true rfl⟩
(.split ⟨251, of_decide_eq_true rfl⟩
(.split ⟨281, of_decide_eq_true rfl⟩
(.split ⟨229, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨239, of_decide_eq_true rfl⟩
(.split ⟨58, of_decide_eq_true rfl⟩
(.reject ⟨839, of_decide_eq_true rfl⟩)
(.split ⟨238, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨241, of_decide_eq_true rfl⟩
(.split ⟨200, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨199, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.split ⟨151, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.accept ⟨364, of_decide_eq_true rfl⟩)
(.reject ⟨440, of_decide_eq_true rfl⟩))
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨202, of_decide_eq_true rfl⟩
(.reject ⟨253, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.accept ⟨366, of_decide_eq_true rfl⟩)
(.accept ⟨368, of_decide_eq_true rfl⟩)))))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨593, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.accept ⟨373, of_decide_eq_true rfl⟩)
(.accept ⟨382, of_decide_eq_true rfl⟩))
(.reject ⟨440, of_decide_eq_true rfl⟩))
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨202, of_decide_eq_true rfl⟩
(.reject ⟨253, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.accept ⟨375, of_decide_eq_true rfl⟩)
(.accept ⟨377, of_decide_eq_true rfl⟩))
(.split ⟨126, of_decide_eq_true rfl⟩
(.reject ⟨594, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.accept ⟨384, of_decide_eq_true rfl⟩)
(.accept ⟨386, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨313, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨189, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.accept ⟨451, of_decide_eq_true rfl⟩)
(.accept ⟨453, of_decide_eq_true rfl⟩))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨55, of_decide_eq_true rfl⟩
(.accept ⟨457, of_decide_eq_true rfl⟩)
(.accept ⟨459, of_decide_eq_true rfl⟩))))
(.reject ⟨590, of_decide_eq_true rfl⟩))
(.reject ⟨439, of_decide_eq_true rfl⟩))))
(.reject ⟨177, of_decide_eq_true rfl⟩))
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨132, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨134, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨176, of_decide_eq_true rfl⟩)
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.accept ⟨388, of_decide_eq_true rfl⟩))
(.reject ⟨313, of_decide_eq_true rfl⟩))
(.reject ⟨590, of_decide_eq_true rfl⟩))
(.reject ⟨440, of_decide_eq_true rfl⟩))
(.reject ⟨255, of_decide_eq_true rfl⟩))))))
(.reject ⟨946, of_decide_eq_true rfl⟩))
(.reject ⟨900, of_decide_eq_true rfl⟩))
(.reject ⟨821, of_decide_eq_true rfl⟩))
(.split ⟨199, of_decide_eq_true rfl⟩
(.reject ⟨199, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨694, of_decide_eq_true rfl⟩)
(.split ⟨57, of_decide_eq_true rfl⟩
(.reject ⟨584, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨189, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨585, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨587, of_decide_eq_true rfl⟩)
(.split ⟨130, of_decide_eq_true rfl⟩
(.reject ⟨589, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.reject ⟨594, of_decide_eq_true rfl⟩)
(.split ⟨255, of_decide_eq_true rfl⟩
(.reject ⟨678, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨897, of_decide_eq_true rfl⟩)
(.split ⟨151, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.accept ⟨463, of_decide_eq_true rfl⟩)
(.accept ⟨465, of_decide_eq_true rfl⟩))
(.reject ⟨177, of_decide_eq_true rfl⟩))
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨134, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨176, of_decide_eq_true rfl⟩)
(.split ⟨55, of_decide_eq_true rfl⟩
(.accept ⟨467, of_decide_eq_true rfl⟩)
(.reject ⟨255, of_decide_eq_true rfl⟩)))))))))))))
(.reject ⟨439, of_decide_eq_true rfl⟩)))))))
(.reject ⟨1068, of_decide_eq_true rfl⟩))
(.reject ⟨13, of_decide_eq_true rfl⟩))
(.reject ⟨1063, of_decide_eq_true rfl⟩)))
(.reject ⟨333, of_decide_eq_true rfl⟩))
(.reject ⟨14, of_decide_eq_true rfl⟩))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨259, of_decide_eq_true rfl⟩))
(.reject ⟨304, of_decide_eq_true rfl⟩))
(.reject ⟨598, of_decide_eq_true rfl⟩))
(.reject ⟨308, of_decide_eq_true rfl⟩))
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨163, of_decide_eq_true rfl⟩
(.split ⟨158, of_decide_eq_true rfl⟩
(.split ⟨159, of_decide_eq_true rfl⟩
(.split ⟨164, of_decide_eq_true rfl⟩
(.split ⟨161, of_decide_eq_true rfl⟩
(.split ⟨165, of_decide_eq_true rfl⟩
(.split ⟨166, of_decide_eq_true rfl⟩
(.split ⟨169, of_decide_eq_true rfl⟩
(.split ⟨202, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.reject ⟨1023, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨189, of_decide_eq_true rfl⟩)
(.split ⟨200, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨151, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨239, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨199, of_decide_eq_true rfl⟩
(.split ⟨238, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨241, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.accept ⟨570, of_decide_eq_true rfl⟩)
(.accept ⟨573, of_decide_eq_true rfl⟩))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨131, of_decide_eq_true rfl⟩
(.accept ⟨576, of_decide_eq_true rfl⟩)
(.accept ⟨579, of_decide_eq_true rfl⟩))))
(.reject ⟨1068, of_decide_eq_true rfl⟩))
(.reject ⟨13, of_decide_eq_true rfl⟩))
(.reject ⟨1063, of_decide_eq_true rfl⟩))
(.reject ⟨900, of_decide_eq_true rfl⟩))
(.reject ⟨543, of_decide_eq_true rfl⟩))
(.reject ⟨333, of_decide_eq_true rfl⟩))
(.reject ⟨14, of_decide_eq_true rfl⟩))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨259, of_decide_eq_true rfl⟩))
(.reject ⟨303, of_decide_eq_true rfl⟩))
(.reject ⟨587, of_decide_eq_true rfl⟩))
(.reject ⟨177, of_decide_eq_true rfl⟩))
(.reject ⟨132, of_decide_eq_true rfl⟩))
(.reject ⟨590, of_decide_eq_true rfl⟩))
(.split ⟨199, of_decide_eq_true rfl⟩
(.reject ⟨199, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨694, of_decide_eq_true rfl⟩)
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨585, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨587, of_decide_eq_true rfl⟩)
(.split ⟨130, of_decide_eq_true rfl⟩
(.reject ⟨589, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.reject ⟨594, of_decide_eq_true rfl⟩)
(.split ⟨255, of_decide_eq_true rfl⟩
(.reject ⟨678, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨897, of_decide_eq_true rfl⟩)
(.split ⟨151, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.accept ⟨582, of_decide_eq_true rfl⟩)
(.accept ⟨585, of_decide_eq_true rfl⟩))
(.reject ⟨177, of_decide_eq_true rfl⟩))
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨134, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨176, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨704, of_decide_eq_true rfl⟩)
(.split ⟨167, of_decide_eq_true rfl⟩
(.reject ⟨705, of_decide_eq_true rfl⟩)
(.split ⟨131, of_decide_eq_true rfl⟩
(.reject ⟨709, of_decide_eq_true rfl⟩)
(.accept ⟨587, of_decide_eq_true rfl⟩))))))))))))))))))))
(.reject ⟨911, of_decide_eq_true rfl⟩))
(.reject ⟨759, of_decide_eq_true rfl⟩))
(.reject ⟨753, of_decide_eq_true rfl⟩))
(.reject ⟨751, of_decide_eq_true rfl⟩))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨749, of_decide_eq_true rfl⟩))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨737, of_decide_eq_true rfl⟩))
(.reject ⟨695, of_decide_eq_true rfl⟩))
(.reject ⟨440, of_decide_eq_true rfl⟩))
(.reject ⟨257, of_decide_eq_true rfl⟩)))
(.reject ⟨1253, of_decide_eq_true rfl⟩))
(.reject ⟨1109, of_decide_eq_true rfl⟩))
(.reject ⟨1231, of_decide_eq_true rfl⟩))
(.reject ⟨1095, of_decide_eq_true rfl⟩))
(.reject ⟨1091, of_decide_eq_true rfl⟩))
(.reject ⟨142, of_decide_eq_true rfl⟩))
(.reject ⟨825, of_decide_eq_true rfl⟩))
(.reject ⟨674, of_decide_eq_true rfl⟩))
(.reject ⟨193, of_decide_eq_true rfl⟩)))
(.reject ⟨192, of_decide_eq_true rfl⟩))
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨526, of_decide_eq_true rfl⟩)
(.split ⟨154, of_decide_eq_true rfl⟩
(.split ⟨168, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨152, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨171, of_decide_eq_true rfl⟩
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.reject ⟨1293, of_decide_eq_true rfl⟩)
(.split ⟨82, of_decide_eq_true rfl⟩
(.reject ⟨1294, of_decide_eq_true rfl⟩)
(.split ⟨97, of_decide_eq_true rfl⟩
(.reject ⟨380, of_decide_eq_true rfl⟩)
(.split ⟨291, of_decide_eq_true rfl⟩
(.reject ⟨820, of_decide_eq_true rfl⟩)
(.split ⟨282, of_decide_eq_true rfl⟩
(.reject ⟨1295, of_decide_eq_true rfl⟩)
(.split ⟨261, of_decide_eq_true rfl⟩
(.reject ⟨1255, of_decide_eq_true rfl⟩)
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨1296, of_decide_eq_true rfl⟩)
(.split ⟨244, of_decide_eq_true rfl⟩
(.reject ⟨144, of_decide_eq_true rfl⟩)
(.split ⟨276, of_decide_eq_true rfl⟩
(.reject ⟨1299, of_decide_eq_true rfl⟩)
(.split ⟨274, of_decide_eq_true rfl⟩
(.reject ⟨1231, of_decide_eq_true rfl⟩)
(.split ⟨245, of_decide_eq_true rfl⟩
(.reject ⟨202, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.reject ⟨1212, of_decide_eq_true rfl⟩)
(.split ⟨207, of_decide_eq_true rfl⟩
(.reject ⟨1214, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨920, of_decide_eq_true rfl⟩)
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1218, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1219, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨1220, of_decide_eq_true rfl⟩)
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨476, of_decide_eq_true rfl⟩)
(.split ⟨225, of_decide_eq_true rfl⟩
(.reject ⟨1221, of_decide_eq_true rfl⟩)
(.split ⟨271, of_decide_eq_true rfl⟩
(.reject ⟨1223, of_decide_eq_true rfl⟩)
(.split ⟨272, of_decide_eq_true rfl⟩
(.reject ⟨1224, of_decide_eq_true rfl⟩)
(.split ⟨277, of_decide_eq_true rfl⟩
(.reject ⟨1225, of_decide_eq_true rfl⟩)
(.split ⟨229, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨239, of_decide_eq_true rfl⟩
(.split ⟨58, of_decide_eq_true rfl⟩
(.reject ⟨839, of_decide_eq_true rfl⟩)
(.split ⟨238, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨241, of_decide_eq_true rfl⟩
(.split ⟨200, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨199, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.split ⟨151, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.accept ⟨370, of_decide_eq_true rfl⟩)
(.reject ⟨440, of_decide_eq_true rfl⟩))
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨202, of_decide_eq_true rfl⟩
(.reject ⟨253, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.accept ⟨371, of_decide_eq_true rfl⟩)
(.accept ⟨372, of_decide_eq_true rfl⟩)))))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨593, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.accept ⟨379, of_decide_eq_true rfl⟩)
(.accept ⟨390, of_decide_eq_true rfl⟩))
(.reject ⟨440, of_decide_eq_true rfl⟩))
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨202, of_decide_eq_true rfl⟩
(.reject ⟨253, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.accept ⟨380, of_decide_eq_true rfl⟩)
(.accept ⟨381, of_decide_eq_true rfl⟩))
(.split ⟨126, of_decide_eq_true rfl⟩
(.reject ⟨594, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.accept ⟨391, of_decide_eq_true rfl⟩)
(.accept ⟨392, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨313, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨189, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.accept ⟨455, of_decide_eq_true rfl⟩)
(.accept ⟨456, of_decide_eq_true rfl⟩))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨55, of_decide_eq_true rfl⟩
(.accept ⟨461, of_decide_eq_true rfl⟩)
(.accept ⟨462, of_decide_eq_true rfl⟩))))
(.reject ⟨590, of_decide_eq_true rfl⟩))
(.reject ⟨439, of_decide_eq_true rfl⟩))))
(.reject ⟨177, of_decide_eq_true rfl⟩))
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨132, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨134, of_decide_eq_true rfl⟩)
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.accept ⟨393, of_decide_eq_true rfl⟩))
(.reject ⟨313, of_decide_eq_true rfl⟩))
(.reject ⟨590, of_decide_eq_true rfl⟩))
(.reject ⟨440, of_decide_eq_true rfl⟩))
(.reject ⟨255, of_decide_eq_true rfl⟩)))))
(.reject ⟨946, of_decide_eq_true rfl⟩))
(.reject ⟨900, of_decide_eq_true rfl⟩))
(.reject ⟨821, of_decide_eq_true rfl⟩))
(.split ⟨199, of_decide_eq_true rfl⟩
(.reject ⟨199, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨694, of_decide_eq_true rfl⟩)
(.split ⟨57, of_decide_eq_true rfl⟩
(.reject ⟨584, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨189, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨585, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨587, of_decide_eq_true rfl⟩)
(.split ⟨130, of_decide_eq_true rfl⟩
(.reject ⟨589, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.reject ⟨594, of_decide_eq_true rfl⟩)
(.split ⟨255, of_decide_eq_true rfl⟩
(.reject ⟨678, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨897, of_decide_eq_true rfl⟩)
(.split ⟨151, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.accept ⟨469, of_decide_eq_true rfl⟩)
(.accept ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨177, of_decide_eq_true rfl⟩))
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨134, of_decide_eq_true rfl⟩)
(.split ⟨55, of_decide_eq_true rfl⟩
(.accept ⟨471, of_decide_eq_true rfl⟩)
(.reject ⟨255, of_decide_eq_true rfl⟩))))))))))))
(.reject ⟨439, of_decide_eq_true rfl⟩)))))))
(.reject ⟨1068, of_decide_eq_true rfl⟩))
(.reject ⟨13, of_decide_eq_true rfl⟩))
(.reject ⟨1063, of_decide_eq_true rfl⟩)))
(.reject ⟨333, of_decide_eq_true rfl⟩))
(.reject ⟨14, of_decide_eq_true rfl⟩))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨259, of_decide_eq_true rfl⟩))
(.reject ⟨304, of_decide_eq_true rfl⟩))
(.reject ⟨598, of_decide_eq_true rfl⟩))
(.reject ⟨308, of_decide_eq_true rfl⟩))
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨163, of_decide_eq_true rfl⟩
(.split ⟨158, of_decide_eq_true rfl⟩
(.split ⟨159, of_decide_eq_true rfl⟩
(.split ⟨164, of_decide_eq_true rfl⟩
(.split ⟨161, of_decide_eq_true rfl⟩
(.split ⟨165, of_decide_eq_true rfl⟩
(.split ⟨166, of_decide_eq_true rfl⟩
(.split ⟨169, of_decide_eq_true rfl⟩
(.split ⟨202, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.reject ⟨1023, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨189, of_decide_eq_true rfl⟩)
(.split ⟨200, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨151, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨239, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨199, of_decide_eq_true rfl⟩
(.split ⟨238, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨241, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.accept ⟨572, of_decide_eq_true rfl⟩)
(.accept ⟨575, of_decide_eq_true rfl⟩))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨131, of_decide_eq_true rfl⟩
(.accept ⟨578, of_decide_eq_true rfl⟩)
(.accept ⟨581, of_decide_eq_true rfl⟩))))
(.reject ⟨1068, of_decide_eq_true rfl⟩))
(.reject ⟨13, of_decide_eq_true rfl⟩))
(.reject ⟨1063, of_decide_eq_true rfl⟩))
(.reject ⟨900, of_decide_eq_true rfl⟩))
(.reject ⟨543, of_decide_eq_true rfl⟩))
(.reject ⟨333, of_decide_eq_true rfl⟩))
(.reject ⟨14, of_decide_eq_true rfl⟩))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨259, of_decide_eq_true rfl⟩))
(.reject ⟨303, of_decide_eq_true rfl⟩))
(.reject ⟨587, of_decide_eq_true rfl⟩))
(.reject ⟨177, of_decide_eq_true rfl⟩))
(.reject ⟨132, of_decide_eq_true rfl⟩))
(.reject ⟨590, of_decide_eq_true rfl⟩))
(.split ⟨199, of_decide_eq_true rfl⟩
(.reject ⟨199, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨694, of_decide_eq_true rfl⟩)
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨585, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨587, of_decide_eq_true rfl⟩)
(.split ⟨130, of_decide_eq_true rfl⟩
(.reject ⟨589, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.reject ⟨594, of_decide_eq_true rfl⟩)
(.split ⟨255, of_decide_eq_true rfl⟩
(.reject ⟨678, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨897, of_decide_eq_true rfl⟩)
(.split ⟨151, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.accept ⟨584, of_decide_eq_true rfl⟩)
(.accept ⟨588, of_decide_eq_true rfl⟩))
(.reject ⟨177, of_decide_eq_true rfl⟩))
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨134, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨704, of_decide_eq_true rfl⟩)
(.split ⟨167, of_decide_eq_true rfl⟩
(.reject ⟨705, of_decide_eq_true rfl⟩)
(.split ⟨131, of_decide_eq_true rfl⟩
(.reject ⟨709, of_decide_eq_true rfl⟩)
(.accept ⟨589, of_decide_eq_true rfl⟩)))))))))))))))))))
(.reject ⟨911, of_decide_eq_true rfl⟩))
(.reject ⟨759, of_decide_eq_true rfl⟩))
(.reject ⟨753, of_decide_eq_true rfl⟩))
(.reject ⟨751, of_decide_eq_true rfl⟩))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨749, of_decide_eq_true rfl⟩))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨737, of_decide_eq_true rfl⟩))
(.reject ⟨695, of_decide_eq_true rfl⟩))
(.reject ⟨440, of_decide_eq_true rfl⟩))
(.reject ⟨257, of_decide_eq_true rfl⟩)))))))))))
(.reject ⟨1217, of_decide_eq_true rfl⟩))
(.reject ⟨814, of_decide_eq_true rfl⟩))))))))))))))))
(.reject ⟨729, of_decide_eq_true rfl⟩))
(.reject ⟨761, of_decide_eq_true rfl⟩))
(.reject ⟨735, of_decide_eq_true rfl⟩))
(.reject ⟨710, of_decide_eq_true rfl⟩))
(.reject ⟨684, of_decide_eq_true rfl⟩))
(.reject ⟨755, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩))))
(.reject ⟨68, of_decide_eq_true rfl⟩))
(.reject ⟨1300, of_decide_eq_true rfl⟩))
(.reject ⟨1099, of_decide_eq_true rfl⟩)))
(.reject ⟨1035, of_decide_eq_true rfl⟩)))))
(.reject ⟨859, of_decide_eq_true rfl⟩)))))
(.reject ⟨520, of_decide_eq_true rfl⟩))))))))))))
(.reject ⟨474, of_decide_eq_true rfl⟩))
(.reject ⟨467, of_decide_eq_true rfl⟩))
(.reject ⟨471, of_decide_eq_true rfl⟩))
(.reject ⟨430, of_decide_eq_true rfl⟩))
(.reject ⟨425, of_decide_eq_true rfl⟩))
(.reject ⟨235, of_decide_eq_true rfl⟩))
(.reject ⟨31, of_decide_eq_true rfl⟩))
(.reject ⟨165, of_decide_eq_true rfl⟩))))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked379 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712891433990374543170030346150084609 80622191172882809777108607490117836313494414434553428751692861558676584670854537920648 cert379 = true := by
  decide +kernel
/-- The coverage subtree at node 229; `checked229` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert229 : Certificate 303 598 1651 := .split ⟨105, of_decide_eq_true rfl⟩ cert230 cert379
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked229 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172882809777108607490117836313494414434553428751692861558676584670854537920648 cert229 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 80622191172882809777108607490117836313494414434553428751692861558676584670854537920648 12755999590299040874661131804651424520516505220263107808712891433990374543170030346150084609 80622191172882809777108607490117836313494414434553428792257680765979925518749040492680 ⟨105, of_decide_eq_true rfl⟩ cert230 cert379 (by decide +kernel) checked230 checked379
/-- The coverage subtree at node 380; `checked380` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert380 : Certificate 303 598 1651 := (.reject ⟨1250, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked380 : Certificate.checkMask projection candidates clauses 12756001532967933100390202724113331344035411862669946860852372120983576978733467656856010753 78679522280657080706189145583294317406852007595501289230441049148937680385649329422472 cert380 = true := by
  decide +kernel
/-- The coverage subtree at node 228; `checked228` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert228 : Certificate 303 598 1651 := .split ⟨280, of_decide_eq_true rfl⟩ cert229 cert380
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked228 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 78679522280657080706189145583294317406852007595501289230441049148937680385649329422472 cert228 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 78679522280657080706189145583294317406852007595501289230441049148937680385649329422472 12756001532967933100390202724113331344035411862669946860852372120983576978733467656856010753 80622191172882809777108607490117836313494414434553428751692861558676584670854537920648 ⟨280, of_decide_eq_true rfl⟩ cert229 cert380 (by decide +kernel) checked229 checked380
/-- The coverage subtree at node 381; `checked381` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert381 : Certificate 303 598 1651 := (.reject ⟨1208, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked381 : Certificate.checkMask projection candidates clauses 12755999590773325272177178941106371275112090890830101665903314619476785503925594630652690433 78679047996259564659052690636539721821181440601644098766690743530673583973470324244616 cert381 = true := by
  decide +kernel
/-- The coverage subtree at node 227; `checked227` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert227 : Certificate 303 598 1651 := .split ⟨268, of_decide_eq_true rfl⟩ cert228 cert381
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked227 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 78679047996259564659052690636539721821181440601644098766690743530673583973470324244616 cert227 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 78679047996259564659052690636539721821181440601644098766690743530673583973470324244616 12755999590773325272177178941106371275112090890830101665903314619476785503925594630652690433 78679522280657080706189145583294317406852007595501289230441049148937680385649329422472 ⟨268, of_decide_eq_true rfl⟩ cert228 cert381 (by decide +kernel) checked228 checked381
/-- The coverage subtree at node 382; `checked382` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert382 : Certificate 303 598 1651 := (.reject ⟨1205, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked382 : Certificate.checkMask projection candidates clauses 12755999591247609669693226077561318029707676561397095523093778369782403768022006809657868289 78678099427464532564779780743030530649840306613929717839190132294145391149112313888904 cert382 = true := by
  decide +kernel
/-- The coverage subtree at node 226; `checked226` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert226 : Certificate 303 598 1651 := .split ⟨269, of_decide_eq_true rfl⟩ cert227 cert382
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked226 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 78678099427464532564779780743030530649840306613929717839190132294145391149112313888904 cert226 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 78678099427464532564779780743030530649840306613929717839190132294145391149112313888904 12755999591247609669693226077561318029707676561397095523093778369782403768022006809657868289 78679047996259564659052690636539721821181440601644098766690743530673583973470324244616 ⟨269, of_decide_eq_true rfl⟩ cert227 cert382 (by decide +kernel) checked227 checked382
/-- The coverage subtree at node 383; `checked383` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert383 : Certificate 303 598 1651 := (.reject ⟨1021, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked383 : Certificate.checkMask projection candidates clauses 12755999590299040874661563163798098930753219892504500122803629063481927888988880109411500033 78678099427464532133420634068620293935168065221615627060995821533496231451454549901448 cert383 = true := by
  decide +kernel
/-- The coverage subtree at node 225; `checked225` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert225 : Certificate 303 598 1651 := .split ⟨228, of_decide_eq_true rfl⟩ cert226 cert383
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked225 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 78678099427464532133420634068620293935168065221615627060995821533496231451454549901448 cert225 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 78678099427464532133420634068620293935168065221615627060995821533496231451454549901448 12755999590299040874661563163798098930753219892504500122803629063481927888988880109411500033 78678099427464532564779780743030530649840306613929717839190132294145391149112313888904 ⟨228, of_decide_eq_true rfl⟩ cert226 cert383 (by decide +kernel) checked226 checked383
/-- The coverage subtree at node 384; `checked384` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert384 : Certificate 303 598 1651 := (.reject ⟨961, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked384 : Certificate.checkMask projection candidates clauses 12755999590299040874661138544638091308176453887016879563620519278457272874972302727550074881 78678099427464532126680647401832633986501311449860719392586535427861088331178647339144 cert384 = true := by
  decide +kernel
/-- The coverage subtree at node 224; `checked224` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert224 : Certificate 303 598 1651 := .split ⟨222, of_decide_eq_true rfl⟩ cert225 cert384
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked224 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 78678099427464532126680647401832633986501311449860719392586535427861088331178647339144 cert224 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 78678099427464532126680647401832633986501311449860719392586535427861088331178647339144 12755999590299040874661138544638091308176453887016879563620519278457272874972302727550074881 78678099427464532133420634068620293935168065221615627060995821533496231451454549901448 ⟨222, of_decide_eq_true rfl⟩ cert225 cert384 (by decide +kernel) checked225 checked384
/-- The coverage subtree at node 385; `checked385` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert385 : Certificate 303 598 1651 := (.reject ⟨958, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked385 : Certificate.checkMask projection candidates clauses 12755999590299040874881987687748722561714417407855972623191286356280619609594383226809090049 78678099427464311270797550103791436074313718585046240957099425975491323130403485761672 cert385 = true := by
  decide +kernel
/-- The coverage subtree at node 223; `checked223` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert223 : Certificate 303 598 1651 := .split ⟨237, of_decide_eq_true rfl⟩ cert224 cert385
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked223 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 78678099427464311270797550103791436074313718585046240957099425975491323130403485761672 cert223 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 78678099427464311270797550103791436074313718585046240957099425975491323130403485761672 12755999590299040874881987687748722561714417407855972623191286356280619609594383226809090049 78678099427464532126680647401832633986501311449860719392586535427861088331178647339144 ⟨237, of_decide_eq_true rfl⟩ cert224 cert385 (by decide +kernel) checked224 checked385
/-- The coverage subtree at node 386; `checked386` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert386 : Certificate 303 598 1651 := (.reject ⟨918, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked386 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804677135529224649064671779202190309470811522487729707137012334593 78678099427464311270797524392782727930469309913652763498497785620243422605718120939656 cert386 = true := by
  decide +kernel
/-- The coverage subtree at node 222; `checked222` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert222 : Certificate 303 598 1651 := .split ⟨204, of_decide_eq_true rfl⟩ cert223 cert386
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked222 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 78678099427464311270797524392782727930469309913652763498497785620243422605718120939656 cert222 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 78678099427464311270797524392782727930469309913652763498497785620243422605718120939656 12755999590299040874661131804677135529224649064671779202190309470811522487729707137012334593 78678099427464311270797550103791436074313718585046240957099425975491323130403485761672 ⟨204, of_decide_eq_true rfl⟩ cert223 cert386 (by decide +kernel) checked223 checked386
/-- The coverage subtree at node 387; `checked387` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert387 : Certificate 303 598 1651 := (.reject ⟨906, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked387 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804654638396605023200814191732897533194376211645816748037318115329 78678099427464311270797521178906639412488758829728578816172580575837435040132450336904 cert387 = true := by
  decide +kernel
/-- The coverage subtree at node 221; `checked221` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert221 : Certificate 303 598 1651 := .split ⟨201, of_decide_eq_true rfl⟩ cert222 cert387
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked221 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 78678099427464311270797521178906639412488758829728578816172580575837435040132450336904 cert221 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 78678099427464311270797521178906639412488758829728578816172580575837435040132450336904 12755999590299040874661131804654638396605023200814191732897533194376211645816748037318115329 78678099427464311270797524392782727930469309913652763498497785620243422605718120939656 ⟨201, of_decide_eq_true rfl⟩ cert222 cert387 (by decide +kernel) checked222 checked387
/-- The coverage subtree at node 388; `checked388` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert388 : Certificate 303 598 1651 := (.reject ⟨792, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked388 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424523581496301994885525429544923471785607066660696014716929 78678099427464311270797521178903574421407027052011862122118279957470197561888083132552 cert388 = true := by
  decide +kernel
/-- The coverage subtree at node 220; `checked220` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert220 : Certificate 303 598 1651 := .split ⟨181, of_decide_eq_true rfl⟩ cert221 cert388
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked220 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 78678099427464311270797521178903574421407027052011862122118279957470197561888083132552 cert220 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 78678099427464311270797521178903574421407027052011862122118279957470197561888083132552 12755999590299040874661131804651424523581496301994885525429544923471785607066660696014716929 78678099427464311270797521178906639412488758829728578816172580575837435040132450336904 ⟨181, of_decide_eq_true rfl⟩ cert221 cert388 (by decide +kernel) checked221 checked388
/-- The coverage subtree at node 389; `checked389` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert389 : Certificate 303 598 1651 := (.reject ⟨451, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked389 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869790137259471872589097074689 78678099427464311270797521178903574421407027052011862122117660987450554871750633570440 cert389 = true := by
  decide +kernel
/-- The coverage subtree at node 219; `checked219` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert219 : Certificate 303 598 1651 := .split ⟨89, of_decide_eq_true rfl⟩ cert220 cert389
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked219 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 78678099427464311270797521178903574421407027052011862122117660987450554871750633570440 cert219 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 78678099427464311270797521178903574421407027052011862122117660987450554871750633570440 12755999590299040874661131804651424520516505220263107808712850869790137259471872589097074689 78678099427464311270797521178903574421407027052011862122118279957470197561888083132552 ⟨89, of_decide_eq_true rfl⟩ cert220 cert389 (by decide +kernel) checked220 checked389
/-- The coverage subtree at node 390; `checked390` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert390 : Certificate 303 598 1651 := (.reject ⟨441, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked390 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869480652249650527520372293633 78678099427464311270797521178903574421407027052011862122117351502440733526681908789384 cert390 = true := by
  decide +kernel
/-- The coverage subtree at node 218; `checked218` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert218 : Certificate 303 598 1651 := .split ⟨88, of_decide_eq_true rfl⟩ cert219 cert390
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked218 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 78678099427464311270797521178903574421407027052011862122117351502440733526681908789384 cert218 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 78678099427464311270797521178903574421407027052011862122117351502440733526681908789384 12755999590299040874661131804651424520516505220263107808712850869480652249650527520372293633 78678099427464311270797521178903574421407027052011862122117660987450554871750633570440 ⟨88, of_decide_eq_true rfl⟩ cert219 cert390 (by decide +kernel) checked219 checked390
/-- The coverage subtree at node 391; `checked391` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert391 : Certificate 303 598 1651 := (.reject ⟨357, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked391 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171318355556634280294350849 78678099427464311270797521178903574421407027052011862122117351351325006074853261951112 cert391 = true := by
  decide +kernel
/-- The coverage subtree at node 217; `checked217` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert217 : Certificate 303 598 1651 := .split ⟨77, of_decide_eq_true rfl⟩ cert218 cert391
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked217 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 78678099427464311270797521178903574421407027052011862122117351351325006074853261951112 cert217 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 78678099427464311270797521178903574421407027052011862122117351351325006074853261951112 12755999590299040874661131804651424520516505220263107808712850869171318355556634280294350849 78678099427464311270797521178903574421407027052011862122117351502440733526681908789384 ⟨77, of_decide_eq_true rfl⟩ cert218 cert391 (by decide +kernel) checked218 checked391
/-- The coverage subtree at node 392; `checked392` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert392 : Certificate 303 598 1651 := (.reject ⟨182, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked392 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829217636019601409 78678099427464311270797521178903574421407027052011862122117351351325006039668889862280 cert392 = true := by
  decide +kernel
/-- The coverage subtree at node 216; `checked216` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert216 : Certificate 303 598 1651 := .split ⟨45, of_decide_eq_true rfl⟩ cert217 cert392
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked216 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 78678099427464311270797521178903574421407027052011862122117351351325006039668889862280 cert216 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 78678099427464311270797521178903574421407027052011862122117351351325006039668889862280 12755999590299040874661131804651424520516505220263107808712850869171167239829217636019601409 78678099427464311270797521178903574421407027052011862122117351351325006074853261951112 ⟨45, of_decide_eq_true rfl⟩ cert217 cert392 (by decide +kernel) checked217 checked392
/-- The coverage subtree at node 393; `checked393` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert393 : Certificate 303 598 1651 := (.reject ⟨113, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked393 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869172376165648797080822218753 78678099427464311270797521178903574421407027052011862122117350142399186425039715156104 cert393 = true := by
  decide +kernel
/-- The coverage subtree at node 215; `checked215` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert215 : Certificate 303 598 1651 := .split ⟨80, of_decide_eq_true rfl⟩ cert216 cert393
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked215 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 78678099427464311270797521178903574421407027052011862122117350142399186425039715156104 cert215 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 78678099427464311270797521178903574421407027052011862122117350142399186425039715156104 12755999590299040874661131804651424520516505220263107808712850869172376165648797080822218753 78678099427464311270797521178903574421407027052011862122117351351325006039668889862280 ⟨80, of_decide_eq_true rfl⟩ cert216 cert393 (by decide +kernel) checked216 checked393
/-- The coverage subtree at node 394; `checked394` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert394 : Certificate 303 598 1651 := (.reject ⟨104, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked394 : Certificate.checkMask projection candidates clauses 12755999590300893548088928863778201656276644226788760128467501118195798561173309061721751553 78678097574790883473738394401767814282400501399692107471868325511077842298429640917128 cert394 = true := by
  decide +kernel
/-- The coverage subtree at node 214; `checked214` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert214 : Certificate 303 598 1651 := .split ⟨260, of_decide_eq_true rfl⟩ cert215 cert394
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked214 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 78678097574790883473738394401767814282400501399692107471868325511077842298429640917128 cert214 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 78678097574790883473738394401767814282400501399692107471868325511077842298429640917128 12755999590300893548088928863778201656276644226788760128467501118195798561173309061721751553 78678099427464311270797521178903574421407027052011862122117350142399186425039715156104 ⟨260, of_decide_eq_true rfl⟩ cert215 cert394 (by decide +kernel) checked215 checked394
/-- The coverage subtree at node 395; `checked395` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert395 : Certificate 303 598 1651 := (.split ⟨86, of_decide_eq_true rfl⟩
(.reject ⟨136, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.reject ⟨137, of_decide_eq_true rfl⟩)
(.split ⟨57, of_decide_eq_true rfl⟩
(.reject ⟨431, of_decide_eq_true rfl⟩)
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨189, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨434, of_decide_eq_true rfl⟩)
(.split ⟨219, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.reject ⟨440, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.reject ⟨252, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨153, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨60, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨93, of_decide_eq_true rfl⟩)
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨92, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨94, of_decide_eq_true rfl⟩)
(.split ⟨296, of_decide_eq_true rfl⟩
(.reject ⟨148, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨202, of_decide_eq_true rfl⟩
(.reject ⟨253, of_decide_eq_true rfl⟩)
(.split ⟨229, of_decide_eq_true rfl⟩
(.reject ⟨438, of_decide_eq_true rfl⟩)
(.split ⟨287, of_decide_eq_true rfl⟩
(.reject ⟨462, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨96, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨530, of_decide_eq_true rfl⟩)
(.split ⟨230, of_decide_eq_true rfl⟩
(.reject ⟨531, of_decide_eq_true rfl⟩)
(.split ⟨80, of_decide_eq_true rfl⟩
(.reject ⟨776, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨377, of_decide_eq_true rfl⟩)
(.split ⟨226, of_decide_eq_true rfl⟩
(.reject ⟨378, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨514, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨37, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨36, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨39, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨515, of_decide_eq_true rfl⟩)
(.split ⟨290, of_decide_eq_true rfl⟩
(.reject ⟨518, of_decide_eq_true rfl⟩)
(.split ⟨297, of_decide_eq_true rfl⟩
(.reject ⟨519, of_decide_eq_true rfl⟩)
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨521, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨778, of_decide_eq_true rfl⟩)
(.split ⟨200, of_decide_eq_true rfl⟩
(.reject ⟨590, of_decide_eq_true rfl⟩)
(.split ⟨199, of_decide_eq_true rfl⟩
(.reject ⟨199, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.reject ⟨594, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨694, of_decide_eq_true rfl⟩)
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨585, of_decide_eq_true rfl⟩)
(.split ⟨130, of_decide_eq_true rfl⟩
(.reject ⟨589, of_decide_eq_true rfl⟩)
(.split ⟨255, of_decide_eq_true rfl⟩
(.reject ⟨678, of_decide_eq_true rfl⟩)
(.split ⟨163, of_decide_eq_true rfl⟩
(.reject ⟨779, of_decide_eq_true rfl⟩)
(.split ⟨222, of_decide_eq_true rfl⟩
(.reject ⟨695, of_decide_eq_true rfl⟩)
(.split ⟨169, of_decide_eq_true rfl⟩
(.reject ⟨748, of_decide_eq_true rfl⟩)
(.split ⟨180, of_decide_eq_true rfl⟩
(.reject ⟨780, of_decide_eq_true rfl⟩)
(.split ⟨204, of_decide_eq_true rfl⟩
(.reject ⟨783, of_decide_eq_true rfl⟩)
(.split ⟨237, of_decide_eq_true rfl⟩
(.reject ⟨785, of_decide_eq_true rfl⟩)
(.split ⟨260, of_decide_eq_true rfl⟩
(.reject ⟨786, of_decide_eq_true rfl⟩)
(.split ⟨45, of_decide_eq_true rfl⟩
(.reject ⟨789, of_decide_eq_true rfl⟩)
(.split ⟨201, of_decide_eq_true rfl⟩
(.reject ⟨200, of_decide_eq_true rfl⟩)
(.split ⟨193, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨897, of_decide_eq_true rfl⟩)
(.split ⟨231, of_decide_eq_true rfl⟩
(.reject ⟨926, of_decide_eq_true rfl⟩)
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨928, of_decide_eq_true rfl⟩)
(.split ⟨181, of_decide_eq_true rfl⟩
(.reject ⟨941, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨997, of_decide_eq_true rfl⟩)
(.split ⟨64, of_decide_eq_true rfl⟩
(.reject ⟨299, of_decide_eq_true rfl⟩)
(.split ⟨238, of_decide_eq_true rfl⟩
(.reject ⟨300, of_decide_eq_true rfl⟩)
(.split ⟨131, of_decide_eq_true rfl⟩
(.reject ⟨304, of_decide_eq_true rfl⟩)
(.split ⟨239, of_decide_eq_true rfl⟩
(.reject ⟨305, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨597, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.reject ⟨939, of_decide_eq_true rfl⟩)
(.split ⟨56, of_decide_eq_true rfl⟩
(.reject ⟨940, of_decide_eq_true rfl⟩)
(.split ⟨5, of_decide_eq_true rfl⟩
(.reject ⟨944, of_decide_eq_true rfl⟩)
(.split ⟨241, of_decide_eq_true rfl⟩
(.reject ⟨945, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨998, of_decide_eq_true rfl⟩)
(.split ⟨263, of_decide_eq_true rfl⟩
(.reject ⟨1015, of_decide_eq_true rfl⟩)
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨246, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.reject ⟨1126, of_decide_eq_true rfl⟩)
(.split ⟨228, of_decide_eq_true rfl⟩
(.reject ⟨1128, of_decide_eq_true rfl⟩)
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨299, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨95, of_decide_eq_true rfl⟩)
(.split ⟨258, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨274, of_decide_eq_true rfl⟩
(.split ⟨207, of_decide_eq_true rfl⟩
(.split ⟨244, of_decide_eq_true rfl⟩
(.split ⟨245, of_decide_eq_true rfl⟩
(.split ⟨276, of_decide_eq_true rfl⟩
(.split ⟨251, of_decide_eq_true rfl⟩
(.split ⟨281, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨151, of_decide_eq_true rfl⟩
(.accept ⟨590, of_decide_eq_true rfl⟩)
(.accept ⟨592, of_decide_eq_true rfl⟩))
(.reject ⟨1251, of_decide_eq_true rfl⟩))
(.reject ⟨1253, of_decide_eq_true rfl⟩))
(.reject ⟨1109, of_decide_eq_true rfl⟩))
(.reject ⟨1231, of_decide_eq_true rfl⟩))
(.reject ⟨1095, of_decide_eq_true rfl⟩))
(.reject ⟨1091, of_decide_eq_true rfl⟩))
(.reject ⟨142, of_decide_eq_true rfl⟩))
(.reject ⟨825, of_decide_eq_true rfl⟩))
(.reject ⟨674, of_decide_eq_true rfl⟩))
(.reject ⟨193, of_decide_eq_true rfl⟩)))
(.reject ⟨192, of_decide_eq_true rfl⟩))
(.split ⟨151, of_decide_eq_true rfl⟩
(.reject ⟨163, of_decide_eq_true rfl⟩)
(.accept ⟨594, of_decide_eq_true rfl⟩)))
(.reject ⟨68, of_decide_eq_true rfl⟩))
(.reject ⟨1300, of_decide_eq_true rfl⟩))))
(.reject ⟨1099, of_decide_eq_true rfl⟩))
(.reject ⟨1035, of_decide_eq_true rfl⟩))))))))))))))))))
(.reject ⟨859, of_decide_eq_true rfl⟩)))))))))))))))))))))))))))))))))))
(.reject ⟨474, of_decide_eq_true rfl⟩))
(.reject ⟨467, of_decide_eq_true rfl⟩))
(.reject ⟨471, of_decide_eq_true rfl⟩)))))
(.reject ⟨235, of_decide_eq_true rfl⟩)))))))))))
(.reject ⟨437, of_decide_eq_true rfl⟩)))
(.reject ⟨425, of_decide_eq_true rfl⟩)))
(.reject ⟨25, of_decide_eq_true rfl⟩)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked395 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424521282752990696052237892024382746321831638552012739313665 78678097574790883473738394401767048034630068455262928298354750356486032928868549116040 cert395 = true := by
  decide +kernel
/-- The coverage subtree at node 213; `checked213` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert213 : Certificate 303 598 1651 := .split ⟨179, of_decide_eq_true rfl⟩ cert214 cert395
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked213 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 78678097574790883473738394401767048034630068455262928298354750356486032928868549116040 cert213 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 78678097574790883473738394401767048034630068455262928298354750356486032928868549116040 12755999590299040874661131804651424521282752990696052237892024382746321831638552012739313665 78678097574790883473738394401767814282400501399692107471868325511077842298429640917128 ⟨179, of_decide_eq_true rfl⟩ cert214 cert395 (by decide +kernel) checked214 checked395
/-- The coverage subtree at node 396; `checked396` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert396 : Certificate 303 598 1651 := (.reject ⟨1261, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked396 : Certificate.checkMask projection candidates clauses 12756061755703592097991401227432442873121517777281957477177530927168278884766309018319454209 16512693023567553204315613383414443022073049605594463618296753244841095802301877174408 cert396 = true := by
  decide +kernel
/-- The coverage subtree at node 212; `checked212` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert212 : Certificate 303 598 1651 := .split ⟨285, of_decide_eq_true rfl⟩ cert213 cert396
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked212 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 16512693023567553204315613383414443022073049605594463618296753244841095802301877174408 cert212 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 16512693023567553204315613383414443022073049605594463618296753244841095802301877174408 12756061755703592097991401227432442873121517777281957477177530927168278884766309018319454209 78678097574790883473738394401767048034630068455262928298354750356486032928868549116040 ⟨285, of_decide_eq_true rfl⟩ cert213 cert396 (by decide +kernel) checked213 checked396
/-- The coverage subtree at node 397; `checked397` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert397 : Certificate 303 598 1651 := (.reject ⟨815, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked397 : Certificate.checkMask projection candidates clauses 12756015131650178680493699160346679108667758359517820225829020883670445151063464093315497985 971341885761720636959918128826291768933794893177347448282253966929861520660209189000 cert397 = true := by
  decide +kernel
/-- The coverage subtree at node 211; `checked211` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert211 : Certificate 303 598 1651 := .split ⟨283, of_decide_eq_true rfl⟩ cert212 cert397
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked211 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 971341885761720636959918128826291768933794893177347448282253966929861520660209189000 cert211 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 971341885761720636959918128826291768933794893177347448282253966929861520660209189000 12756015131650178680493699160346679108667758359517820225829020883670445151063464093315497985 16512693023567553204315613383414443022073049605594463618296753244841095802301877174408 ⟨283, of_decide_eq_true rfl⟩ cert212 cert397 (by decide +kernel) checked212 checked397
/-- The coverage subtree at node 398; `checked398` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert398 : Certificate 303 598 1651 := (.reject ⟨1070, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked398 : Certificate.checkMask projection candidates clauses 12755999590299040881728520063764961838849695223234781872022786456673643072315607256817991681 971341885754653248700804591507958578930823219114037512694751491097375095855038709896 cert398 = true := by
  decide +kernel
/-- The coverage subtree at node 210; `checked210` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert210 : Certificate 303 598 1651 := .split ⟨242, of_decide_eq_true rfl⟩ cert211 cert398
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked210 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 971341885754653248700804591507958578930823219114037512694751491097375095855038709896 cert210 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 971341885754653248700804591507958578930823219114037512694751491097375095855038709896 12755999590299040881728520063764961838849695223234781872022786456673643072315607256817991681 971341885761720636959918128826291768933794893177347448282253966929861520660209189000 ⟨242, of_decide_eq_true rfl⟩ cert211 cert398 (by decide +kernel) checked211 checked398
/-- The coverage subtree at node 399; `checked399` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert399 : Certificate 303 598 1651 := (.reject ⟨1058, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked399 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425749030815983267161324012332459740948530332270482645437906945 971341885754598034730030266997659100883925002910417903822974128004933795661248315528 cert399 = true := by
  decide +kernel
/-- The coverage subtree at node 209; `checked209` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert209 : Certificate 303 598 1651 := .split ⟨235, of_decide_eq_true rfl⟩ cert210 cert399
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked209 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 971341885754598034730030266997659100883925002910417903822974128004933795661248315528 cert209 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 971341885754598034730030266997659100883925002910417903822974128004933795661248315528 12755999590299040874716345775425749030815983267161324012332459740948530332270482645437906945 971341885754653248700804591507958578930823219114037512694751491097375095855038709896 ⟨235, of_decide_eq_true rfl⟩ cert210 cert399 (by decide +kernel) checked210 checked399
/-- The coverage subtree at node 400; `checked400` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert400 : Certificate 303 598 1651 := (.reject ⟨933, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked400 : Certificate.checkMask projection candidates clauses 12755999590299040874661131817815460979086153557502861269171654909033054164897821358436384769 971341885754598034716866230539089452546685249449959099783112241079865156754459443336 cert400 = true := by
  decide +kernel
/-- The coverage subtree at node 208; `checked208` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert208 : Certificate 303 598 1651 := .split ⟨213, of_decide_eq_true rfl⟩ cert209 cert400
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked208 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 971341885754598034716866230539089452546685249449959099783112241079865156754459443336 cert208 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 971341885754598034716866230539089452546685249449959099783112241079865156754459443336 12755999590299040874661131817815460979086153557502861269171654909033054164897821358436384769 971341885754598034730030266997659100883925002910417903822974128004933795661248315528 ⟨213, of_decide_eq_true rfl⟩ cert209 cert400 (by decide +kernel) checked209 checked400
/-- The coverage subtree at node 401; `checked401` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert401 : Certificate 303 598 1651 := (.reject ⟨929, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked401 : Certificate.checkMask projection candidates clauses 12755999590299040874661131811233442749801329388882984538942252889102110702363501905041948673 971341885754598034710284212309804628378065372719729697763181297617330837301065007240 cert401 = true := by
  decide +kernel
/-- The coverage subtree at node 207; `checked207` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert207 : Certificate 303 598 1651 := .split ⟨212, of_decide_eq_true rfl⟩ cert208 cert401
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked207 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 971341885754598034710284212309804628378065372719729697763181297617330837301065007240 cert207 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 971341885754598034710284212309804628378065372719729697763181297617330837301065007240 12755999590299040874661131811233442749801329388882984538942252889102110702363501905041948673 971341885754598034716866230539089452546685249449959099783112241079865156754459443336 ⟨212, of_decide_eq_true rfl⟩ cert208 cert401 (by decide +kernel) checked208 checked401
/-- The coverage subtree at node 402; `checked402` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert402 : Certificate 303 598 1651 := (.reject ⟨459, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked402 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850870409107279114562726546636801 971341885754598034710284212309804628378065372719729697761943357578045457026165883016 cert402 = true := by
  decide +kernel
/-- The coverage subtree at node 206; `checked206` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert206 : Certificate 303 598 1651 := .split ⟨90, of_decide_eq_true rfl⟩ cert207 cert402
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked206 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 971341885754598034710284212309804628378065372719729697761943357578045457026165883016 cert206 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 971341885754598034710284212309804628378065372719729697761943357578045457026165883016 12755999590299040874661131804651424520516505220263107808712850870409107279114562726546636801 971341885754598034710284212309804628378065372719729697763181297617330837301065007240 ⟨90, of_decide_eq_true rfl⟩ cert207 cert402 (by decide +kernel) checked207 checked402
/-- The coverage subtree at node 403; `checked403` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert403 : Certificate 303 598 1651 := (.reject ⟨47, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked403 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647545345 971341885754598034710284212309804628378065372719729697761943357578045457026165850248 cert403 = true := by
  decide +kernel
/-- The coverage subtree at node 205; `checked205` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert205 : Certificate 303 598 1651 := .split ⟨15, of_decide_eq_true rfl⟩ cert206 cert403
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked205 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 971341885754598034710284212309804628378065372719729697761943357578045457026165850248 cert205 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 971341885754598034710284212309804628378065372719729697761943357578045457026165850248 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647545345 971341885754598034710284212309804628378065372719729697761943357578045457026165883016 ⟨15, of_decide_eq_true rfl⟩ cert206 cert403 (by decide +kernel) checked206 checked403
/-- The coverage subtree at node 404; `checked404` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert404 : Certificate 303 598 1651 := (.reject ⟨888, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked404 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651826255027569967831993299235936159821797790577628149856337921 971341885754598034710283810575293563630496487229206612471292727027297011327957024904 cert404 = true := by
  decide +kernel
/-- The coverage subtree at node 204; `checked204` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert204 : Certificate 303 598 1651 := .split ⟨198, of_decide_eq_true rfl⟩ cert205 cert404
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked204 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 971341885754598034710283810575293563630496487229206612471292727027297011327957024904 cert204 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 971341885754598034710283810575293563630496487229206612471292727027297011327957024904 12755999590299040874661131804651826255027569967831993299235936159821797790577628149856337921 971341885754598034710284212309804628378065372719729697761943357578045457026165850248 ⟨198, of_decide_eq_true rfl⟩ cert205 cert404 (by decide +kernel) checked205 checked404
/-- The coverage subtree at node 405; `checked405` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert405 : Certificate 303 598 1651 := (.reject ⟨339, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked405 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171242797692908365970931713 971341885754598034710283810575293563630496487229206612471292651469433285413633605768 cert405 = true := by
  decide +kernel
/-- The coverage subtree at node 203; `checked203` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert203 : Certificate 303 598 1651 := .split ⟨76, of_decide_eq_true rfl⟩ cert204 cert405
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked203 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 971341885754598034710283810575293563630496487229206612471292651469433285413633605768 cert203 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 971341885754598034710283810575293563630496487229206612471292651469433285413633605768 12755999590299040874661131804651424520516505220263107808712850869171242797692908365970931713 971341885754598034710283810575293563630496487229206612471292727027297011327957024904 ⟨76, of_decide_eq_true rfl⟩ cert204 cert405 (by decide +kernel) checked204 checked405
/-- The coverage subtree at node 406; `checked406` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert406 : Certificate 303 598 1651 := (.reject ⟨556, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked406 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107809377464867063625176281085981787684865 971341885754598034710283810575293563630496487228541998473400193532981381883493433480 cert406 = true := by
  decide +kernel
/-- The coverage subtree at node 202; `checked202` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert202 : Certificate 303 598 1651 := .split ⟨119, of_decide_eq_true rfl⟩ cert203 cert406
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked202 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 971341885754598034710283810575293563630496487228541998473400193532981381883493433480 cert202 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 971341885754598034710283810575293563630496487228541998473400193532981381883493433480 12755999590299040874661131804651424520516505220263107809377464867063625176281085981787684865 971341885754598034710283810575293563630496487229206612471292651469433285413633605768 ⟨119, of_decide_eq_true rfl⟩ cert203 cert406 (by decide +kernel) checked203 checked406
/-- The coverage subtree at node 407; `checked407` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert407 : Certificate 303 598 1651 := (.reject ⟨528, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked407 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712931998809581846510878240652656641 971341885754598034710283810575293563630496487228541917343761778926299686094488289416 cert407 = true := by
  decide +kernel
/-- The coverage subtree at node 201; `checked201` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert201 : Certificate 303 598 1651 := .split ⟨106, of_decide_eq_true rfl⟩ cert202 cert407
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked201 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 971341885754598034710283810575293563630496487228541917343761778926299686094488289416 cert201 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 971341885754598034710283810575293563630496487228541917343761778926299686094488289416 12755999590299040874661131804651424520516505220263107808712931998809581846510878240652656641 971341885754598034710283810575293563630496487228541998473400193532981381883493433480 ⟨106, of_decide_eq_true rfl⟩ cert202 cert407 (by decide +kernel) checked202 checked407
/-- The coverage subtree at node 408; `checked408` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert408 : Certificate 303 598 1651 := (.reject ⟨242, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked408 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239838189650902253569 971341885754598034710283810575293563630496487228541917343761778926290678895233548424 cert408 = true := by
  decide +kernel
/-- The coverage subtree at node 200; `checked200` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert200 : Certificate 303 598 1651 := .split ⟨53, of_decide_eq_true rfl⟩ cert201 cert408
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked200 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 971341885754598034710283810575293563630496487228541917343761778926290678895233548424 cert200 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 971341885754598034710283810575293563630496487228541917343761778926290678895233548424 12755999590299040874661131804651424520516505220263107808712850869171167239838189650902253569 971341885754598034710283810575293563630496487228541917343761778926299686094488289416 ⟨53, of_decide_eq_true rfl⟩ cert201 cert408 (by decide +kernel) checked201 checked408
/-- The coverage subtree at node 409; `checked409` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert409 : Certificate 303 598 1651 := (.reject ⟨240, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked409 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239833686051274883073 971341885754598034710283810575293563630496487228541917343761778926286175295606177928 cert409 = true := by
  decide +kernel
/-- The coverage subtree at node 199; `checked199` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert199 : Certificate 303 598 1651 := .split ⟨52, of_decide_eq_true rfl⟩ cert200 cert409
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked199 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 971341885754598034710283810575293563630496487228541917343761778926286175295606177928 cert199 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 971341885754598034710283810575293563630496487228541917343761778926286175295606177928 12755999590299040874661131804651424520516505220263107808712850869171167239833686051274883073 971341885754598034710283810575293563630496487228541917343761778926290678895233548424 ⟨52, of_decide_eq_true rfl⟩ cert200 cert409 (by decide +kernel) checked200 checked409
/-- The coverage subtree at node 410; `checked410` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert410 : Certificate 303 598 1651 := (.reject ⟨1, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked410 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512585 971341885754598034710283810575293563630496487228541917343761778926286175295606177920 cert410 = true := by
  decide +kernel
/-- The coverage subtree at node 198; `checked198` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert198 : Certificate 303 598 1651 := .split ⟨3, of_decide_eq_true rfl⟩ cert199 cert410
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked198 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 971341885754598034710283810575293563630496487228541917343761778926286175295606177920 cert198 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 971341885754598034710283810575293563630496487228541917343761778926286175295606177920 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512585 971341885754598034710283810575293563630496487228541917343761778926286175295606177928 ⟨3, of_decide_eq_true rfl⟩ cert199 cert410 (by decide +kernel) checked199 checked410
/-- The coverage subtree at node 414; `checked414` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert414 : Certificate 303 598 1651 := (.reject ⟨115, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked414 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239830308351554355201 971341885754653249523556468434050535260738924901524984766699905223119239623977550208 cert414 = true := by
  decide +kernel
/-- The coverage subtree at node 416; `checked416` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert416 : Certificate 303 598 1651 := (.reject ⟨197, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked416 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425749030815983267161324012332459740948530332271608545344749569 971341885754598035552782143923751057213840708697905375894922542130682443029814526336 cert416 = true := by
  decide +kernel
/-- The coverage subtree at node 418; `checked418` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert418 : Certificate 303 598 1651 := (.reject ⟨215, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked418 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425749030815983267161324012332459740948530332276112144972120065 971341885754598035552782145493026491060510899656852731696839146156266800546195784064 cert418 = true := by
  decide +kernel
/-- The coverage subtree at node 481; `checked481` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert481 : Certificate 303 598 1651 := (.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨58, of_decide_eq_true rfl⟩
(.reject ⟨839, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨230, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨202, of_decide_eq_true rfl⟩
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨263, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨836, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨37, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨36, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨39, of_decide_eq_true rfl⟩)
(.split ⟨232, of_decide_eq_true rfl⟩
(.reject ⟨837, of_decide_eq_true rfl⟩)
(.split ⟨231, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨1041, of_decide_eq_true rfl⟩)
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨213, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1218, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1219, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨1220, of_decide_eq_true rfl⟩)
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨476, of_decide_eq_true rfl⟩)
(.split ⟨225, of_decide_eq_true rfl⟩
(.reject ⟨1221, of_decide_eq_true rfl⟩)
(.split ⟨271, of_decide_eq_true rfl⟩
(.reject ⟨1223, of_decide_eq_true rfl⟩)
(.split ⟨272, of_decide_eq_true rfl⟩
(.reject ⟨1224, of_decide_eq_true rfl⟩)
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨277, of_decide_eq_true rfl⟩
(.reject ⟨1225, of_decide_eq_true rfl⟩)
(.split ⟨168, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨152, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨171, of_decide_eq_true rfl⟩
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨198, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨242, of_decide_eq_true rfl⟩
(.split ⟨283, of_decide_eq_true rfl⟩
(.split ⟨297, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨296, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨1, of_decide_eq_true rfl⟩)
(.accept ⟨7, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨43, of_decide_eq_true rfl⟩)
(.reject ⟨237, of_decide_eq_true rfl⟩)))
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨1283, of_decide_eq_true rfl⟩)
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨92, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨109, of_decide_eq_true rfl⟩)
(.accept ⟨115, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨146, of_decide_eq_true rfl⟩)
(.reject ⟨237, of_decide_eq_true rfl⟩))))))
(.reject ⟨68, of_decide_eq_true rfl⟩))
(.reject ⟨1300, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨471, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.reject ⟨819, of_decide_eq_true rfl⟩)
(.split ⟨296, of_decide_eq_true rfl⟩
(.accept ⟨9, of_decide_eq_true rfl⟩)
(.accept ⟨117, of_decide_eq_true rfl⟩)))
(.reject ⟨237, of_decide_eq_true rfl⟩))))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨296, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨4, of_decide_eq_true rfl⟩)
(.accept ⟨46, of_decide_eq_true rfl⟩))
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨1283, of_decide_eq_true rfl⟩)
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨92, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨112, of_decide_eq_true rfl⟩)
(.accept ⟨149, of_decide_eq_true rfl⟩)))))
(.reject ⟨68, of_decide_eq_true rfl⟩))
(.reject ⟨1300, of_decide_eq_true rfl⟩))
(.reject ⟨471, of_decide_eq_true rfl⟩))
(.reject ⟨236, of_decide_eq_true rfl⟩))))
(.reject ⟨1285, of_decide_eq_true rfl⟩))
(.reject ⟨815, of_decide_eq_true rfl⟩))
(.reject ⟨1074, of_decide_eq_true rfl⟩))
(.reject ⟨459, of_decide_eq_true rfl⟩))
(.reject ⟨47, of_decide_eq_true rfl⟩))
(.reject ⟨1227, of_decide_eq_true rfl⟩))
(.reject ⟨729, of_decide_eq_true rfl⟩))
(.reject ⟨761, of_decide_eq_true rfl⟩))
(.reject ⟨735, of_decide_eq_true rfl⟩))
(.reject ⟨710, of_decide_eq_true rfl⟩))
(.reject ⟨684, of_decide_eq_true rfl⟩))
(.reject ⟨1226, of_decide_eq_true rfl⟩)))
(.reject ⟨931, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨934, of_decide_eq_true rfl⟩))
(.reject ⟨242, of_decide_eq_true rfl⟩))
(.reject ⟨2, of_decide_eq_true rfl⟩))
(.reject ⟨1217, of_decide_eq_true rfl⟩))
(.reject ⟨814, of_decide_eq_true rfl⟩)))
(.reject ⟨926, of_decide_eq_true rfl⟩))
(.reject ⟨1038, of_decide_eq_true rfl⟩))))))))
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨297, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨296, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨14, of_decide_eq_true rfl⟩)
(.accept ⟨23, of_decide_eq_true rfl⟩))
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨49, of_decide_eq_true rfl⟩)
(.accept ⟨55, of_decide_eq_true rfl⟩)))
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨1283, of_decide_eq_true rfl⟩)
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨92, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨122, of_decide_eq_true rfl⟩)
(.accept ⟨131, of_decide_eq_true rfl⟩))
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨152, of_decide_eq_true rfl⟩)
(.accept ⟨158, of_decide_eq_true rfl⟩))))))
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.split ⟨296, of_decide_eq_true rfl⟩
(.accept ⟨20, of_decide_eq_true rfl⟩)
(.accept ⟨128, of_decide_eq_true rfl⟩))
(.reject ⟨238, of_decide_eq_true rfl⟩))
(.reject ⟨237, of_decide_eq_true rfl⟩)))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨296, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨17, of_decide_eq_true rfl⟩)
(.accept ⟨27, of_decide_eq_true rfl⟩))
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨52, of_decide_eq_true rfl⟩)
(.accept ⟨59, of_decide_eq_true rfl⟩)))
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨1283, of_decide_eq_true rfl⟩)
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨92, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨125, of_decide_eq_true rfl⟩)
(.accept ⟨134, of_decide_eq_true rfl⟩))
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨155, of_decide_eq_true rfl⟩)
(.accept ⟨161, of_decide_eq_true rfl⟩))))))
(.reject ⟨236, of_decide_eq_true rfl⟩))))
(.reject ⟨1285, of_decide_eq_true rfl⟩))
(.split ⟨231, of_decide_eq_true rfl⟩
(.reject ⟨926, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨928, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨296, of_decide_eq_true rfl⟩
(.accept ⟨31, of_decide_eq_true rfl⟩)
(.accept ⟨137, of_decide_eq_true rfl⟩))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨296, of_decide_eq_true rfl⟩
(.accept ⟨35, of_decide_eq_true rfl⟩)
(.accept ⟨140, of_decide_eq_true rfl⟩)))))
(.reject ⟨927, of_decide_eq_true rfl⟩))
(.reject ⟨238, of_decide_eq_true rfl⟩))))
(.reject ⟨68, of_decide_eq_true rfl⟩))
(.reject ⟨1300, of_decide_eq_true rfl⟩))
(.reject ⟨1040, of_decide_eq_true rfl⟩))
(.reject ⟨472, of_decide_eq_true rfl⟩)))
(.reject ⟨1162, of_decide_eq_true rfl⟩))
(.reject ⟨1267, of_decide_eq_true rfl⟩))
(.reject ⟨910, of_decide_eq_true rfl⟩))
(.reject ⟨462, of_decide_eq_true rfl⟩))
(.reject ⟨1264, of_decide_eq_true rfl⟩))
(.reject ⟨440, of_decide_eq_true rfl⟩))
(.reject ⟨252, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.split ⟨231, of_decide_eq_true rfl⟩
(.reject ⟨1031, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1032, of_decide_eq_true rfl⟩)
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨1034, of_decide_eq_true rfl⟩)
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨837, of_decide_eq_true rfl⟩)
(.split ⟨296, of_decide_eq_true rfl⟩
(.split ⟨297, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨63, of_decide_eq_true rfl⟩)
(.reject ⟨927, of_decide_eq_true rfl⟩))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨440, of_decide_eq_true rfl⟩))
(.reject ⟨252, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨150, of_decide_eq_true rfl⟩))
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨530, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.accept ⟨67, of_decide_eq_true rfl⟩)
(.reject ⟨440, of_decide_eq_true rfl⟩))
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨202, of_decide_eq_true rfl⟩
(.reject ⟨253, of_decide_eq_true rfl⟩)
(.split ⟨287, of_decide_eq_true rfl⟩
(.reject ⟨462, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨1263, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨37, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨36, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨39, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.accept ⟨69, of_decide_eq_true rfl⟩)
(.accept ⟨71, of_decide_eq_true rfl⟩)))))))))))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨593, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.accept ⟨78, of_decide_eq_true rfl⟩)
(.accept ⟨89, of_decide_eq_true rfl⟩))
(.reject ⟨440, of_decide_eq_true rfl⟩))
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨202, of_decide_eq_true rfl⟩
(.reject ⟨253, of_decide_eq_true rfl⟩)
(.split ⟨287, of_decide_eq_true rfl⟩
(.reject ⟨462, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨1263, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨37, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨36, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨39, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.accept ⟨80, of_decide_eq_true rfl⟩)
(.accept ⟨82, of_decide_eq_true rfl⟩))
(.split ⟨126, of_decide_eq_true rfl⟩
(.reject ⟨594, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.accept ⟨91, of_decide_eq_true rfl⟩)
(.accept ⟨93, of_decide_eq_true rfl⟩)))))))))))))))))
(.reject ⟨68, of_decide_eq_true rfl⟩))
(.reject ⟨1300, of_decide_eq_true rfl⟩))
(.reject ⟨1284, of_decide_eq_true rfl⟩))
(.reject ⟨1201, of_decide_eq_true rfl⟩)))
(.reject ⟨1035, of_decide_eq_true rfl⟩))))
(.reject ⟨471, of_decide_eq_true rfl⟩))
(.reject ⟨238, of_decide_eq_true rfl⟩))))
(.reject ⟨431, of_decide_eq_true rfl⟩))
(.reject ⟨313, of_decide_eq_true rfl⟩))
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨189, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨202, of_decide_eq_true rfl⟩
(.split ⟨297, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨230, of_decide_eq_true rfl⟩
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨263, of_decide_eq_true rfl⟩
(.split ⟨296, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨149, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.accept ⟨99, of_decide_eq_true rfl⟩)
(.reject ⟨434, of_decide_eq_true rfl⟩))
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.accept ⟨103, of_decide_eq_true rfl⟩)
(.accept ⟨105, of_decide_eq_true rfl⟩))
(.reject ⟨1040, of_decide_eq_true rfl⟩)))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.reject ⟨236, of_decide_eq_true rfl⟩))
(.reject ⟨167, of_decide_eq_true rfl⟩))
(.reject ⟨152, of_decide_eq_true rfl⟩)))
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨1283, of_decide_eq_true rfl⟩)
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨92, of_decide_eq_true rfl⟩)
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨836, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨37, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨36, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨39, of_decide_eq_true rfl⟩)
(.split ⟨232, of_decide_eq_true rfl⟩
(.reject ⟨837, of_decide_eq_true rfl⟩)
(.split ⟨231, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨1041, of_decide_eq_true rfl⟩)
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨213, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1218, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1219, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨1220, of_decide_eq_true rfl⟩)
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨476, of_decide_eq_true rfl⟩)
(.split ⟨225, of_decide_eq_true rfl⟩
(.reject ⟨1221, of_decide_eq_true rfl⟩)
(.split ⟨271, of_decide_eq_true rfl⟩
(.reject ⟨1223, of_decide_eq_true rfl⟩)
(.split ⟨272, of_decide_eq_true rfl⟩
(.reject ⟨1224, of_decide_eq_true rfl⟩)
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨277, of_decide_eq_true rfl⟩
(.reject ⟨1225, of_decide_eq_true rfl⟩)
(.split ⟨168, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨152, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨171, of_decide_eq_true rfl⟩
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨198, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨242, of_decide_eq_true rfl⟩
(.split ⟨283, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨164, of_decide_eq_true rfl⟩)
(.accept ⟨170, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨189, of_decide_eq_true rfl⟩)
(.reject ⟨237, of_decide_eq_true rfl⟩)))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨167, of_decide_eq_true rfl⟩)
(.accept ⟨192, of_decide_eq_true rfl⟩))
(.reject ⟨236, of_decide_eq_true rfl⟩))))
(.reject ⟨815, of_decide_eq_true rfl⟩))
(.reject ⟨1074, of_decide_eq_true rfl⟩))
(.reject ⟨459, of_decide_eq_true rfl⟩))
(.reject ⟨47, of_decide_eq_true rfl⟩))
(.reject ⟨1227, of_decide_eq_true rfl⟩))
(.reject ⟨729, of_decide_eq_true rfl⟩))
(.reject ⟨761, of_decide_eq_true rfl⟩))
(.reject ⟨735, of_decide_eq_true rfl⟩))
(.reject ⟨710, of_decide_eq_true rfl⟩))
(.reject ⟨684, of_decide_eq_true rfl⟩))
(.reject ⟨1226, of_decide_eq_true rfl⟩)))
(.reject ⟨931, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨934, of_decide_eq_true rfl⟩))
(.reject ⟨242, of_decide_eq_true rfl⟩))
(.reject ⟨2, of_decide_eq_true rfl⟩))
(.reject ⟨1217, of_decide_eq_true rfl⟩))
(.reject ⟨814, of_decide_eq_true rfl⟩)))
(.reject ⟨1038, of_decide_eq_true rfl⟩))))))))
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨174, of_decide_eq_true rfl⟩)
(.accept ⟨183, of_decide_eq_true rfl⟩))
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨195, of_decide_eq_true rfl⟩)
(.accept ⟨201, of_decide_eq_true rfl⟩)))
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨180, of_decide_eq_true rfl⟩)
(.reject ⟨238, of_decide_eq_true rfl⟩))
(.reject ⟨237, of_decide_eq_true rfl⟩)))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨177, of_decide_eq_true rfl⟩)
(.accept ⟨186, of_decide_eq_true rfl⟩))
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨198, of_decide_eq_true rfl⟩)
(.accept ⟨204, of_decide_eq_true rfl⟩)))
(.reject ⟨236, of_decide_eq_true rfl⟩))))
(.reject ⟨1040, of_decide_eq_true rfl⟩)))))
(.reject ⟨438, of_decide_eq_true rfl⟩)))
(.reject ⟨1162, of_decide_eq_true rfl⟩))
(.reject ⟨1267, of_decide_eq_true rfl⟩))
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.reject ⟨1031, of_decide_eq_true rfl⟩)
(.split ⟨296, of_decide_eq_true rfl⟩
(.reject ⟨167, of_decide_eq_true rfl⟩)
(.reject ⟨1201, of_decide_eq_true rfl⟩)))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.reject ⟨150, of_decide_eq_true rfl⟩)))
(.reject ⟨68, of_decide_eq_true rfl⟩))
(.reject ⟨1300, of_decide_eq_true rfl⟩))
(.reject ⟨1285, of_decide_eq_true rfl⟩))
(.reject ⟨910, of_decide_eq_true rfl⟩))
(.reject ⟨462, of_decide_eq_true rfl⟩))
(.reject ⟨1264, of_decide_eq_true rfl⟩))
(.reject ⟨439, of_decide_eq_true rfl⟩))
(.reject ⟨252, of_decide_eq_true rfl⟩))
(.reject ⟨190, of_decide_eq_true rfl⟩)))
(.reject ⟨164, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.reject ⟨153, of_decide_eq_true rfl⟩)))
(.reject ⟨97, of_decide_eq_true rfl⟩))
(.reject ⟨90, of_decide_eq_true rfl⟩))
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨60, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨93, of_decide_eq_true rfl⟩)
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨92, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨94, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨95, of_decide_eq_true rfl⟩)
(.split ⟨296, of_decide_eq_true rfl⟩
(.reject ⟨148, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨202, of_decide_eq_true rfl⟩
(.split ⟨230, of_decide_eq_true rfl⟩
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨263, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨297, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨836, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨37, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨36, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨39, of_decide_eq_true rfl⟩)
(.split ⟨232, of_decide_eq_true rfl⟩
(.reject ⟨837, of_decide_eq_true rfl⟩)
(.split ⟨231, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨1041, of_decide_eq_true rfl⟩)
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨213, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1218, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1219, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨1220, of_decide_eq_true rfl⟩)
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨476, of_decide_eq_true rfl⟩)
(.split ⟨225, of_decide_eq_true rfl⟩
(.reject ⟨1221, of_decide_eq_true rfl⟩)
(.split ⟨271, of_decide_eq_true rfl⟩
(.reject ⟨1223, of_decide_eq_true rfl⟩)
(.split ⟨272, of_decide_eq_true rfl⟩
(.reject ⟨1224, of_decide_eq_true rfl⟩)
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨277, of_decide_eq_true rfl⟩
(.reject ⟨1225, of_decide_eq_true rfl⟩)
(.split ⟨168, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨152, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨171, of_decide_eq_true rfl⟩
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨198, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨242, of_decide_eq_true rfl⟩
(.split ⟨283, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨277, of_decide_eq_true rfl⟩)
(.accept ⟨309, of_decide_eq_true rfl⟩))
(.reject ⟨313, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨189, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨395, of_decide_eq_true rfl⟩)
(.accept ⟨419, of_decide_eq_true rfl⟩))))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨280, of_decide_eq_true rfl⟩)
(.accept ⟨312, of_decide_eq_true rfl⟩))
(.reject ⟨313, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨189, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨398, of_decide_eq_true rfl⟩)
(.accept ⟨422, of_decide_eq_true rfl⟩))))))
(.reject ⟨815, of_decide_eq_true rfl⟩))
(.reject ⟨1074, of_decide_eq_true rfl⟩))
(.reject ⟨459, of_decide_eq_true rfl⟩))
(.reject ⟨47, of_decide_eq_true rfl⟩))
(.reject ⟨1227, of_decide_eq_true rfl⟩))
(.reject ⟨729, of_decide_eq_true rfl⟩))
(.reject ⟨761, of_decide_eq_true rfl⟩))
(.reject ⟨735, of_decide_eq_true rfl⟩))
(.reject ⟨710, of_decide_eq_true rfl⟩))
(.reject ⟨684, of_decide_eq_true rfl⟩))
(.reject ⟨1226, of_decide_eq_true rfl⟩)))
(.reject ⟨931, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨934, of_decide_eq_true rfl⟩))
(.reject ⟨242, of_decide_eq_true rfl⟩))
(.reject ⟨2, of_decide_eq_true rfl⟩))
(.reject ⟨1217, of_decide_eq_true rfl⟩))
(.reject ⟨814, of_decide_eq_true rfl⟩)))
(.reject ⟨1038, of_decide_eq_true rfl⟩))))))))
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨283, of_decide_eq_true rfl⟩)
(.accept ⟨289, of_decide_eq_true rfl⟩))
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨315, of_decide_eq_true rfl⟩)
(.accept ⟨321, of_decide_eq_true rfl⟩)))
(.reject ⟨313, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨189, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨401, of_decide_eq_true rfl⟩)
(.accept ⟨407, of_decide_eq_true rfl⟩))
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨425, of_decide_eq_true rfl⟩)
(.accept ⟨431, of_decide_eq_true rfl⟩)))))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨286, of_decide_eq_true rfl⟩)
(.accept ⟨293, of_decide_eq_true rfl⟩))
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨318, of_decide_eq_true rfl⟩)
(.accept ⟨325, of_decide_eq_true rfl⟩)))
(.reject ⟨313, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨189, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨404, of_decide_eq_true rfl⟩)
(.accept ⟨410, of_decide_eq_true rfl⟩))
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨428, of_decide_eq_true rfl⟩)
(.accept ⟨434, of_decide_eq_true rfl⟩)))))))
(.reject ⟨1040, of_decide_eq_true rfl⟩)))
(.reject ⟨1285, of_decide_eq_true rfl⟩))
(.split ⟨231, of_decide_eq_true rfl⟩
(.reject ⟨926, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨928, of_decide_eq_true rfl⟩)
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨1038, of_decide_eq_true rfl⟩)
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.accept ⟨297, of_decide_eq_true rfl⟩)
(.accept ⟨413, of_decide_eq_true rfl⟩))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨57, of_decide_eq_true rfl⟩
(.accept ⟨301, of_decide_eq_true rfl⟩)
(.accept ⟨416, of_decide_eq_true rfl⟩))))
(.reject ⟨1040, of_decide_eq_true rfl⟩))))
(.reject ⟨927, of_decide_eq_true rfl⟩))))
(.reject ⟨1162, of_decide_eq_true rfl⟩))
(.reject ⟨1267, of_decide_eq_true rfl⟩))
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.reject ⟨1031, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1032, of_decide_eq_true rfl⟩)
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨1034, of_decide_eq_true rfl⟩)
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨837, of_decide_eq_true rfl⟩)
(.split ⟨297, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.accept ⟨329, of_decide_eq_true rfl⟩)
(.accept ⟨437, of_decide_eq_true rfl⟩))
(.reject ⟨1284, of_decide_eq_true rfl⟩)))
(.reject ⟨1035, of_decide_eq_true rfl⟩)))
(.reject ⟨927, of_decide_eq_true rfl⟩))))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.reject ⟨150, of_decide_eq_true rfl⟩)))
(.reject ⟨910, of_decide_eq_true rfl⟩))
(.reject ⟨462, of_decide_eq_true rfl⟩))
(.reject ⟨1264, of_decide_eq_true rfl⟩))
(.reject ⟨440, of_decide_eq_true rfl⟩))
(.reject ⟨252, of_decide_eq_true rfl⟩))
(.reject ⟨154, of_decide_eq_true rfl⟩))
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨530, of_decide_eq_true rfl⟩)
(.split ⟨230, of_decide_eq_true rfl⟩
(.reject ⟨531, of_decide_eq_true rfl⟩)
(.split ⟨231, of_decide_eq_true rfl⟩
(.reject ⟨926, of_decide_eq_true rfl⟩)
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨928, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1032, of_decide_eq_true rfl⟩)
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨837, of_decide_eq_true rfl⟩)
(.split ⟨297, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.accept ⟨333, of_decide_eq_true rfl⟩)
(.reject ⟨440, of_decide_eq_true rfl⟩))
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨202, of_decide_eq_true rfl⟩
(.reject ⟨253, of_decide_eq_true rfl⟩)
(.split ⟨287, of_decide_eq_true rfl⟩
(.reject ⟨462, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨1263, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨37, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨36, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨39, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.accept ⟨335, of_decide_eq_true rfl⟩)
(.accept ⟨337, of_decide_eq_true rfl⟩)))))))))))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨593, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.accept ⟨344, of_decide_eq_true rfl⟩)
(.accept ⟨355, of_decide_eq_true rfl⟩))
(.reject ⟨440, of_decide_eq_true rfl⟩))
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨202, of_decide_eq_true rfl⟩
(.reject ⟨253, of_decide_eq_true rfl⟩)
(.split ⟨287, of_decide_eq_true rfl⟩
(.reject ⟨462, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨1263, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨37, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨36, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨39, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.accept ⟨346, of_decide_eq_true rfl⟩)
(.accept ⟨348, of_decide_eq_true rfl⟩))
(.split ⟨126, of_decide_eq_true rfl⟩
(.reject ⟨594, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.accept ⟨357, of_decide_eq_true rfl⟩)
(.accept ⟨359, of_decide_eq_true rfl⟩)))))))))))))))
(.reject ⟨313, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨189, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.accept ⟨440, of_decide_eq_true rfl⟩)
(.accept ⟨442, of_decide_eq_true rfl⟩))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨55, of_decide_eq_true rfl⟩
(.accept ⟨446, of_decide_eq_true rfl⟩)
(.accept ⟨448, of_decide_eq_true rfl⟩))))
(.reject ⟨590, of_decide_eq_true rfl⟩))
(.reject ⟨439, of_decide_eq_true rfl⟩))))
(.reject ⟨1284, of_decide_eq_true rfl⟩)))
(.reject ⟨1035, of_decide_eq_true rfl⟩))))))))
(.reject ⟨68, of_decide_eq_true rfl⟩))
(.reject ⟨1300, of_decide_eq_true rfl⟩))
(.reject ⟨471, of_decide_eq_true rfl⟩))
(.reject ⟨438, of_decide_eq_true rfl⟩))
(.reject ⟨235, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨598, of_decide_eq_true rfl⟩))
(.reject ⟨308, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked481 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524940711983726606802532410841197855544858831547255157651859398897298164456765592256992 cert481 = true := by
  decide +kernel
/-- The coverage subtree at node 482; `checked482` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert482 : Certificate 303 598 1651 := (.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨202, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.reject ⟨1023, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨189, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨1024, of_decide_eq_true rfl⟩)
(.split ⟨296, of_decide_eq_true rfl⟩
(.reject ⟨1028, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨1030, of_decide_eq_true rfl⟩)
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨92, of_decide_eq_true rfl⟩)
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨230, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨263, of_decide_eq_true rfl⟩
(.split ⟨297, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨836, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨37, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨36, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨39, of_decide_eq_true rfl⟩)
(.split ⟨232, of_decide_eq_true rfl⟩
(.reject ⟨837, of_decide_eq_true rfl⟩)
(.split ⟨231, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨1041, of_decide_eq_true rfl⟩)
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨213, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1218, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1219, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨1220, of_decide_eq_true rfl⟩)
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨476, of_decide_eq_true rfl⟩)
(.split ⟨225, of_decide_eq_true rfl⟩
(.reject ⟨1221, of_decide_eq_true rfl⟩)
(.split ⟨271, of_decide_eq_true rfl⟩
(.reject ⟨1223, of_decide_eq_true rfl⟩)
(.split ⟨272, of_decide_eq_true rfl⟩
(.reject ⟨1224, of_decide_eq_true rfl⟩)
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨277, of_decide_eq_true rfl⟩
(.reject ⟨1225, of_decide_eq_true rfl⟩)
(.split ⟨168, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨152, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨171, of_decide_eq_true rfl⟩
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨198, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨242, of_decide_eq_true rfl⟩
(.split ⟨283, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨207, of_decide_eq_true rfl⟩)
(.accept ⟨213, of_decide_eq_true rfl⟩))
(.reject ⟨597, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.accept ⟨241, of_decide_eq_true rfl⟩)
(.accept ⟨244, of_decide_eq_true rfl⟩))
(.reject ⟨237, of_decide_eq_true rfl⟩)))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨210, of_decide_eq_true rfl⟩)
(.accept ⟨247, of_decide_eq_true rfl⟩))
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨596, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨597, of_decide_eq_true rfl⟩)
(.accept ⟨250, of_decide_eq_true rfl⟩))))
(.reject ⟨236, of_decide_eq_true rfl⟩))))
(.reject ⟨815, of_decide_eq_true rfl⟩))
(.reject ⟨1074, of_decide_eq_true rfl⟩))
(.reject ⟨459, of_decide_eq_true rfl⟩))
(.reject ⟨47, of_decide_eq_true rfl⟩))
(.reject ⟨1227, of_decide_eq_true rfl⟩))
(.reject ⟨729, of_decide_eq_true rfl⟩))
(.reject ⟨761, of_decide_eq_true rfl⟩))
(.reject ⟨735, of_decide_eq_true rfl⟩))
(.reject ⟨710, of_decide_eq_true rfl⟩))
(.reject ⟨684, of_decide_eq_true rfl⟩))
(.reject ⟨1226, of_decide_eq_true rfl⟩)))
(.reject ⟨931, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨934, of_decide_eq_true rfl⟩))
(.reject ⟨242, of_decide_eq_true rfl⟩))
(.reject ⟨2, of_decide_eq_true rfl⟩))
(.reject ⟨1217, of_decide_eq_true rfl⟩))
(.reject ⟨814, of_decide_eq_true rfl⟩)))
(.reject ⟨1038, of_decide_eq_true rfl⟩))))))))
(.reject ⟨434, of_decide_eq_true rfl⟩))
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.accept ⟨217, of_decide_eq_true rfl⟩)
(.accept ⟨219, of_decide_eq_true rfl⟩))
(.split ⟨86, of_decide_eq_true rfl⟩
(.accept ⟨226, of_decide_eq_true rfl⟩)
(.accept ⟨228, of_decide_eq_true rfl⟩)))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.accept ⟨232, of_decide_eq_true rfl⟩)
(.accept ⟨234, of_decide_eq_true rfl⟩))
(.reject ⟨238, of_decide_eq_true rfl⟩)))
(.reject ⟨597, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨253, of_decide_eq_true rfl⟩)
(.accept ⟨265, of_decide_eq_true rfl⟩))
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨596, of_decide_eq_true rfl⟩)
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨256, of_decide_eq_true rfl⟩)
(.accept ⟨268, of_decide_eq_true rfl⟩))))
(.reject ⟨429, of_decide_eq_true rfl⟩))
(.reject ⟨237, of_decide_eq_true rfl⟩)))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨223, of_decide_eq_true rfl⟩)
(.accept ⟨238, of_decide_eq_true rfl⟩))
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨259, of_decide_eq_true rfl⟩)
(.accept ⟨271, of_decide_eq_true rfl⟩)))
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨596, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨597, of_decide_eq_true rfl⟩)
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨262, of_decide_eq_true rfl⟩)
(.accept ⟨274, of_decide_eq_true rfl⟩)))))
(.reject ⟨428, of_decide_eq_true rfl⟩))
(.reject ⟨236, of_decide_eq_true rfl⟩))))
(.reject ⟨1040, of_decide_eq_true rfl⟩)))
(.reject ⟨1285, of_decide_eq_true rfl⟩))
(.reject ⟨1162, of_decide_eq_true rfl⟩))
(.reject ⟨1267, of_decide_eq_true rfl⟩))
(.reject ⟨462, of_decide_eq_true rfl⟩))
(.reject ⟨1264, of_decide_eq_true rfl⟩))
(.reject ⟨1201, of_decide_eq_true rfl⟩))
(.reject ⟨164, of_decide_eq_true rfl⟩))
(.reject ⟨153, of_decide_eq_true rfl⟩))
(.reject ⟨97, of_decide_eq_true rfl⟩))
(.reject ⟨90, of_decide_eq_true rfl⟩))
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨60, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨95, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨230, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨263, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨297, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨836, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨37, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨36, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨39, of_decide_eq_true rfl⟩)
(.split ⟨232, of_decide_eq_true rfl⟩
(.reject ⟨837, of_decide_eq_true rfl⟩)
(.split ⟨231, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨1041, of_decide_eq_true rfl⟩)
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨213, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1218, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1219, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨1220, of_decide_eq_true rfl⟩)
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨476, of_decide_eq_true rfl⟩)
(.split ⟨225, of_decide_eq_true rfl⟩
(.reject ⟨1221, of_decide_eq_true rfl⟩)
(.split ⟨271, of_decide_eq_true rfl⟩
(.reject ⟨1223, of_decide_eq_true rfl⟩)
(.split ⟨272, of_decide_eq_true rfl⟩
(.reject ⟨1224, of_decide_eq_true rfl⟩)
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨277, of_decide_eq_true rfl⟩
(.reject ⟨1225, of_decide_eq_true rfl⟩)
(.split ⟨168, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨152, of_decide_eq_true rfl⟩
(.split ⟨157, of_decide_eq_true rfl⟩
(.split ⟨171, of_decide_eq_true rfl⟩
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨198, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨242, of_decide_eq_true rfl⟩
(.split ⟨283, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨473, of_decide_eq_true rfl⟩)
(.accept ⟨507, of_decide_eq_true rfl⟩))
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨596, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨597, of_decide_eq_true rfl⟩)
(.accept ⟨510, of_decide_eq_true rfl⟩))))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.accept ⟨476, of_decide_eq_true rfl⟩)
(.accept ⟨513, of_decide_eq_true rfl⟩))
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨596, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨597, of_decide_eq_true rfl⟩)
(.accept ⟨516, of_decide_eq_true rfl⟩))))))
(.reject ⟨815, of_decide_eq_true rfl⟩))
(.reject ⟨1074, of_decide_eq_true rfl⟩))
(.reject ⟨459, of_decide_eq_true rfl⟩))
(.reject ⟨47, of_decide_eq_true rfl⟩))
(.reject ⟨1227, of_decide_eq_true rfl⟩))
(.reject ⟨729, of_decide_eq_true rfl⟩))
(.reject ⟨761, of_decide_eq_true rfl⟩))
(.reject ⟨735, of_decide_eq_true rfl⟩))
(.reject ⟨710, of_decide_eq_true rfl⟩))
(.reject ⟨684, of_decide_eq_true rfl⟩))
(.reject ⟨1226, of_decide_eq_true rfl⟩)))
(.reject ⟨931, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨934, of_decide_eq_true rfl⟩))
(.reject ⟨242, of_decide_eq_true rfl⟩))
(.reject ⟨2, of_decide_eq_true rfl⟩))
(.reject ⟨1217, of_decide_eq_true rfl⟩))
(.reject ⟨814, of_decide_eq_true rfl⟩)))
(.reject ⟨1038, of_decide_eq_true rfl⟩))))))))
(.reject ⟨434, of_decide_eq_true rfl⟩))
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.accept ⟨479, of_decide_eq_true rfl⟩)
(.accept ⟨481, of_decide_eq_true rfl⟩))
(.split ⟨86, of_decide_eq_true rfl⟩
(.accept ⟨488, of_decide_eq_true rfl⟩)
(.accept ⟨490, of_decide_eq_true rfl⟩)))
(.reject ⟨597, of_decide_eq_true rfl⟩))
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨519, of_decide_eq_true rfl⟩)
(.accept ⟨531, of_decide_eq_true rfl⟩))
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨596, of_decide_eq_true rfl⟩)
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨522, of_decide_eq_true rfl⟩)
(.accept ⟨535, of_decide_eq_true rfl⟩))))
(.reject ⟨429, of_decide_eq_true rfl⟩)))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨485, of_decide_eq_true rfl⟩)
(.accept ⟨495, of_decide_eq_true rfl⟩))
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨525, of_decide_eq_true rfl⟩)
(.accept ⟨539, of_decide_eq_true rfl⟩)))
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨596, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨597, of_decide_eq_true rfl⟩)
(.split ⟨231, of_decide_eq_true rfl⟩
(.accept ⟨528, of_decide_eq_true rfl⟩)
(.accept ⟨543, of_decide_eq_true rfl⟩)))))
(.reject ⟨428, of_decide_eq_true rfl⟩))))
(.reject ⟨1040, of_decide_eq_true rfl⟩)))
(.reject ⟨1285, of_decide_eq_true rfl⟩))
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.reject ⟨926, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨928, of_decide_eq_true rfl⟩)
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨1038, of_decide_eq_true rfl⟩)
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.accept ⟨499, of_decide_eq_true rfl⟩)
(.accept ⟨503, of_decide_eq_true rfl⟩))
(.reject ⟨1040, of_decide_eq_true rfl⟩))))
(.reject ⟨597, of_decide_eq_true rfl⟩))
(.reject ⟨927, of_decide_eq_true rfl⟩)))
(.reject ⟨436, of_decide_eq_true rfl⟩)))
(.reject ⟨1162, of_decide_eq_true rfl⟩))
(.reject ⟨1267, of_decide_eq_true rfl⟩))
(.reject ⟨462, of_decide_eq_true rfl⟩))
(.reject ⟨1264, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.split ⟨231, of_decide_eq_true rfl⟩
(.reject ⟨1031, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1032, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨1034, of_decide_eq_true rfl⟩)
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨837, of_decide_eq_true rfl⟩)
(.split ⟨297, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.accept ⟨547, of_decide_eq_true rfl⟩)
(.accept ⟨551, of_decide_eq_true rfl⟩))
(.reject ⟨462, of_decide_eq_true rfl⟩))
(.reject ⟨1264, of_decide_eq_true rfl⟩))
(.reject ⟨927, of_decide_eq_true rfl⟩))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.reject ⟨150, of_decide_eq_true rfl⟩))
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨530, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.accept ⟨555, of_decide_eq_true rfl⟩)
(.accept ⟨559, of_decide_eq_true rfl⟩))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨131, of_decide_eq_true rfl⟩
(.accept ⟨563, of_decide_eq_true rfl⟩)
(.accept ⟨567, of_decide_eq_true rfl⟩))))))
(.reject ⟨1284, of_decide_eq_true rfl⟩)))
(.reject ⟨1035, of_decide_eq_true rfl⟩)))
(.reject ⟨429, of_decide_eq_true rfl⟩)))))
(.reject ⟨235, of_decide_eq_true rfl⟩)))))
(.reject ⟨68, of_decide_eq_true rfl⟩))
(.reject ⟨1300, of_decide_eq_true rfl⟩))))))
(.reject ⟨590, of_decide_eq_true rfl⟩))
(.reject ⟨190, of_decide_eq_true rfl⟩))))
(.reject ⟨911, of_decide_eq_true rfl⟩))
(.reject ⟨440, of_decide_eq_true rfl⟩))
(.reject ⟨257, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked482 : Certificate.checkMask projection candidates clauses 12755999590299040874717208493719099420564846458314299599461371931486655656184368576508723201 1018524940711983726605939814117492377382115514348762626976095470777375999845061450064282080 cert482 = true := by
  decide +kernel
/-- The coverage subtree at node 480; `checked480` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert480 : Certificate 303 598 1651 := .split ⟨229, of_decide_eq_true rfl⟩ cert481 cert482
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked480 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524940711983726605939814117492377382115514348762626976095470777375999845061450064282080 cert480 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524940711983726605939814117492377382115514348762626976095470777375999845061450064282080 12755999590299040874717208493719099420564846458314299599461371931486655656184368576508723201 1018524940711983726606802532410841197855544858831547255157651859398897298164456765592256992 ⟨229, of_decide_eq_true rfl⟩ cert481 cert482 (by decide +kernel) checked481 checked482
/-- The coverage subtree at node 483; `checked483` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert483 : Certificate 303 598 1651 := (.reject ⟨177, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked483 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864990853166792705 1018524940711983726605939814117492377382115514348762626976095470777375999845043857878237664 cert483 = true := by
  decide +kernel
/-- The coverage subtree at node 479; `checked479` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert479 : Certificate 303 598 1651 := .split ⟨44, of_decide_eq_true rfl⟩ cert480 cert483
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked479 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524940711983726605939814117492377382115514348762626976095470777375999845043857878237664 cert479 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524940711983726605939814117492377382115514348762626976095470777375999845043857878237664 12755999590299040874716345775425750600091417113831514971279815542865134357864990853166792705 1018524940711983726605939814117492377382115514348762626976095470777375999845061450064282080 ⟨44, of_decide_eq_true rfl⟩ cert480 cert483 (by decide +kernel) checked480 checked483
/-- The coverage subtree at node 484; `checked484` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert484 : Certificate 303 598 1651 := (.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨134, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨176, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨217, of_decide_eq_true rfl⟩)
(.split ⟨229, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨154, of_decide_eq_true rfl⟩
(.reject ⟨699, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.reject ⟨702, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨229, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨703, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨704, of_decide_eq_true rfl⟩)
(.split ⟨167, of_decide_eq_true rfl⟩
(.reject ⟨705, of_decide_eq_true rfl⟩)
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨706, of_decide_eq_true rfl⟩)
(.split ⟨58, of_decide_eq_true rfl⟩
(.reject ⟨839, of_decide_eq_true rfl⟩)
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨928, of_decide_eq_true rfl⟩)
(.split ⟨213, of_decide_eq_true rfl⟩
(.split ⟨230, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨1038, of_decide_eq_true rfl⟩)
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨285, of_decide_eq_true rfl⟩
(.split ⟨287, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨202, of_decide_eq_true rfl⟩
(.split ⟨290, of_decide_eq_true rfl⟩
(.split ⟨263, of_decide_eq_true rfl⟩
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨296, of_decide_eq_true rfl⟩
(.accept ⟨37, of_decide_eq_true rfl⟩)
(.accept ⟨142, of_decide_eq_true rfl⟩))
(.reject ⟨97, of_decide_eq_true rfl⟩))
(.reject ⟨90, of_decide_eq_true rfl⟩))
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨60, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨93, of_decide_eq_true rfl⟩)
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨92, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨94, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨95, of_decide_eq_true rfl⟩)
(.split ⟨296, of_decide_eq_true rfl⟩
(.reject ⟨148, of_decide_eq_true rfl⟩)
(.accept ⟨303, of_decide_eq_true rfl⟩))))))))
(.reject ⟨68, of_decide_eq_true rfl⟩))
(.reject ⟨1300, of_decide_eq_true rfl⟩))
(.reject ⟨1162, of_decide_eq_true rfl⟩))
(.reject ⟨1267, of_decide_eq_true rfl⟩))
(.reject ⟨910, of_decide_eq_true rfl⟩))
(.reject ⟨462, of_decide_eq_true rfl⟩))
(.reject ⟨1264, of_decide_eq_true rfl⟩))
(.reject ⟨1259, of_decide_eq_true rfl⟩))
(.reject ⟨1040, of_decide_eq_true rfl⟩)))
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.reject ⟨1032, of_decide_eq_true rfl⟩))
(.reject ⟨932, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨471, of_decide_eq_true rfl⟩))
(.reject ⟨238, of_decide_eq_true rfl⟩))
(.reject ⟨9, of_decide_eq_true rfl⟩))))
(.reject ⟨701, of_decide_eq_true rfl⟩)))
(.reject ⟨431, of_decide_eq_true rfl⟩))
(.reject ⟨313, of_decide_eq_true rfl⟩))
(.reject ⟨697, of_decide_eq_true rfl⟩))
(.reject ⟨598, of_decide_eq_true rfl⟩))
(.reject ⟨440, of_decide_eq_true rfl⟩))
(.reject ⟨308, of_decide_eq_true rfl⟩))
(.reject ⟨249, of_decide_eq_true rfl⟩))
(.reject ⟨218, of_decide_eq_true rfl⟩)))))
(.reject ⟨133, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked484 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417116686010356691735304981706296763963533746241537 1018524940711983726605939814117492377382115511494267241564175708660804060946053585112744416 cert484 = true := by
  decide +kernel
/-- The coverage subtree at node 478; `checked478` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert478 : Certificate 303 598 1651 := .split ⟨151, of_decide_eq_true rfl⟩ cert479 cert484
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked478 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524940711983726605939814117492377382115511494267241564175708660804060946053585112744416 cert478 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524940711983726605939814117492377382115511494267241564175708660804060946053585112744416 12755999590299040874716345775425750600091417116686010356691735304981706296763963533746241537 1018524940711983726605939814117492377382115514348762626976095470777375999845043857878237664 ⟨151, of_decide_eq_true rfl⟩ cert479 cert484 (by decide +kernel) checked479 checked484
/-- The coverage subtree at node 485; `checked485` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert485 : Certificate 303 598 1651 := (.reject ⟨1068, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked485 : Certificate.checkMask projection candidates clauses 12755999590299040878250039904982519259258012115317352002934783336616372274108185663565987841 1018524940711983723072245684560723718215520510008430209909207914909566144702841182527504864 cert485 = true := by
  decide +kernel
/-- The coverage subtree at node 477; `checked477` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert477 : Certificate 303 598 1651 := .split ⟨241, of_decide_eq_true rfl⟩ cert478 cert485
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked477 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524940711983723072245684560723718215520510008430209909207914909566144702841182527504864 cert477 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524940711983723072245684560723718215520510008430209909207914909566144702841182527504864 12755999590299040878250039904982519259258012115317352002934783336616372274108185663565987841 1018524940711983726605939814117492377382115511494267241564175708660804060946053585112744416 ⟨241, of_decide_eq_true rfl⟩ cert478 cert485 (by decide +kernel) checked478 checked485
/-- The coverage subtree at node 486; `checked486` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert486 : Certificate 303 598 1651 := (.reject ⟨13, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked486 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748321 1018524940711983723072245684560723718215520510008430209909207914909566144702841182527504832 cert486 = true := by
  decide +kernel
/-- The coverage subtree at node 476; `checked476` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert476 : Certificate 303 598 1651 := .split ⟨5, of_decide_eq_true rfl⟩ cert477 cert486
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked476 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524940711983723072245684560723718215520510008430209909207914909566144702841182527504832 cert476 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524940711983723072245684560723718215520510008430209909207914909566144702841182527504832 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748321 1018524940711983723072245684560723718215520510008430209909207914909566144702841182527504864 ⟨5, of_decide_eq_true rfl⟩ cert477 cert486 (by decide +kernel) checked477 checked486
/-- The coverage subtree at node 487; `checked487` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert487 : Certificate 303 598 1651 := (.reject ⟨1063, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked487 : Certificate.checkMask projection candidates clauses 12755999590299040875158057541620346682487241489017244600236686517084039097395374811303903233 1018524940711983722630533918366127635819696134822700580952336940690661405172439632204349888 cert487 = true := by
  decide +kernel
/-- The coverage subtree at node 475; `checked475` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert475 : Certificate 303 598 1651 := .split ⟨238, of_decide_eq_true rfl⟩ cert476 cert487
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked475 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524940711983722630533918366127635819696134822700580952336940690661405172439632204349888 cert475 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524940711983722630533918366127635819696134822700580952336940690661405172439632204349888 12755999590299040875158057541620346682487241489017244600236686517084039097395374811303903233 1018524940711983723072245684560723718215520510008430209909207914909566144702841182527504832 ⟨238, of_decide_eq_true rfl⟩ cert476 cert487 (by decide +kernel) checked476 checked487
/-- The coverage subtree at node 488; `checked488` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert488 : Certificate 303 598 1651 := (.reject ⟨1014, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked488 : Certificate.checkMask projection candidates clauses 12755999590299040874716453615212419202650595781891863049802510091442824520154897675421745153 1018524940711983722630426078579459033260517466762352502429642392112971242882515217763353024 cert488 = true := by
  decide +kernel
/-- The coverage subtree at node 474; `checked474` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert474 : Certificate 303 598 1651 := .split ⟨226, of_decide_eq_true rfl⟩ cert475 cert488
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked474 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524940711983722630426078579459033260517466762352502429642392112971242882515217763353024 cert474 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524940711983722630426078579459033260517466762352502429642392112971242882515217763353024 12755999590299040874716453615212419202650595781891863049802510091442824520154897675421745153 1018524940711983722630533918366127635819696134822700580952336940690661405172439632204349888 ⟨226, of_decide_eq_true rfl⟩ cert475 cert488 (by decide +kernel) checked475 checked488
/-- The coverage subtree at node 489; `checked489` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert489 : Certificate 303 598 1651 := (.reject ⟨333, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked489 : Certificate.checkMask projection candidates clauses 12755999590299040875599769307814942764883065864202974229193557491302943836925776361627058177 1018524940711983721747002546190266868468868716390893244515900443675161763821712117117043136 cert489 = true := by
  decide +kernel
/-- The coverage subtree at node 473; `checked473` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert473 : Certificate 303 598 1651 := .split ⟨239, of_decide_eq_true rfl⟩ cert474 cert489
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked473 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524940711983721747002546190266868468868716390893244515900443675161763821712117117043136 cert473 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524940711983721747002546190266868468868716390893244515900443675161763821712117117043136 12755999590299040875599769307814942764883065864202974229193557491302943836925776361627058177 1018524940711983722630426078579459033260517466762352502429642392112971242882515217763353024 ⟨239, of_decide_eq_true rfl⟩ cert474 cert489 (by decide +kernel) checked474 checked489
/-- The coverage subtree at node 490; `checked490` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert490 : Certificate 303 598 1651 := (.reject ⟨14, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked490 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748353 1018524940711983721747002546190266868468868716390893244515900443675161763821712117117043072 cert490 = true := by
  decide +kernel
/-- The coverage subtree at node 472; `checked472` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert472 : Certificate 303 598 1651 := .split ⟨6, of_decide_eq_true rfl⟩ cert473 cert490
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked472 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524940711983721747002546190266868468868716390893244515900443675161763821712117117043072 cert472 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524940711983721747002546190266868468868716390893244515900443675161763821712117117043072 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748353 1018524940711983721747002546190266868468868716390893244515900443675161763821712117117043136 ⟨6, of_decide_eq_true rfl⟩ cert473 cert490 (by decide +kernel) checked473 checked490
/-- The coverage subtree at node 491; `checked491` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert491 : Certificate 303 598 1651 := (.reject ⟨299, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked491 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134367088345297835524097 1018524940711983721747002546190266868468868716390893244515900443675161754598340080262267264 cert491 = true := by
  decide +kernel
/-- The coverage subtree at node 471; `checked471` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert471 : Certificate 303 598 1651 := .split ⟨63, of_decide_eq_true rfl⟩ cert472 cert491
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked471 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524940711983721747002546190266868468868716390893244515900443675161754598340080262267264 cert471 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524940711983721747002546190266868468868716390893244515900443675161754598340080262267264 12755999590299040874716345775425750600091417113831514971279815542865134367088345297835524097 1018524940711983721747002546190266868468868716390893244515900443675161763821712117117043072 ⟨63, of_decide_eq_true rfl⟩ cert472 cert491 (by decide +kernel) checked472 checked491
/-- The coverage subtree at node 492; `checked492` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert492 : Certificate 303 598 1651 := (.reject ⟨259, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked492 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357937030855018676225 1018524940711983721747002546190266868468868716390893244515900443675161754526282486224339328 cert492 = true := by
  decide +kernel
/-- The coverage subtree at node 470; `checked470` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert470 : Certificate 303 598 1651 := .split ⟨56, of_decide_eq_true rfl⟩ cert471 cert492
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked470 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524940711983721747002546190266868468868716390893244515900443675161754526282486224339328 cert470 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524940711983721747002546190266868468868716390893244515900443675161754526282486224339328 12755999590299040874716345775425750600091417113831514971279815542865134357937030855018676225 1018524940711983721747002546190266868468868716390893244515900443675161754598340080262267264 ⟨56, of_decide_eq_true rfl⟩ cert471 cert492 (by decide +kernel) checked471 checked492
/-- The coverage subtree at node 493; `checked493` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert493 : Certificate 303 598 1651 := (.reject ⟨303, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked493 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134376311717334690299905 1018524940711983721747002546190266868468868716390893244515900443675161736079538412514787712 cert493 = true := by
  decide +kernel
/-- The coverage subtree at node 469; `checked469` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert469 : Certificate 303 598 1651 := .split ⟨64, of_decide_eq_true rfl⟩ cert470 cert493
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked469 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524940711983721747002546190266868468868716390893244515900443675161736079538412514787712 cert469 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524940711983721747002546190266868468868716390893244515900443675161736079538412514787712 12755999590299040874716345775425750600091417113831514971279815542865134376311717334690299905 1018524940711983721747002546190266868468868716390893244515900443675161754526282486224339328 ⟨64, of_decide_eq_true rfl⟩ cert470 cert493 (by decide +kernel) checked470 checked493
/-- The coverage subtree at node 494; `checked494` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert494 : Certificate 303 598 1651 := (.reject ⟨946, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked494 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831515311562182463803597821239580692748959745 1018524940711983721747002546190266868468868716390892904233533522736698272704930980746576256 cert494 = true := by
  decide +kernel
/-- The coverage subtree at node 468; `checked468` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert468 : Certificate 303 598 1651 := .split ⟨128, of_decide_eq_true rfl⟩ cert469 cert494
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked468 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524940711983721747002546190266868468868716390892904233533522736698272704930980746576256 cert468 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524940711983721747002546190266868468868716390892904233533522736698272704930980746576256 12755999590299040874716345775425750600091417113831515311562182463803597821239580692748959745 1018524940711983721747002546190266868468868716390893244515900443675161736079538412514787712 ⟨128, of_decide_eq_true rfl⟩ cert469 cert494 (by decide +kernel) checked469 checked494
/-- The coverage subtree at node 495; `checked495` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert495 : Certificate 303 598 1651 := (.reject ⟨900, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked495 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775426554069113546608969285952325986124166395459361864657398398977 1018524940711983721747002546189463399446739221253121923187362941435437171208039584328925568 cert495 = true := by
  decide +kernel
/-- The coverage subtree at node 467; `checked467` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert467 : Certificate 303 598 1651 := .split ⟨199, of_decide_eq_true rfl⟩ cert468 cert495
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked467 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524940711983721747002546189463399446739221253121923187362941435437171208039584328925568 cert467 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524940711983721747002546189463399446739221253121923187362941435437171208039584328925568 12755999590299040874716345775426554069113546608969285952325986124166395459361864657398398977 1018524940711983721747002546190266868468868716390892904233533522736698272704930980746576256 ⟨199, of_decide_eq_true rfl⟩ cert468 cert495 (by decide +kernel) checked468 checked495
/-- The coverage subtree at node 496; `checked496` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert496 : Certificate 303 598 1651 := (.reject ⟨757, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked496 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600092165402669828393573935829499485094771037098442752001 1018524940711983721747002546189463399445990932414808500893242654801086434301975746866921856 cert496 = true := by
  decide +kernel
/-- The coverage subtree at node 466; `checked466` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert466 : Certificate 303 598 1651 := .split ⟨169, of_decide_eq_true rfl⟩ cert467 cert496
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked466 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524940711983721747002546189463399445990932414808500893242654801086434301975746866921856 cert466 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524940711983721747002546189463399445990932414808500893242654801086434301975746866921856 12755999590299040874716345775425750600092165402669828393573935829499485094771037098442752001 1018524940711983721747002546189463399446739221253121923187362941435437171208039584328925568 ⟨169, of_decide_eq_true rfl⟩ cert467 cert496 (by decide +kernel) checked467 checked496
/-- The coverage subtree at node 497; `checked497` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert497 : Certificate 303 598 1651 := (.reject ⟨753, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked497 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091510649936304149066580578694428199978231240663498753 1018524940711983721747002546189463399445897396310019323106477618971792592188717767184171392 cert497 = true := by
  decide +kernel
/-- The coverage subtree at node 465; `checked465` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert465 : Certificate 303 598 1651 := .split ⟨166, of_decide_eq_true rfl⟩ cert466 cert497
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked465 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524940711983721747002546189463399445897396310019323106477618971792592188717767184171392 cert465 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524940711983721747002546189463399445897396310019323106477618971792592188717767184171392 12755999590299040874716345775425750600091510649936304149066580578694428199978231240663498753 1018524940711983721747002546189463399445990932414808500893242654801086434301975746866921856 ⟨166, of_decide_eq_true rfl⟩ cert466 cert497 (by decide +kernel) checked466 checked497
/-- The coverage subtree at node 498; `checked498` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert498 : Certificate 303 598 1651 := (.reject ⟨751, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked498 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091463881883909560173198060779781278921602250822123521 1018524940711983721747002546189463399445850628257624734213095101057145671132088777342796160 cert498 = true := by
  decide +kernel
/-- The coverage subtree at node 464; `checked464` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert464 : Certificate 303 598 1651 := .split ⟨165, of_decide_eq_true rfl⟩ cert465 cert498
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked464 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524940711983721747002546189463399445850628257624734213095101057145671132088777342796160 cert464 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524940711983721747002546189463399445850628257624734213095101057145671132088777342796160 12755999590299040874716345775425750600091463881883909560173198060779781278921602250822123521 1018524940711983721747002546189463399445897396310019323106477618971792592188717767184171392 ⟨165, of_decide_eq_true rfl⟩ cert465 cert498 (by decide +kernel) checked465 checked498
/-- The coverage subtree at node 499; `checked499` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert499 : Certificate 303 598 1651 := (.reject ⟨743, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked499 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091420036834789633085651950234799790431012572845834241 1018524940711983721747002546189463399445847705254350072407258693687480238566049465477710208 cert499 = true := by
  decide +kernel
/-- The coverage subtree at node 463; `checked463` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert463 : Certificate 303 598 1651 := .split ⟨161, of_decide_eq_true rfl⟩ cert464 cert499
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked463 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524940711983721747002546189463399445847705254350072407258693687480238566049465477710208 cert463 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524940711983721747002546189463399445847705254350072407258693687480238566049465477710208 12755999590299040874716345775425750600091420036834789633085651950234799790431012572845834241 1018524940711983721747002546189463399445850628257624734213095101057145671132088777342796160 ⟨161, of_decide_eq_true rfl⟩ cert464 cert499 (by decide +kernel) checked464 checked499
/-- The coverage subtree at node 500; `checked500` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert500 : Certificate 303 598 1651 := (.reject ⟨749, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked500 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091440497857712265726506801822457818393287755901435905 1018524940711983721747002546189463399445824321228152777960567434730156778037734970557022592 cert500 = true := by
  decide +kernel
/-- The coverage subtree at node 462; `checked462` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert462 : Certificate 303 598 1651 := .split ⟨164, of_decide_eq_true rfl⟩ cert463 cert500
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked462 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524940711983721747002546189463399445824321228152777960567434730156778037734970557022592 cert462 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524940711983721747002546189463399445824321228152777960567434730156778037734970557022592 12755999590299040874716345775425750600091440497857712265726506801822457818393287755901435905 1018524940711983721747002546189463399445847705254350072407258693687480238566049465477710208 ⟨164, of_decide_eq_true rfl⟩ cert463 cert500 (by decide +kernel) checked463 checked500
/-- The coverage subtree at node 501; `checked501` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert501 : Certificate 303 598 1651 := (.reject ⟨738, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked501 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417844582333636731274644707550716006483088947019777 1018524940711983721747002546189463399445823590477334112509108332887740419896225142590751104 cert501 = true := by
  decide +kernel
/-- The coverage subtree at node 461; `checked461` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert461 : Certificate 303 598 1651 := .split ⟨159, of_decide_eq_true rfl⟩ cert462 cert501
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked461 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524940711983721747002546189463399445823590477334112509108332887740419896225142590751104 cert461 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524940711983721747002546189463399445823590477334112509108332887740419896225142590751104 12755999590299040874716345775425750600091417844582333636731274644707550716006483088947019777 1018524940711983721747002546189463399445824321228152777960567434730156778037734970557022592 ⟨159, of_decide_eq_true rfl⟩ cert462 cert501 (by decide +kernel) checked462 checked501
/-- The coverage subtree at node 502; `checked502` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert502 : Certificate 303 598 1651 := (.reject ⟨737, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked502 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417479206924304005545093786342536935728174963884033 1018524940711983721747002546189463399445823225101924779783378781966532240825470228607615360 cert502 = true := by
  decide +kernel
/-- The coverage subtree at node 460; `checked460` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert460 : Certificate 303 598 1651 := .split ⟨158, of_decide_eq_true rfl⟩ cert461 cert502
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked460 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524940711983721747002546189463399445823225101924779783378781966532240825470228607615360 cert460 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524940711983721747002546189463399445823225101924779783378781966532240825470228607615360 12755999590299040874716345775425750600091417479206924304005545093786342536935728174963884033 1018524940711983721747002546189463399445823590477334112509108332887740419896225142590751104 ⟨158, of_decide_eq_true rfl⟩ cert461 cert502 (by decide +kernel) checked461 checked502
/-- The coverage subtree at node 503; `checked503` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert503 : Certificate 303 598 1651 := (.reject ⟨746, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked503 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091428805844613618503161172343796088129130508441092097 1018524940711983721747002546189463399445811533088826132560033152487870510561312981147271552 cert503 = true := by
  decide +kernel
/-- The coverage subtree at node 459; `checked459` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert459 : Certificate 303 598 1651 := .split ⟨163, of_decide_eq_true rfl⟩ cert460 cert503
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked459 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524940711983721747002546189463399445811533088826132560033152487870510561312981147271552 cert459 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524940711983721747002546189463399445811533088826132560033152487870510561312981147271552 12755999590299040874716345775425750600091428805844613618503161172343796088129130508441092097 1018524940711983721747002546189463399445823225101924779783378781966532240825470228607615360 ⟨163, of_decide_eq_true rfl⟩ cert460 cert503 (by decide +kernel) checked460 checked503
/-- The coverage subtree at node 504; `checked504` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert504 : Certificate 303 598 1651 := (.reject ⟨545, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked504 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971290200136582204013122034253639188481 1018524940711983721747002546189463399445811533088826132549648558770800855304251988488831360 cert504 = true := by
  decide +kernel
/-- The coverage subtree at node 458; `checked458` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert458 : Certificate 303 598 1651 := .split ⟨113, of_decide_eq_true rfl⟩ cert459 cert504
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked458 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524940711983721747002546189463399445811533088826132549648558770800855304251988488831360 cert458 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524940711983721747002546189463399445811533088826132549648558770800855304251988488831360 12755999590299040874716345775425750600091417113831514971290200136582204013122034253639188481 1018524940711983721747002546189463399445811533088826132560033152487870510561312981147271552 ⟨113, of_decide_eq_true rfl⟩ cert459 cert504 (by decide +kernel) checked459 checked504
/-- The coverage subtree at node 505; `checked505` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert505 : Certificate 303 598 1651 := (.reject ⟨539, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked505 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971282411691294401771679238509145358337 1018524940711983721747002546189463399445811533088826132547052410341533441489986740324221312 cert505 = true := by
  decide +kernel
/-- The coverage subtree at node 457; `checked457` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert457 : Certificate 303 598 1651 := .split ⟨111, of_decide_eq_true rfl⟩ cert458 cert505
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked457 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524940711983721747002546189463399445811533088826132547052410341533441489986740324221312 cert457 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524940711983721747002546189463399445811533088826132547052410341533441489986740324221312 12755999590299040874716345775425750600091417113831514971282411691294401771679238509145358337 1018524940711983721747002546189463399445811533088826132549648558770800855304251988488831360 ⟨111, of_decide_eq_true rfl⟩ cert458 cert505 (by decide +kernel) checked458 checked505
/-- The coverage subtree at node 506; `checked506` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert506 : Certificate 303 598 1651 := (.reject ⟨330, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked506 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971285007839723669185493503757309968385 1018524940711983721747002546189463399445811533088826132541860113482998613861456243995001216 cert506 = true := by
  decide +kernel
/-- The coverage subtree at node 456; `checked456` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert456 : Certificate 303 598 1651 := .split ⟨112, of_decide_eq_true rfl⟩ cert457 cert506
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked456 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524940711983721747002546189463399445811533088826132541860113482998613861456243995001216 cert456 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524940711983721747002546189463399445811533088826132541860113482998613861456243995001216 12755999590299040874716345775425750600091417113831514971285007839723669185493503757309968385 1018524940711983721747002546189463399445811533088826132547052410341533441489986740324221312 ⟨112, of_decide_eq_true rfl⟩ cert457 cert506 (by decide +kernel) checked457 checked506
/-- The coverage subtree at node 507; `checked507` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert507 : Certificate 303 598 1651 := (.reject ⟨105, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked507 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775427357538135676104107056933372156705467656560858756053816049665 1018524940711983721747002546187856461401552542813284170449518950880476410867673451159699840 cert507 = true := by
  decide +kernel
/-- The coverage subtree at node 455; `checked455` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert455 : Certificate 303 598 1651 := .split ⟨200, of_decide_eq_true rfl⟩ cert456 cert507
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked455 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524940711983721747002546187856461401552542813284170449518950880476410867673451159699840 cert455 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524940711983721747002546187856461401552542813284170449518950880476410867673451159699840 12755999590299040874716345775427357538135676104107056933372156705467656560858756053816049665 1018524940711983721747002546189463399445811533088826132541860113482998613861456243995001216 ⟨200, of_decide_eq_true rfl⟩ cert456 cert507 (by decide +kernel) checked456 checked507
/-- The coverage subtree at node 508; `checked508` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert508 : Certificate 303 598 1651 := (.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨51, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨60, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨93, of_decide_eq_true rfl⟩)
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨92, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨94, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨95, of_decide_eq_true rfl⟩)
(.split ⟨296, of_decide_eq_true rfl⟩
(.reject ⟨148, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨514, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨37, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨36, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨39, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨515, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.reject ⟨516, of_decide_eq_true rfl⟩)
(.split ⟨287, of_decide_eq_true rfl⟩
(.reject ⟨517, of_decide_eq_true rfl⟩)
(.split ⟨290, of_decide_eq_true rfl⟩
(.reject ⟨518, of_decide_eq_true rfl⟩)
(.split ⟨297, of_decide_eq_true rfl⟩
(.reject ⟨519, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨521, of_decide_eq_true rfl⟩)
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨530, of_decide_eq_true rfl⟩)
(.split ⟨230, of_decide_eq_true rfl⟩
(.reject ⟨531, of_decide_eq_true rfl⟩)
(.split ⟨231, of_decide_eq_true rfl⟩
(.reject ⟨926, of_decide_eq_true rfl⟩)
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨928, of_decide_eq_true rfl⟩)
(.split ⟨213, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨1032, of_decide_eq_true rfl⟩)
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨837, of_decide_eq_true rfl⟩)
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨151, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨229, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨239, of_decide_eq_true rfl⟩
(.split ⟨58, of_decide_eq_true rfl⟩
(.reject ⟨839, of_decide_eq_true rfl⟩)
(.split ⟨238, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨241, of_decide_eq_true rfl⟩
(.split ⟨200, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨199, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.accept ⟨365, of_decide_eq_true rfl⟩)
(.reject ⟨440, of_decide_eq_true rfl⟩))
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨202, of_decide_eq_true rfl⟩
(.reject ⟨253, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.accept ⟨367, of_decide_eq_true rfl⟩)
(.accept ⟨369, of_decide_eq_true rfl⟩)))))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨593, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.accept ⟨374, of_decide_eq_true rfl⟩)
(.accept ⟨383, of_decide_eq_true rfl⟩))
(.reject ⟨440, of_decide_eq_true rfl⟩))
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨202, of_decide_eq_true rfl⟩
(.reject ⟨253, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.accept ⟨376, of_decide_eq_true rfl⟩)
(.accept ⟨378, of_decide_eq_true rfl⟩))
(.split ⟨126, of_decide_eq_true rfl⟩
(.reject ⟨594, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.accept ⟨385, of_decide_eq_true rfl⟩)
(.accept ⟨387, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨313, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨189, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.accept ⟨452, of_decide_eq_true rfl⟩)
(.accept ⟨454, of_decide_eq_true rfl⟩))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨55, of_decide_eq_true rfl⟩
(.accept ⟨458, of_decide_eq_true rfl⟩)
(.accept ⟨460, of_decide_eq_true rfl⟩))))
(.reject ⟨590, of_decide_eq_true rfl⟩))
(.reject ⟨439, of_decide_eq_true rfl⟩))))
(.reject ⟨946, of_decide_eq_true rfl⟩))
(.reject ⟨900, of_decide_eq_true rfl⟩))
(.reject ⟨821, of_decide_eq_true rfl⟩))
(.split ⟨199, of_decide_eq_true rfl⟩
(.reject ⟨199, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨694, of_decide_eq_true rfl⟩)
(.split ⟨57, of_decide_eq_true rfl⟩
(.reject ⟨584, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨189, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨585, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨587, of_decide_eq_true rfl⟩)
(.split ⟨130, of_decide_eq_true rfl⟩
(.reject ⟨589, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.reject ⟨594, of_decide_eq_true rfl⟩)
(.split ⟨255, of_decide_eq_true rfl⟩
(.reject ⟨678, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨897, of_decide_eq_true rfl⟩)
(.split ⟨55, of_decide_eq_true rfl⟩
(.accept ⟨464, of_decide_eq_true rfl⟩)
(.accept ⟨466, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨439, of_decide_eq_true rfl⟩)))))))
(.reject ⟨1068, of_decide_eq_true rfl⟩))
(.reject ⟨13, of_decide_eq_true rfl⟩))
(.reject ⟨1063, of_decide_eq_true rfl⟩)))
(.reject ⟨333, of_decide_eq_true rfl⟩))
(.reject ⟨14, of_decide_eq_true rfl⟩))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨259, of_decide_eq_true rfl⟩))
(.reject ⟨304, of_decide_eq_true rfl⟩))
(.reject ⟨598, of_decide_eq_true rfl⟩))
(.reject ⟨308, of_decide_eq_true rfl⟩))
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨163, of_decide_eq_true rfl⟩
(.split ⟨158, of_decide_eq_true rfl⟩
(.split ⟨159, of_decide_eq_true rfl⟩
(.split ⟨164, of_decide_eq_true rfl⟩
(.split ⟨161, of_decide_eq_true rfl⟩
(.split ⟨165, of_decide_eq_true rfl⟩
(.split ⟨166, of_decide_eq_true rfl⟩
(.split ⟨169, of_decide_eq_true rfl⟩
(.split ⟨202, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.reject ⟨1023, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨189, of_decide_eq_true rfl⟩)
(.split ⟨200, of_decide_eq_true rfl⟩
(.split ⟨129, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨239, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨199, of_decide_eq_true rfl⟩
(.split ⟨238, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨241, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨126, of_decide_eq_true rfl⟩
(.split ⟨180, of_decide_eq_true rfl⟩
(.split ⟨131, of_decide_eq_true rfl⟩
(.accept ⟨571, of_decide_eq_true rfl⟩)
(.accept ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨790, of_decide_eq_true rfl⟩))
(.reject ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨131, of_decide_eq_true rfl⟩
(.accept ⟨577, of_decide_eq_true rfl⟩)
(.accept ⟨580, of_decide_eq_true rfl⟩))))
(.reject ⟨1068, of_decide_eq_true rfl⟩))
(.reject ⟨13, of_decide_eq_true rfl⟩))
(.reject ⟨1063, of_decide_eq_true rfl⟩))
(.reject ⟨900, of_decide_eq_true rfl⟩))
(.reject ⟨543, of_decide_eq_true rfl⟩))
(.reject ⟨333, of_decide_eq_true rfl⟩))
(.reject ⟨14, of_decide_eq_true rfl⟩))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨259, of_decide_eq_true rfl⟩))
(.reject ⟨303, of_decide_eq_true rfl⟩))
(.reject ⟨587, of_decide_eq_true rfl⟩))
(.reject ⟨590, of_decide_eq_true rfl⟩))
(.split ⟨199, of_decide_eq_true rfl⟩
(.reject ⟨199, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨694, of_decide_eq_true rfl⟩)
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨585, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨587, of_decide_eq_true rfl⟩)
(.split ⟨130, of_decide_eq_true rfl⟩
(.reject ⟨589, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.reject ⟨594, of_decide_eq_true rfl⟩)
(.split ⟨255, of_decide_eq_true rfl⟩
(.reject ⟨678, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨897, of_decide_eq_true rfl⟩)
(.split ⟨131, of_decide_eq_true rfl⟩
(.accept ⟨583, of_decide_eq_true rfl⟩)
(.accept ⟨586, of_decide_eq_true rfl⟩)))))))))))))))
(.reject ⟨911, of_decide_eq_true rfl⟩))
(.reject ⟨759, of_decide_eq_true rfl⟩))
(.reject ⟨753, of_decide_eq_true rfl⟩))
(.reject ⟨751, of_decide_eq_true rfl⟩))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨749, of_decide_eq_true rfl⟩))
(.reject ⟨738, of_decide_eq_true rfl⟩))
(.reject ⟨737, of_decide_eq_true rfl⟩))
(.reject ⟨695, of_decide_eq_true rfl⟩))
(.reject ⟨440, of_decide_eq_true rfl⟩))
(.reject ⟨257, of_decide_eq_true rfl⟩)))
(.reject ⟨177, of_decide_eq_true rfl⟩))
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨132, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨134, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨176, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨217, of_decide_eq_true rfl⟩)
(.split ⟨229, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨229, of_decide_eq_true rfl⟩)
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.reject ⟨594, of_decide_eq_true rfl⟩)
(.split ⟨131, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨239, of_decide_eq_true rfl⟩
(.split ⟨154, of_decide_eq_true rfl⟩
(.reject ⟨699, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨704, of_decide_eq_true rfl⟩)
(.split ⟨167, of_decide_eq_true rfl⟩
(.reject ⟨705, of_decide_eq_true rfl⟩)
(.split ⟨58, of_decide_eq_true rfl⟩
(.reject ⟨839, of_decide_eq_true rfl⟩)
(.split ⟨238, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨241, of_decide_eq_true rfl⟩
(.split ⟨285, of_decide_eq_true rfl⟩
(.split ⟨200, of_decide_eq_true rfl⟩
(.split ⟨57, of_decide_eq_true rfl⟩
(.accept ⟨389, of_decide_eq_true rfl⟩)
(.reject ⟨590, of_decide_eq_true rfl⟩))
(.split ⟨199, of_decide_eq_true rfl⟩
(.reject ⟨199, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨694, of_decide_eq_true rfl⟩)
(.split ⟨57, of_decide_eq_true rfl⟩
(.reject ⟨584, of_decide_eq_true rfl⟩)
(.accept ⟨468, of_decide_eq_true rfl⟩)))))
(.reject ⟨1259, of_decide_eq_true rfl⟩))
(.reject ⟨1068, of_decide_eq_true rfl⟩))
(.reject ⟨13, of_decide_eq_true rfl⟩))
(.reject ⟨1063, of_decide_eq_true rfl⟩))))))
(.reject ⟨333, of_decide_eq_true rfl⟩))
(.reject ⟨14, of_decide_eq_true rfl⟩))
(.reject ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨259, of_decide_eq_true rfl⟩))
(.reject ⟨304, of_decide_eq_true rfl⟩))
(.reject ⟨598, of_decide_eq_true rfl⟩))))))
(.reject ⟨440, of_decide_eq_true rfl⟩))
(.reject ⟨308, of_decide_eq_true rfl⟩))
(.reject ⟨249, of_decide_eq_true rfl⟩)))
(.reject ⟨218, of_decide_eq_true rfl⟩)))))))
(.reject ⟨68, of_decide_eq_true rfl⟩))
(.reject ⟨1300, of_decide_eq_true rfl⟩)))
(.reject ⟨1035, of_decide_eq_true rfl⟩)))
(.reject ⟨932, of_decide_eq_true rfl⟩)))))))
(.reject ⟨520, of_decide_eq_true rfl⟩))))))))))))
(.reject ⟨471, of_decide_eq_true rfl⟩))
(.reject ⟨430, of_decide_eq_true rfl⟩))
(.reject ⟨235, of_decide_eq_true rfl⟩)))))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked508 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279856107684341661205821155483320321 1018524940711983721747002546187856461401552542813284170449478386061269107526825556657127808 cert508 = true := by
  decide +kernel
/-- The coverage subtree at node 454; `checked454` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert454 : Certificate 303 598 1651 := .split ⟨105, of_decide_eq_true rfl⟩ cert455 cert508
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked454 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524940711983721747002546187856461401552542813284170449478386061269107526825556657127808 cert454 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524940711983721747002546187856461401552542813284170449478386061269107526825556657127808 12755999590299040874716345775425750600091417113831514971279856107684341661205821155483320321 1018524940711983721747002546187856461401552542813284170449518950880476410867673451159699840 ⟨105, of_decide_eq_true rfl⟩ cert455 cert508 (by decide +kernel) checked455 checked508
/-- The coverage subtree at node 509; `checked509` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert509 : Certificate 303 598 1651 := (.reject ⟨1208, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked509 : Certificate.checkMask projection candidates clauses 12755999590773325272232392911880697354687002784398508828470279293170752621961385439985926145 1018524940237699324230955409732909706805966872246290313259014635755650843430413377651949952 cert509 = true := by
  decide +kernel
/-- The coverage subtree at node 453; `checked453` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert453 : Certificate 303 598 1651 := .split ⟨268, of_decide_eq_true rfl⟩ cert454 cert509
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked453 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524940237699324230955409732909706805966872246290313259014635755650843430413377651949952 cert453 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524940237699324230955409732909706805966872246290313259014635755650843430413377651949952 12755999590773325272232392911880697354687002784398508828470279293170752621961385439985926145 1018524940711983721747002546187856461401552542813284170449478386061269107526825556657127808 ⟨268, of_decide_eq_true rfl⟩ cert454 cert509 (by decide +kernel) checked454 checked509
/-- The coverage subtree at node 510; `checked510` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert510 : Certificate 303 598 1651 := (.reject ⟨1205, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked510 : Certificate.checkMask projection candidates clauses 12755999591247609669748440048335644109282588454965502685660743043476370886057797618991104001 1018524939289130529198861136823016197614795531112302598878087135144414315237589019641594240 cert510 = true := by
  decide +kernel
/-- The coverage subtree at node 452; `checked452` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert452 : Certificate 303 598 1651 := .split ⟨269, of_decide_eq_true rfl⟩ cert453 cert510
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked452 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524939289130529198861136823016197614795531112302598878087135144414315237589019641594240 cert452 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524939289130529198861136823016197614795531112302598878087135144414315237589019641594240 12755999591247609669748440048335644109282588454965502685660743043476370886057797618991104001 1018524940237699324230955409732909706805966872246290313259014635755650843430413377651949952 ⟨269, of_decide_eq_true rfl⟩ cert453 cert510 (by decide +kernel) checked453 checked510
/-- The coverage subtree at node 511; `checked511` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert511 : Certificate 303 598 1651 := (.reject ⟨1021, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked511 : Certificate.checkMask projection candidates clauses 12755999590299040874716777134572425010328131786072907285370593737175895007024670918744735745 1018524939289130529198429777676341787378080858870910284787308940833653666077891361877606784 cert511 = true := by
  decide +kernel
/-- The coverage subtree at node 451; `checked451` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert451 : Certificate 303 598 1651 := .split ⟨228, of_decide_eq_true rfl⟩ cert452 cert511
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked451 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524939289130529198429777676341787378080858870910284787308940833653666077891361877606784 cert451 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524939289130529198429777676341787378080858870910284787308940833653666077891361877606784 12755999590299040874716777134572425010328131786072907285370593737175895007024670918744735745 1018524939289130529198861136823016197614795531112302598878087135144414315237589019641594240 ⟨228, of_decide_eq_true rfl⟩ cert452 cert511 (by decide +kernel) checked452 checked511
/-- The coverage subtree at node 512; `checked512` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert512 : Certificate 303 598 1651 := (.reject ⟨961, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked512 : Certificate.checkMask projection candidates clauses 12755999590299040874716352515412417387751365780585286726187483952151239993008093536883310593 1018524939289130529198423037689674999718132192117138529879640531547548030934771085975044480 cert512 = true := by
  decide +kernel
/-- The coverage subtree at node 450; `checked450` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert450 : Certificate 303 598 1651 := .split ⟨222, of_decide_eq_true rfl⟩ cert451 cert512
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked450 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524939289130529198423037689674999718132192117138529879640531547548030934771085975044480 cert450 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524939289130529198423037689674999718132192117138529879640531547548030934771085975044480 12755999590299040874716352515412417387751365780585286726187483952151239993008093536883310593 1018524939289130529198429777676341787378080858870910284787308940833653666077891361877606784 ⟨222, of_decide_eq_true rfl⟩ cert451 cert512 (by decide +kernel) checked451 checked512
/-- The coverage subtree at node 513; `checked513` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert513 : Certificate 303 598 1651 := (.reject ⟨958, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked513 : Certificate.checkMask projection candidates clauses 12755999590299040874937201658523048641289329301424379785758251029974586727630174036142325761 1018524939289130528977567154592376958520220004524273715401205044438095661169570310813467008 cert513 = true := by
  decide +kernel
/-- The coverage subtree at node 449; `checked449` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert449 : Certificate 303 598 1651 := .split ⟨237, of_decide_eq_true rfl⟩ cert450 cert513
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked449 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524939289130528977567154592376958520220004524273715401205044438095661169570310813467008 cert449 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524939289130528977567154592376958520220004524273715401205044438095661169570310813467008 12755999590299040874937201658523048641289329301424379785758251029974586727630174036142325761 1018524939289130529198423037689674999718132192117138529879640531547548030934771085975044480 ⟨237, of_decide_eq_true rfl⟩ cert450 cert513 (by decide +kernel) checked450 checked513
/-- The coverage subtree at node 514; `checked514` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert514 : Certificate 303 598 1651 := (.reject ⟨918, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked514 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775451461608799560958240186364757274144505489605765497946345570305 1018524939289130528977567154566665949812076160115602321923746442797740413269045625448644992 cert514 = true := by
  decide +kernel
/-- The coverage subtree at node 448; `checked448` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert448 : Certificate 303 598 1651 := .split ⟨204, of_decide_eq_true rfl⟩ cert449 cert514
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked448 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524939289130528977567154566665949812076160115602321923746442797740413269045625448644992 cert448 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524939289130528977567154566665949812076160115602321923746442797740413269045625448644992 12755999590299040874716345775451461608799560958240186364757274144505489605765497946345570305 1018524939289130528977567154592376958520220004524273715401205044438095661169570310813467008 ⟨204, of_decide_eq_true rfl⟩ cert449 cert514 (by decide +kernel) checked449 checked514
/-- The coverage subtree at node 515; `checked515` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert515 : Certificate 303 598 1651 := (.reject ⟨906, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked515 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775428964476179935094382598895464497868070178763852538846651351041 1018524939289130528977567154563452073723558179564518397739064117592696007281480039778042240 cert515 = true := by
  decide +kernel
/-- The coverage subtree at node 447; `checked447` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert447 : Certificate 303 598 1651 := .split ⟨201, of_decide_eq_true rfl⟩ cert448 cert515
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked447 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524939289130528977567154563452073723558179564518397739064117592696007281480039778042240 cert447 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524939289130528977567154563452073723558179564518397739064117592696007281480039778042240 12755999590299040874716345775428964476179935094382598895464497868070178763852538846651351041 1018524939289130528977567154566665949812076160115602321923746442797740413269045625448644992 ⟨201, of_decide_eq_true rfl⟩ cert448 cert515 (by decide +kernel) checked448 checked515
/-- The coverage subtree at node 516; `checked516` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert516 : Certificate 303 598 1651 := (.reject ⟨792, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked516 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750603156408195563292687996509597165752725102451505347952641 1018524939289130528977567154563452070658567097832740681022370063292077640044001795410837888 cert516 = true := by
  decide +kernel
/-- The coverage subtree at node 446; `checked446` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert446 : Certificate 303 598 1651 := .split ⟨181, of_decide_eq_true rfl⟩ cert447 cert516
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked446 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524939289130528977567154563452070658567097832740681022370063292077640044001795410837888 cert446 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524939289130528977567154563452070658567097832740681022370063292077640044001795410837888 12755999590299040874716345775425750603156408195563292687996509597165752725102451505347952641 1018524939289130528977567154563452073723558179564518397739064117592696007281480039778042240 ⟨181, of_decide_eq_true rfl⟩ cert447 cert516 (by decide +kernel) checked447 checked516
/-- The coverage subtree at node 517; `checked517` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert517 : Certificate 303 598 1651 := (.reject ⟨451, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked517 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815543484104377507663398430310401 1018524939289130528977567154563452070658567097832740681022370062673107620401311657961275776 cert517 = true := by
  decide +kernel
/-- The coverage subtree at node 445; `checked445` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert445 : Certificate 303 598 1651 := .split ⟨89, of_decide_eq_true rfl⟩ cert446 cert517
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked445 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524939289130528977567154563452070658567097832740681022370062673107620401311657961275776 cert445 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524939289130528977567154563452070658567097832740681022370062673107620401311657961275776 12755999590299040874716345775425750600091417113831514971279815543484104377507663398430310401 1018524939289130528977567154563452070658567097832740681022370063292077640044001795410837888 ⟨89, of_decide_eq_true rfl⟩ cert446 cert517 (by decide +kernel) checked446 checked517
/-- The coverage subtree at node 518; `checked518` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert518 : Certificate 303 598 1651 := (.reject ⟨441, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked518 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815543174619367686318329705529345 1018524939289130528977567154563452070658567097832740681022370062363622610579966589236494720 cert518 = true := by
  decide +kernel
/-- The coverage subtree at node 444; `checked444` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert444 : Certificate 303 598 1651 := .split ⟨88, of_decide_eq_true rfl⟩ cert445 cert518
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked444 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524939289130528977567154563452070658567097832740681022370062363622610579966589236494720 cert444 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524939289130528977567154563452070658567097832740681022370062363622610579966589236494720 12755999590299040874716345775425750600091417113831514971279815543174619367686318329705529345 1018524939289130528977567154563452070658567097832740681022370062673107620401311657961275776 ⟨88, of_decide_eq_true rfl⟩ cert445 cert518 (by decide +kernel) checked445 checked518
/-- The coverage subtree at node 519; `checked519` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert519 : Certificate 303 598 1651 := (.reject ⟨357, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked519 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865285473592425089627586561 1018524939289130528977567154563452070658567097832740681022370062363471494852514760589656448 cert519 = true := by
  decide +kernel
/-- The coverage subtree at node 443; `checked443` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert443 : Certificate 303 598 1651 := .split ⟨77, of_decide_eq_true rfl⟩ cert444 cert519
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked443 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524939289130528977567154563452070658567097832740681022370062363471494852514760589656448 cert443 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524939289130528977567154563452070658567097832740681022370062363471494852514760589656448 12755999590299040874716345775425750600091417113831514971279815542865285473592425089627586561 1018524939289130528977567154563452070658567097832740681022370062363622610579966589236494720 ⟨77, of_decide_eq_true rfl⟩ cert444 cert519 (by decide +kernel) checked444 checked519
/-- The coverage subtree at node 520; `checked520` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert520 : Certificate 303 598 1651 := (.reject ⟨182, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked520 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357865008445352837121 1018524939289130528977567154563452070658567097832740681022370062363471494852479576217567616 cert520 = true := by
  decide +kernel
/-- The coverage subtree at node 442; `checked442` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert442 : Certificate 303 598 1651 := .split ⟨45, of_decide_eq_true rfl⟩ cert443 cert520
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked442 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524939289130528977567154563452070658567097832740681022370062363471494852479576217567616 cert442 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524939289130528977567154563452070658567097832740681022370062363471494852479576217567616 12755999590299040874716345775425750600091417113831514971279815542865134357865008445352837121 1018524939289130528977567154563452070658567097832740681022370062363471494852514760589656448 ⟨45, of_decide_eq_true rfl⟩ cert443 cert520 (by decide +kernel) checked443 checked520
/-- The coverage subtree at node 521; `checked521` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert521 : Certificate 303 598 1651 := (.reject ⟨113, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked521 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542866343283684587890155454465 1018524939289130528977567154563452070658567097832740681022370062362262569032864947042861440 cert521 = true := by
  decide +kernel
/-- The coverage subtree at node 441; `checked441` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert441 : Certificate 303 598 1651 := .split ⟨80, of_decide_eq_true rfl⟩ cert442 cert521
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked441 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524939289130528977567154563452070658567097832740681022370062362262569032864947042861440 cert441 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524939289130528977567154563452070658567097832740681022370062362262569032864947042861440 12755999590299040874716345775425750600091417113831514971279815542866343283684587890155454465 1018524939289130528977567154563452070658567097832740681022370062363471494852479576217567616 ⟨80, of_decide_eq_true rfl⟩ cert442 cert521 (by decide +kernel) checked442 checked521
/-- The coverage subtree at node 522; `checked522` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert522 : Certificate 303 598 1651 := (.reject ⟨104, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked522 : Certificate.checkMask projection candidates clauses 12755999590300893548144142834552527735851556120357167291034465791889765679209099871054987265 1018524939287277855549770095436674934898428091307088361267719813337631247688738336968622464 cert522 = true := by
  decide +kernel
/-- The coverage subtree at node 440; `checked440` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert440 : Certificate 303 598 1651 := .split ⟨260, of_decide_eq_true rfl⟩ cert441 cert522
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked440 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524939287277855549770095436674934898428091307088361267719813337631247688738336968622464 cert440 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524939287277855549770095436674934898428091307088361267719813337631247688738336968622464 12755999590300893548144142834552527735851556120357167291034465791889765679209099871054987265 1018524939289130528977567154563452070658567097832740681022370062362262569032864947042861440 ⟨260, of_decide_eq_true rfl⟩ cert441 cert522 (by decide +kernel) checked441 checked522
/-- The coverage subtree at node 523; `checked523` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert523 : Certificate 303 598 1651 := (.split ⟨86, of_decide_eq_true rfl⟩
(.reject ⟨136, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.reject ⟨137, of_decide_eq_true rfl⟩)
(.split ⟨57, of_decide_eq_true rfl⟩
(.reject ⟨431, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨189, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨434, of_decide_eq_true rfl⟩)
(.split ⟨55, of_decide_eq_true rfl⟩
(.reject ⟨440, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.reject ⟨252, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨153, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨60, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨93, of_decide_eq_true rfl⟩)
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨92, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨94, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨95, of_decide_eq_true rfl⟩)
(.split ⟨296, of_decide_eq_true rfl⟩
(.reject ⟨148, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨202, of_decide_eq_true rfl⟩
(.reject ⟨253, of_decide_eq_true rfl⟩)
(.split ⟨229, of_decide_eq_true rfl⟩
(.reject ⟨438, of_decide_eq_true rfl⟩)
(.split ⟨287, of_decide_eq_true rfl⟩
(.reject ⟨462, of_decide_eq_true rfl⟩)
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨530, of_decide_eq_true rfl⟩)
(.split ⟨230, of_decide_eq_true rfl⟩
(.reject ⟨531, of_decide_eq_true rfl⟩)
(.split ⟨80, of_decide_eq_true rfl⟩
(.reject ⟨776, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨377, of_decide_eq_true rfl⟩)
(.split ⟨226, of_decide_eq_true rfl⟩
(.reject ⟨378, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨514, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨37, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨36, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨39, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨515, of_decide_eq_true rfl⟩)
(.split ⟨290, of_decide_eq_true rfl⟩
(.reject ⟨518, of_decide_eq_true rfl⟩)
(.split ⟨297, of_decide_eq_true rfl⟩
(.reject ⟨519, of_decide_eq_true rfl⟩)
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨521, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨778, of_decide_eq_true rfl⟩)
(.split ⟨200, of_decide_eq_true rfl⟩
(.reject ⟨590, of_decide_eq_true rfl⟩)
(.split ⟨199, of_decide_eq_true rfl⟩
(.reject ⟨199, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.reject ⟨594, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨694, of_decide_eq_true rfl⟩)
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨585, of_decide_eq_true rfl⟩)
(.split ⟨130, of_decide_eq_true rfl⟩
(.reject ⟨589, of_decide_eq_true rfl⟩)
(.split ⟨255, of_decide_eq_true rfl⟩
(.reject ⟨678, of_decide_eq_true rfl⟩)
(.split ⟨163, of_decide_eq_true rfl⟩
(.reject ⟨779, of_decide_eq_true rfl⟩)
(.split ⟨222, of_decide_eq_true rfl⟩
(.reject ⟨695, of_decide_eq_true rfl⟩)
(.split ⟨169, of_decide_eq_true rfl⟩
(.reject ⟨748, of_decide_eq_true rfl⟩)
(.split ⟨180, of_decide_eq_true rfl⟩
(.reject ⟨780, of_decide_eq_true rfl⟩)
(.split ⟨204, of_decide_eq_true rfl⟩
(.reject ⟨783, of_decide_eq_true rfl⟩)
(.split ⟨237, of_decide_eq_true rfl⟩
(.reject ⟨785, of_decide_eq_true rfl⟩)
(.split ⟨260, of_decide_eq_true rfl⟩
(.reject ⟨786, of_decide_eq_true rfl⟩)
(.split ⟨45, of_decide_eq_true rfl⟩
(.reject ⟨789, of_decide_eq_true rfl⟩)
(.split ⟨201, of_decide_eq_true rfl⟩
(.reject ⟨200, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨897, of_decide_eq_true rfl⟩)
(.split ⟨231, of_decide_eq_true rfl⟩
(.reject ⟨926, of_decide_eq_true rfl⟩)
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨928, of_decide_eq_true rfl⟩)
(.split ⟨181, of_decide_eq_true rfl⟩
(.reject ⟨941, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨997, of_decide_eq_true rfl⟩)
(.split ⟨64, of_decide_eq_true rfl⟩
(.reject ⟨299, of_decide_eq_true rfl⟩)
(.split ⟨238, of_decide_eq_true rfl⟩
(.reject ⟨300, of_decide_eq_true rfl⟩)
(.split ⟨131, of_decide_eq_true rfl⟩
(.reject ⟨304, of_decide_eq_true rfl⟩)
(.split ⟨239, of_decide_eq_true rfl⟩
(.reject ⟨305, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨597, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.reject ⟨939, of_decide_eq_true rfl⟩)
(.split ⟨56, of_decide_eq_true rfl⟩
(.reject ⟨940, of_decide_eq_true rfl⟩)
(.split ⟨5, of_decide_eq_true rfl⟩
(.reject ⟨944, of_decide_eq_true rfl⟩)
(.split ⟨241, of_decide_eq_true rfl⟩
(.reject ⟨945, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨998, of_decide_eq_true rfl⟩)
(.split ⟨263, of_decide_eq_true rfl⟩
(.reject ⟨1015, of_decide_eq_true rfl⟩)
(.split ⟨232, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.reject ⟨1126, of_decide_eq_true rfl⟩)
(.split ⟨228, of_decide_eq_true rfl⟩
(.reject ⟨1128, of_decide_eq_true rfl⟩)
(.split ⟨300, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨151, of_decide_eq_true rfl⟩
(.accept ⟨591, of_decide_eq_true rfl⟩)
(.accept ⟨593, of_decide_eq_true rfl⟩))
(.reject ⟨68, of_decide_eq_true rfl⟩))
(.reject ⟨1300, of_decide_eq_true rfl⟩))))
(.reject ⟨1035, of_decide_eq_true rfl⟩))))))))))))))))))))))))))))))))))))))))))))))))))))))
(.reject ⟨235, of_decide_eq_true rfl⟩)))))))))))))
(.reject ⟨190, of_decide_eq_true rfl⟩))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked523 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600857664884264459400458989056440288949674342822072549377 1018524939287277855549770095436674934132180320874143932088546299762476655879368775876821376 cert523 = true := by
  decide +kernel
/-- The coverage subtree at node 439; `checked439` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert439 : Certificate 303 598 1651 := .split ⟨179, of_decide_eq_true rfl⟩ cert440 cert523
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked439 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524939287277855549770095436674934132180320874143932088546299762476655879368775876821376 cert439 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018524939287277855549770095436674934132180320874143932088546299762476655879368775876821376 12755999590299040874716345775425750600857664884264459400458989056440288949674342822072549377 1018524939287277855549770095436674934898428091307088361267719813337631247688738336968622464 ⟨179, of_decide_eq_true rfl⟩ cert440 cert523 (by decide +kernel) checked440 checked523
/-- The coverage subtree at node 524; `checked524` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert524 : Certificate 303 598 1651 := (.reject ⟨1251, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked524 : Certificate.checkMask projection candidates clauses 12756001532967933100445416694887657423610323756238354023419336794677544096769258466189246465 1018522996618385629820699175974768110613273678467304879949025047950066916975083570668323200 cert524 = true := by
  decide +kernel
/-- The coverage subtree at node 438; `checked438` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert438 : Certificate 303 598 1651 := .split ⟨280, of_decide_eq_true rfl⟩ cert439 cert524
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked438 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018522996618385629820699175974768110613273678467304879949025047950066916975083570668323200 cert438 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018522996618385629820699175974768110613273678467304879949025047950066916975083570668323200 12756001532967933100445416694887657423610323756238354023419336794677544096769258466189246465 1018524939287277855549770095436674934132180320874143932088546299762476655879368775876821376 ⟨280, of_decide_eq_true rfl⟩ cert439 cert524 (by decide +kernel) checked439 checked524
/-- The coverage subtree at node 525; `checked525` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert525 : Certificate 303 598 1651 := (.reject ⟨1253, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked525 : Certificate.checkMask projection candidates clauses 12756003475636825326174487614349564247129230398645193075558858046489953835673543671397744641 1018519111280601178362557337050954463575460393653626775669982544325247439166513160251326848 cert525 = true := by
  decide +kernel
/-- The coverage subtree at node 437; `checked437` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert437 : Certificate 303 598 1651 := .split ⟨281, of_decide_eq_true rfl⟩ cert438 cert525
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked437 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018519111280601178362557337050954463575460393653626775669982544325247439166513160251326848 cert437 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018519111280601178362557337050954463575460393653626775669982544325247439166513160251326848 12756003475636825326174487614349564247129230398645193075558858046489953835673543671397744641 1018522996618385629820699175974768110613273678467304879949025047950066916975083570668323200 ⟨281, of_decide_eq_true rfl⟩ cert438 cert525 (by decide +kernel) checked438 checked525
/-- The coverage subtree at node 526; `checked526` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert526 : Certificate 303 598 1651 := (.reject ⟨1231, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked526 : Certificate.checkMask projection candidates clauses 12755999711715846638824412707892119776561348778981942412038535621103409966546491086306279425 1018518989863795414254490404584585287105528728503199334911262466086971830484995334925795712 cert526 = true := by
  decide +kernel
/-- The coverage subtree at node 436; `checked436` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert436 : Certificate 303 598 1651 := .split ⟨276, of_decide_eq_true rfl⟩ cert437 cert526
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked436 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018518989863795414254490404584585287105528728503199334911262466086971830484995334925795712 cert436 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018518989863795414254490404584585287105528728503199334911262466086971830484995334925795712 12755999711715846638824412707892119776561348778981942412038535621103409966546491086306279425 1018519111280601178362557337050954463575460393653626775669982544325247439166513160251326848 ⟨276, of_decide_eq_true rfl⟩ cert437 cert526 (by decide +kernel) checked437 checked526
/-- The coverage subtree at node 527; `checked527` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert527 : Certificate 303 598 1651 := (.reject ⟨769, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked527 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600139307599483573998103513887463581519853058858548985857 1018518989863795414254490404584585287057638242851140308087564121488524668496909737357558144 cert527 = true := by
  decide +kernel
/-- The coverage subtree at node 435; `checked435` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert435 : Certificate 303 598 1651 := .split ⟨175, of_decide_eq_true rfl⟩ cert436 cert527
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked435 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018518989863795414254490404584585287057638242851140308087564121488524668496909737357558144 cert435 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018518989863795414254490404584585287057638242851140308087564121488524668496909737357558144 12755999590299040874716345775425750600139307599483573998103513887463581519853058858548985857 1018518989863795414254490404584585287105528728503199334911262466086971830484995334925795712 ⟨175, of_decide_eq_true rfl⟩ cert436 cert527 (by decide +kernel) checked436 checked527
/-- The coverage subtree at node 528; `checked528` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert528 : Certificate 303 598 1651 := (.reject ⟨1105, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked528 : Certificate.checkMask projection candidates clauses 12755999590299042683967740108491304093388057874580075178623325943498947474389723384623398913 1018518989863793605003096071519031793760997482102580100744053720854711551972159613714907520 cert528 = true := by
  decide +kernel
/-- The coverage subtree at node 434; `checked434` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert434 : Certificate 303 598 1651 := .split ⟨250, of_decide_eq_true rfl⟩ cert435 cert528
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked434 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018518989863793605003096071519031793760997482102580100744053720854711551972159613714907520 cert434 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018518989863793605003096071519031793760997482102580100744053720854711551972159613714907520 12755999590299042683967740108491304093388057874580075178623325943498947474389723384623398913 1018518989863795414254490404584585287057638242851140308087564121488524668496909737357558144 ⟨250, of_decide_eq_true rfl⟩ cert435 cert528 (by decide +kernel) checked435 checked528
/-- The coverage subtree at node 529; `checked529` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert529 : Certificate 303 598 1651 := (.reject ⟨1099, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked529 : Certificate.checkMask projection candidates clauses 12755999590299040987794557921242347693422457161378299984238784942904747677647770143708413953 1018518989863793491924883925702434700429957434555795087785084320815098232189362730987241856 cert529 = true := by
  decide +kernel
/-- The coverage subtree at node 433; `checked433` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert433 : Certificate 303 598 1651 := .split ⟨246, of_decide_eq_true rfl⟩ cert434 cert529
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked433 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018518989863793491924883925702434700429957434555795087785084320815098232189362730987241856 cert433 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018518989863793491924883925702434700429957434555795087785084320815098232189362730987241856 12755999590299040987794557921242347693422457161378299984238784942904747677647770143708413953 1018518989863793605003096071519031793760997482102580100744053720854711551972159613714907520 ⟨246, of_decide_eq_true rfl⟩ cert434 cert529 (by decide +kernel) checked434 checked529
/-- The coverage subtree at node 530; `checked530` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert530 : Certificate 303 598 1651 := (.reject ⟨1095, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked530 : Certificate.checkMask projection candidates clauses 12755999590299040931255451848334049146756937137604907477759300242884941017756371702344581121 1018518989863793435385777852794136153764437410782402581305599620795291572297964289623409024 cert530 = true := by
  decide +kernel
/-- The coverage subtree at node 432; `checked432` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert432 : Certificate 303 598 1651 := .split ⟨245, of_decide_eq_true rfl⟩ cert433 cert530
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked432 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018518989863793435385777852794136153764437410782402581305599620795291572297964289623409024 cert432 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018518989863793435385777852794136153764437410782402581305599620795291572297964289623409024 12755999590299040931255451848334049146756937137604907477759300242884941017756371702344581121 1018518989863793491924883925702434700429957434555795087785084320815098232189362730987241856 ⟨245, of_decide_eq_true rfl⟩ cert433 cert530 (by decide +kernel) checked433 checked530
/-- The coverage subtree at node 531; `checked531` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert531 : Certificate 303 598 1651 := (.reject ⟨1091, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked531 : Certificate.checkMask projection candidates clauses 12755999590299040902985898811879899873424177125718211224519557892875037687810672481662664705 1018518989863793407116224816339986880431677398895706328065857270785388242352265068941492608 cert531 = true := by
  decide +kernel
/-- The coverage subtree at node 431; `checked431` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert431 : Certificate 303 598 1651 := .split ⟨244, of_decide_eq_true rfl⟩ cert432 cert531
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked431 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018518989863793407116224816339986880431677398895706328065857270785388242352265068941492608 cert431 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018518989863793407116224816339986880431677398895706328065857270785388242352265068941492608 12755999590299040902985898811879899873424177125718211224519557892875037687810672481662664705 1018518989863793435385777852794136153764437410782402581305599620795291572297964289623409024 ⟨244, of_decide_eq_true rfl⟩ cert432 cert531 (by decide +kernel) checked432 checked531
/-- The coverage subtree at node 532; `checked532` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert532 : Certificate 303 598 1651 := (.reject ⟨859, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked532 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425763154294887887193042642858661958197966562575862189049774081 1018518989863793407116224816339974326228206625534178656487010855452556037641376140872466816 cert532 = true := by
  decide +kernel
/-- The coverage subtree at node 430; `checked430` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert430 : Certificate 303 598 1651 := .split ⟨193, of_decide_eq_true rfl⟩ cert431 cert532
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked430 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018518989863793407116224816339974326228206625534178656487010855452556037641376140872466816 cert430 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018518989863793407116224816339974326228206625534178656487010855452556037641376140872466816 12755999590299040874716345775425763154294887887193042642858661958197966562575862189049774081 1018518989863793407116224816339986880431677398895706328065857270785388242352265068941492608 ⟨193, of_decide_eq_true rfl⟩ cert431 cert532 (by decide +kernel) checked431 checked532
/-- The coverage subtree at node 533; `checked533` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert533 : Certificate 303 598 1651 := (.reject ⟨674, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked533 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864975460004003841 1018518989863793407116224816339974326228206625534178656487010855452556037641373941849211264 cert533 = true := by
  decide +kernel
/-- The coverage subtree at node 429; `checked429` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert429 : Certificate 303 598 1651 := .split ⟨41, of_decide_eq_true rfl⟩ cert430 cert533
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked429 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018518989863793407116224816339974326228206625534178656487010855452556037641373941849211264 cert429 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018518989863793407116224816339974326228206625534178656487010855452556037641373941849211264 12755999590299040874716345775425750600091417113831514971279815542865134357864975460004003841 1018518989863793407116224816339974326228206625534178656487010855452556037641376140872466816 ⟨41, of_decide_eq_true rfl⟩ cert430 cert533 (by decide +kernel) checked430 checked533
/-- The coverage subtree at node 534; `checked534` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert534 : Certificate 303 598 1651 := (.reject ⟨474, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked534 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815622093296872129310854524698625 1018518989863793407116224816339974326228206625534178656487010776224393523377036348305260928 cert534 = true := by
  decide +kernel
/-- The coverage subtree at node 428; `checked428` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert428 : Certificate 303 598 1651 := .split ⟨96, of_decide_eq_true rfl⟩ cert429 cert534
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked428 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018518989863793407116224816339974326228206625534178656487010776224393523377036348305260928 cert428 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018518989863793407116224816339974326228206625534178656487010776224393523377036348305260928 12755999590299040874716345775425750600091417113831514971279815622093296872129310854524698625 1018518989863793407116224816339974326228206625534178656487010855452556037641373941849211264 ⟨96, of_decide_eq_true rfl⟩ cert429 cert534 (by decide +kernel) checked429 checked534
/-- The coverage subtree at node 535; `checked535` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert535 : Certificate 303 598 1651 := (.reject ⟨465, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked535 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815562672174986431057659366735873 1018518989863793407116224816339974326228206625534178656487010756417352894810951949919273344 cert535 = true := by
  decide +kernel
/-- The coverage subtree at node 427; `checked427` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert427 : Certificate 303 598 1651 := .split ⟨94, of_decide_eq_true rfl⟩ cert428 cert535
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked427 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018518989863793407116224816339974326228206625534178656487010756417352894810951949919273344 cert427 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018518989863793407116224816339974326228206625534178656487010756417352894810951949919273344 12755999590299040874716345775425750600091417113831514971279815562672174986431057659366735873 1018518989863793407116224816339974326228206625534178656487010776224393523377036348305260928 ⟨94, of_decide_eq_true rfl⟩ cert428 cert535 (by decide +kernel) checked428 checked535
/-- The coverage subtree at node 536; `checked536` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert536 : Certificate 303 598 1651 := (.reject ⟨425, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked536 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542884477170978807327776047105 1018518989863793407116224816339974326228206625534178656487010756398010081697117883123974528 cert536 = true := by
  decide +kernel
/-- The coverage subtree at node 426; `checked426` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert426 : Certificate 303 598 1651 := .split ⟨84, of_decide_eq_true rfl⟩ cert427 cert536
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked426 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018518989863793407116224816339974326228206625534178656487010756398010081697117883123974528 cert426 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018518989863793407116224816339974326228206625534178656487010756398010081697117883123974528 12755999590299040874716345775425750600091417113831514971279815542884477170978807327776047105 1018518989863793407116224816339974326228206625534178656487010756417352894810951949919273344 ⟨84, of_decide_eq_true rfl⟩ cert427 cert536 (by decide +kernel) checked427 checked536
/-- The coverage subtree at node 537; `checked537` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert537 : Certificate 303 598 1651 := (.reject ⟨193, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked537 : Certificate.checkMask projection candidates clauses 12755999590299504043073295040207444884031451865462928051218478105121292188201004913499308033 1018518989863330238759275551558280042288171873902765576548348194141852251361086230605414784 cert537 = true := by
  decide +kernel
/-- The coverage subtree at node 425; `checked425` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert425 : Certificate 303 598 1651 := .split ⟨258, of_decide_eq_true rfl⟩ cert426 cert537
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked425 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018518989863330238759275551558280042288171873902765576548348194141852251361086230605414784 cert425 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1018518989863330238759275551558280042288171873902765576548348194141852251361086230605414784 12755999590299504043073295040207444884031451865462928051218478105121292188201004913499308033 1018518989863793407116224816339974326228206625534178656487010756398010081697117883123974528 ⟨258, of_decide_eq_true rfl⟩ cert426 cert537 (by decide +kernel) checked426 checked537
/-- The coverage subtree at node 538; `checked538` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert538 : Certificate 303 598 1651 := (.reject ⟨234, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked538 : Certificate.checkMask projection candidates clauses 13774517578466283917850568619630439680617151310664483096597885767542325007746641614072446977 1001696087195625052707353590961762437677069797451230277969464661601479417877513716096 cert538 = true := by
  decide +kernel
/-- The coverage subtree at node 424; `checked424` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert424 : Certificate 303 598 1651 := .split ⟨299, of_decide_eq_true rfl⟩ cert425 cert538
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked424 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1001696087195625052707353590961762437677069797451230277969464661601479417877513716096 cert424 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 1001696087195625052707353590961762437677069797451230277969464661601479417877513716096 13774517578466283917850568619630439680617151310664483096597885767542325007746641614072446977 1018518989863330238759275551558280042288171873902765576548348194141852251361086230605414784 ⟨299, of_decide_eq_true rfl⟩ cert425 cert538 (by decide +kernel) checked425 checked538
/-- The coverage subtree at node 539; `checked539` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert539 : Certificate 303 598 1651 := (.reject ⟨232, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked539 : Certificate.checkMask projection candidates clauses 12755999620653242315743362508542342894208900030119121831469495562424703260035352717312131073 971341885754598035974236998667644954760782190591040597949905092699309038421182333312 cert539 = true := by
  decide +kernel
/-- The coverage subtree at node 423; `checked423` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert423 : Certificate 303 598 1651 := .split ⟨274, of_decide_eq_true rfl⟩ cert424 cert539
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked423 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 971341885754598035974236998667644954760782190591040597949905092699309038421182333312 cert423 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 971341885754598035974236998667644954760782190591040597949905092699309038421182333312 12755999620653242315743362508542342894208900030119121831469495562424703260035352717312131073 1001696087195625052707353590961762437677069797451230277969464661601479417877513716096 ⟨274, of_decide_eq_true rfl⟩ cert424 cert539 (by decide +kernel) checked424 checked539
/-- The coverage subtree at node 540; `checked540` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert540 : Certificate 303 598 1651 := (.reject ⟨231, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked540 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775631438669756567869100886119099484355987976341069170743899324417 971341885754598035974031310597979804005512819443220929136782250716104840938263757184 cert540 = true := by
  decide +kernel
/-- The coverage subtree at node 422; `checked422` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert422 : Certificate 303 598 1651 := .split ⟨207, of_decide_eq_true rfl⟩ cert423 cert540
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked422 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 971341885754598035974031310597979804005512819443220929136782250716104840938263757184 cert422 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 971341885754598035974031310597979804005512819443220929136782250716104840938263757184 12755999590299040874716345775631438669756567869100886119099484355987976341069170743899324417 971341885754598035974236998667644954760782190591040597949905092699309038421182333312 ⟨207, of_decide_eq_true rfl⟩ cert423 cert540 (by decide +kernel) checked423 checked540
/-- The coverage subtree at node 541; `checked541` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert541 : Certificate 303 598 1651 := (.reject ⟨230, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked541 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514981913639509144461341095429743223504897 971341885754598035974031310597979804005512819432587105170502923732874384456021000576 cert541 = true := by
  decide +kernel
/-- The coverage subtree at node 421; `checked421` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert421 : Certificate 303 598 1651 := .split ⟨123, of_decide_eq_true rfl⟩ cert422 cert541
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked421 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 971341885754598035974031310597979804005512819432587105170502923732874384456021000576 cert421 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 971341885754598035974031310597979804005512819432587105170502923732874384456021000576 12755999590299040874716345775425750600091417113831514981913639509144461341095429743223504897 971341885754598035974031310597979804005512819443220929136782250716104840938263757184 ⟨123, of_decide_eq_true rfl⟩ cert422 cert541 (by decide +kernel) checked422 checked541
/-- The coverage subtree at node 542; `checked542` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert542 : Certificate 303 598 1651 := (.reject ⟨227, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked542 : Certificate.checkMask projection candidates clauses 12755999590299040874716346196674917274320163905503625705961544818445515960061418278224658433 971341885754598035552782143923751057213840708697905375894922542130677939438777090432 cert542 = true := by
  decide +kernel
/-- The coverage subtree at node 420; `checked420` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert420 : Certificate 303 598 1651 := .split ⟨218, of_decide_eq_true rfl⟩ cert421 cert542
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked420 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 971341885754598035552782143923751057213840708697905375894922542130677939438777090432 cert420 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 971341885754598035552782143923751057213840708697905375894922542130677939438777090432 12755999590299040874716346196674917274320163905503625705961544818445515960061418278224658433 971341885754598035974031310597979804005512819432587105170502923732874384456021000576 ⟨218, of_decide_eq_true rfl⟩ cert421 cert542 (by decide +kernel) checked421 checked542
/-- The coverage subtree at node 543; `checked543` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert543 : Certificate 303 598 1651 := (.reject ⟨216, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked543 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973269570682881 971341885754598035552782143923751057213840708697905375894922542130677939430187155840 cert543 = true := by
  decide +kernel
/-- The coverage subtree at node 419; `checked419` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert419 : Certificate 303 598 1651 := .split ⟨33, of_decide_eq_true rfl⟩ cert420 cert543
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked419 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 971341885754598035552782143923751057213840708697905375894922542130677939430187155840 cert419 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 971341885754598035552782143923751057213840708697905375894922542130677939430187155840 12755999590299040874716345775425750600091417113831514971279815542865134357864973269570682881 971341885754598035552782143923751057213840708697905375894922542130677939438777090432 ⟨33, of_decide_eq_true rfl⟩ cert420 cert543 (by decide +kernel) checked420 checked543
/-- The coverage subtree at node 417; `checked417` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert417 : Certificate 303 598 1651 := .split ⟨190, of_decide_eq_true rfl⟩ cert418 cert419
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked417 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425749030815983267161324012332459740948530332276112144972120065 971341885754598035552782143923751057213840708697905375894922542130677939430187155840 cert417 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425749030815983267161324012332459740948530332276112144972120065 971341885754598035552782143923751057213840708697905375894922542130677939430187155840 12755999590299040874716345775425750600091417113831514971279815542865134357864973260980748289 971341885754598035552782145493026491060510899656852731696839146156266800546195784064 ⟨190, of_decide_eq_true rfl⟩ cert418 cert419 (by decide +kernel) checked418 checked419
/-- The coverage subtree at node 415; `checked415` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert415 : Certificate 303 598 1651 := .split ⟨52, of_decide_eq_true rfl⟩ cert416 cert417
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked415 : Certificate.checkMask projection candidates clauses 12755999590299040874716345775425749030815983267161324012332459740948530332271608545344749569 971341885754598035552782143923751057213840708697905375894922542130677939430187155840 cert415 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874716345775425749030815983267161324012332459740948530332271608545344749569 971341885754598035552782143923751057213840708697905375894922542130677939430187155840 12755999590299040874716345775425749030815983267161324012332459740948530332276112144972120065 971341885754598035552782143923751057213840708697905375894922542130682443029814526336 ⟨52, of_decide_eq_true rfl⟩ cert416 cert417 (by decide +kernel) checked416 checked417
/-- The coverage subtree at node 413; `checked413` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert413 : Certificate 303 598 1651 := .split ⟨235, of_decide_eq_true rfl⟩ cert414 cert415
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked413 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239830308351554355201 971341885754598035552782143923751057213840708697905375894922542130677939430187155840 cert413 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239830308351554355201 971341885754598035552782143923751057213840708697905375894922542130677939430187155840 12755999590299040874716345775425749030815983267161324012332459740948530332271608545344749569 971341885754653249523556468434050535260738924901524984766699905223119239623977550208 ⟨235, of_decide_eq_true rfl⟩ cert414 cert415 (by decide +kernel) checked414 checked415
/-- The coverage subtree at node 544; `checked544` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert544 : Certificate 303 598 1651 := (.reject ⟨31, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked544 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239830308351554355457 971341885754598035552782143923751057213840708697905375894922542130677939430187155584 cert544 = true := by
  decide +kernel
/-- The coverage subtree at node 412; `checked412` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert412 : Certificate 303 598 1651 := .split ⟨8, of_decide_eq_true rfl⟩ cert413 cert544
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked412 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239830308351554355201 971341885754598035552782143923751057213840708697905375894922542130677939430187155584 cert412 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239830308351554355201 971341885754598035552782143923751057213840708697905375894922542130677939430187155584 12755999590299040874661131804651424520516505220263107808712850869171167239830308351554355457 971341885754598035552782143923751057213840708697905375894922542130677939430187155840 ⟨8, of_decide_eq_true rfl⟩ cert413 cert544 (by decide +kernel) checked413 checked544
/-- The coverage subtree at node 545; `checked545` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert545 : Certificate 303 598 1651 := (.reject ⟨114, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked545 : Certificate.checkMask projection candidates clauses 12755999590299040874661132647149757868973998803607329278076309420331930444223198386042175489 971341885754598034710283810575293563630496487228541917343761778926285049395699335296 cert545 = true := by
  decide +kernel
/-- The coverage subtree at node 411; `checked411` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert411 : Certificate 303 598 1651 := .split ⟨219, of_decide_eq_true rfl⟩ cert412 cert545
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked411 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239830308351554355201 971341885754598034710283810575293563630496487228541917343761778926285049395699335296 cert411 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239830308351554355201 971341885754598034710283810575293563630496487228541917343761778926285049395699335296 12755999590299040874661132647149757868973998803607329278076309420331930444223198386042175489 971341885754598035552782143923751057213840708697905375894922542130677939430187155584 ⟨219, of_decide_eq_true rfl⟩ cert412 cert545 (by decide +kernel) checked412 checked545
/-- The coverage subtree at node 197; `checked197` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert197 : Certificate 303 598 1651 := .split ⟨50, of_decide_eq_true rfl⟩ cert198 cert411
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked197 : Certificate.checkMask projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 971341885754598034710283810575293563630496487228541917343761778926285049395699335296 cert197 = true := by
  exact Certificate.checkMask_split projection candidates clauses 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 971341885754598034710283810575293563630496487228541917343761778926285049395699335296 12755999590299040874661131804651424520516505220263107808712850869171167239830308351554355201 971341885754598034710283810575293563630496487228541917343761778926286175295606177920 ⟨50, of_decide_eq_true rfl⟩ cert198 cert411 (by decide +kernel) checked198 checked411
/-- The coverage subtree at node 195; `checked195` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert195 : Certificate 303 598 1651 := .split ⟨302, of_decide_eq_true rfl⟩ cert196 cert197
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked195 : Certificate.checkMask projection candidates clauses 4607855684961096529587349051013911876310631645599362806168289071753642040775835626913923073 971341885754598034710283810575293563630496487228541917343761778926285049395699335296 cert195 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4607855684961096529587349051013911876310631645599362806168289071753642040775835626913923073 971341885754598034710283810575293563630496487228541917343761778926285049395699335296 12755999590299040874661131804651424520516505220263107808712850869171167239829182451647512577 8148144876679830099671817463921323219499437205160232231086479141179304125338396220432924800 ⟨302, of_decide_eq_true rfl⟩ cert196 cert197 (by decide +kernel) checked196 checked197
/-- The coverage subtree at node 193; `checked193` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert193 : Certificate 303 598 1651 := .split ⟨116, of_decide_eq_true rfl⟩ cert194 cert195
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked193 : Certificate.checkMask projection candidates clauses 4607855684961096529587349051013911876310631645599362806085212322017084798719347685646401537 971341885754598034710283810575293563630496487228541917343761778926285049395699335296 cert193 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4607855684961096529587349051013911876310631645599362806085212322017084798719347685646401537 971341885754598034710283810575293563630496487228541917343761778926285049395699335296 4607855684961096529587349051013911876310631645599362806168289071753642040775835626913923073 971341885754598034710283810575293563630496487228624994093498336168341537336966856832 ⟨116, of_decide_eq_true rfl⟩ cert194 cert195 (by decide +kernel) checked194 checked195
/-- The coverage subtree at node 191; `checked191` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert191 : Certificate 303 598 1651 := .split ⟨301, of_decide_eq_true rfl⟩ cert192 cert193
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked191 : Certificate.checkMask projection candidates clauses 533783732292124357050457674195155554207694858267490304812931423308322199192674273279606785 971341885754598034710283810575293563630496487228541917343761778926285049395699335296 cert191 = true := by
  exact Certificate.checkMask_split projection candidates clauses 533783732292124357050457674195155554207694858267490304812931423308322199192674273279606785 971341885754598034710283810575293563630496487228541917343761778926285049395699335296 4607855684961096529587349051013911876310631645599362806085212322017084798719347685646401537 4074072924010857927134926087102566897396500417828359729814198242470541525811722808066130048 ⟨301, of_decide_eq_true rfl⟩ cert192 cert193 (by decide +kernel) checked192 checked193
/-- The coverage subtree at node 546; `checked546` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert546 : Certificate 303 598 1651 := (.reject ⟨561, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked546 : Certificate.checkMask projection candidates clauses 533783732292124357050457674195155554207694858267490307471387414878153945000288393840295937 971341885754598034710283810575293563630496487225883461352191947180477435275138646144 cert546 = true := by
  decide +kernel
/-- The coverage subtree at node 190; `checked190` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert190 : Certificate 303 598 1651 := .split ⟨121, of_decide_eq_true rfl⟩ cert191 cert546
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked190 : Certificate.checkMask projection candidates clauses 533783732292124357050457674195155554207694858267490304812931423308322199192674273279606785 971341885754598034710283810575293563630496487225883461352191947180477435275138646144 cert190 = true := by
  exact Certificate.checkMask_split projection candidates clauses 533783732292124357050457674195155554207694858267490304812931423308322199192674273279606785 971341885754598034710283810575293563630496487225883461352191947180477435275138646144 533783732292124357050457674195155554207694858267490307471387414878153945000288393840295937 971341885754598034710283810575293563630496487228541917343761778926285049395699335296 ⟨121, of_decide_eq_true rfl⟩ cert191 cert546 (by decide +kernel) checked191 checked546
/-- The coverage subtree at node 547; `checked547` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert547 : Certificate 303 598 1651 := (.reject ⟨1246, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked547 : Certificate.checkMask projection candidates clauses 533784703626570469914993133926108965967148179470909830882692049214527068644816875883855873 7439641733499250552857163534110309293067699813700726285742311025292672534397056 cert547 = true := by
  decide +kernel
/-- The coverage subtree at node 189; `checked189` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert189 : Certificate 303 598 1651 := .split ⟨279, of_decide_eq_true rfl⟩ cert190 cert547
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked189 : Certificate.checkMask projection candidates clauses 533783732292124357050457674195155554207694858267490304812931423308322199192674273279606785 7439641733499250552857163534110309293067699813700726285742311025292672534397056 cert189 = true := by
  exact Certificate.checkMask_split projection candidates clauses 533783732292124357050457674195155554207694858267490304812931423308322199192674273279606785 7439641733499250552857163534110309293067699813700726285742311025292672534397056 533784703626570469914993133926108965967148179470909830882692049214527068644816875883855873 971341885754598034710283810575293563630496487225883461352191947180477435275138646144 ⟨279, of_decide_eq_true rfl⟩ cert190 cert547 (by decide +kernel) checked190 checked547
/-- The coverage subtree at node 548; `checked548` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert548 : Certificate 303 598 1651 := (.reject ⟨1165, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked548 : Certificate.checkMask projection candidates clauses 533783732292124357050459359191822251122682024955933243539848525629848607978454342255247361 7439641733497565556190466619123142604624761086783623964215902239512603558756480 cert548 = true := by
  decide +kernel
/-- The coverage subtree at node 188; `checked188` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert188 : Certificate 303 598 1651 := .split ⟨220, of_decide_eq_true rfl⟩ cert189 cert548
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked188 : Certificate.checkMask projection candidates clauses 533783732292124357050457674195155554207694858267490304812931423308322199192674273279606785 7439641733497565556190466619123142604624761086783623964215902239512603558756480 cert188 = true := by
  exact Certificate.checkMask_split projection candidates clauses 533783732292124357050457674195155554207694858267490304812931423308322199192674273279606785 7439641733497565556190466619123142604624761086783623964215902239512603558756480 533783732292124357050459359191822251122682024955933243539848525629848607978454342255247361 7439641733499250552857163534110309293067699813700726285742311025292672534397056 ⟨220, of_decide_eq_true rfl⟩ cert189 cert548 (by decide +kernel) checked189 checked548
/-- The coverage subtree at node 549; `checked549` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert549 : Certificate 303 598 1651 := (.reject ⟨61, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked549 : Certificate.checkMask projection candidates clauses 533783732292124357050457674195155554207694858267490304812931423308322199192674273280655361 7439641733497565556190466619123142604624761086783623964215902239512603557707904 cert549 = true := by
  decide +kernel
/-- The coverage subtree at node 187; `checked187` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert187 : Certificate 303 598 1651 := .split ⟨20, of_decide_eq_true rfl⟩ cert188 cert549
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked187 : Certificate.checkMask projection candidates clauses 533783732292124357050457674195155554207694858267490304812931423308322199192674273279606785 7439641733497565556190466619123142604624761086783623964215902239512603557707904 cert187 = true := by
  exact Certificate.checkMask_split projection candidates clauses 533783732292124357050457674195155554207694858267490304812931423308322199192674273279606785 7439641733497565556190466619123142604624761086783623964215902239512603557707904 533783732292124357050457674195155554207694858267490304812931423308322199192674273280655361 7439641733497565556190466619123142604624761086783623964215902239512603558756480 ⟨20, of_decide_eq_true rfl⟩ cert188 cert549 (by decide +kernel) checked188 checked549
/-- The coverage subtree at node 550; `checked550` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert550 : Certificate 303 598 1651 := (.reject ⟨1163, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked550 : Certificate.checkMask projection candidates clauses 533783732292124357050457674195155554207694858267490304812931423308322199192674273346715649 7439641733497565556190466619123142604624761086783623964215902239512603490599040 cert550 = true := by
  decide +kernel
/-- The coverage subtree at node 186; `checked186` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert186 : Certificate 303 598 1651 := .split ⟨26, of_decide_eq_true rfl⟩ cert187 cert550
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked186 : Certificate.checkMask projection candidates clauses 533783732292124357050457674195155554207694858267490304812931423308322199192674273279606785 7439641733497565556190466619123142604624761086783623964215902239512603490599040 cert186 = true := by
  exact Certificate.checkMask_split projection candidates clauses 533783732292124357050457674195155554207694858267490304812931423308322199192674273279606785 7439641733497565556190466619123142604624761086783623964215902239512603490599040 533783732292124357050457674195155554207694858267490304812931423308322199192674273346715649 7439641733497565556190466619123142604624761086783623964215902239512603557707904 ⟨26, of_decide_eq_true rfl⟩ cert187 cert550 (by decide +kernel) checked187 checked550
/-- The coverage subtree at node 551; `checked551` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert551 : Certificate 303 598 1651 := (.reject ⟨1114, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked551 : Certificate.checkMask projection candidates clauses 533783732292153305072767003244011446953947030244453622309097833449332063588676251562016769 7410693711188236507334573872870970627661443590617213823206037843510625208189056 cert551 = true := by
  decide +kernel
/-- The coverage subtree at node 185; `checked185` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert185 : Certificate 303 598 1651 := .split ⟨254, of_decide_eq_true rfl⟩ cert186 cert551
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked185 : Certificate.checkMask projection candidates clauses 533783732292124357050457674195155554207694858267490304812931423308322199192674273279606785 7410693711188236507334573872870970627661443590617213823206037843510625208189056 cert185 = true := by
  exact Certificate.checkMask_split projection candidates clauses 533783732292124357050457674195155554207694858267490304812931423308322199192674273279606785 7410693711188236507334573872870970627661443590617213823206037843510625208189056 533783732292153305072767003244011446953947030244453622309097833449332063588676251562016769 7439641733497565556190466619123142604624761086783623964215902239512603490599040 ⟨254, of_decide_eq_true rfl⟩ cert186 cert551 (by decide +kernel) checked186 checked551
/-- The coverage subtree at node 552; `checked552` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert552 : Certificate 303 598 1651 := (.reject ⟨1054, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked552 : Certificate.checkMask projection candidates clauses 533783732292124357050457674195155603247552165975933772280036292118216074992326183154876417 7410693711188236507334524833013662919217976123512345013312162043858715332919424 cert552 = true := by
  decide +kernel
/-- The coverage subtree at node 184; `checked184` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert184 : Certificate 303 598 1651 := .split ⟨185, of_decide_eq_true rfl⟩ cert185 cert552
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked184 : Certificate.checkMask projection candidates clauses 533783732292124357050457674195155554207694858267490304812931423308322199192674273279606785 7410693711188236507334524833013662919217976123512345013312162043858715332919424 cert184 = true := by
  exact Certificate.checkMask_split projection candidates clauses 533783732292124357050457674195155554207694858267490304812931423308322199192674273279606785 7410693711188236507334524833013662919217976123512345013312162043858715332919424 533783732292124357050457674195155603247552165975933772280036292118216074992326183154876417 7410693711188236507334573872870970627661443590617213823206037843510625208189056 ⟨185, of_decide_eq_true rfl⟩ cert185 cert552 (by decide +kernel) checked185 checked552
/-- The coverage subtree at node 553; `checked553` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert553 : Certificate 303 598 1651 := (.reject ⟨884, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked553 : Certificate.checkMask projection candidates clauses 533783732292124357050457674195356421463227232051933050074474068633637474566897122384019457 7410693711188236507133657577481289134775230861969699687996886669635866228506752 cert553 = true := by
  decide +kernel
/-- The coverage subtree at node 183; `checked183` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert183 : Certificate 303 598 1651 := .split ⟨197, of_decide_eq_true rfl⟩ cert184 cert553
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked183 : Certificate.checkMask projection candidates clauses 533783732292124357050457674195155554207694858267490304812931423308322199192674273279606785 7410693711188236507133657577481289134775230861969699687996886669635866228506752 cert183 = true := by
  exact Certificate.checkMask_split projection candidates clauses 533783732292124357050457674195155554207694858267490304812931423308322199192674273279606785 7410693711188236507133657577481289134775230861969699687996886669635866228506752 533783732292124357050457674195356421463227232051933050074474068633637474566897122384019457 7410693711188236507334524833013662919217976123512345013312162043858715332919424 ⟨197, of_decide_eq_true rfl⟩ cert184 cert553 (by decide +kernel) checked184 checked553
/-- The coverage subtree at node 554; `checked554` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert554 : Certificate 303 598 1651 := (.reject ⟨862, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked554 : Certificate.checkMask projection candidates clauses 533783732292124357050457674195180662614636404990545647970624253973986608614452129417658369 7410693711188236507108549170539742411719887704276869022332477247858010090455168 cert554 = true := by
  decide +kernel
/-- The coverage subtree at node 182; `checked182` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert182 : Certificate 303 598 1651 := .split ⟨194, of_decide_eq_true rfl⟩ cert183 cert554
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked182 : Certificate.checkMask projection candidates clauses 533783732292124357050457674195155554207694858267490304812931423308322199192674273279606785 7410693711188236507108549170539742411719887704276869022332477247858010090455168 cert182 = true := by
  exact Certificate.checkMask_split projection candidates clauses 533783732292124357050457674195155554207694858267490304812931423308322199192674273279606785 7410693711188236507108549170539742411719887704276869022332477247858010090455168 533783732292124357050457674195180662614636404990545647970624253973986608614452129417658369 7410693711188236507133657577481289134775230861969699687996886669635866228506752 ⟨194, of_decide_eq_true rfl⟩ cert183 cert554 (by decide +kernel) checked183 checked554
/-- The coverage subtree at node 555; `checked555` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert555 : Certificate 303 598 1651 := (.reject ⟨804, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked555 : Certificate.checkMask projection candidates clauses 533783732292124357050457674195155560337677021731045738246319531909558933667630762014015489 7410693711188236507108543040557578948164454270888760421095742772901521356046464 cert555 = true := by
  decide +kernel
/-- The coverage subtree at node 181; `checked181` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert181 : Certificate 303 598 1651 := .split ⟨182, of_decide_eq_true rfl⟩ cert182 cert555
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked181 : Certificate.checkMask projection candidates clauses 533783732292124357050457674195155554207694858267490304812931423308322199192674273279606785 7410693711188236507108543040557578948164454270888760421095742772901521356046464 cert181 = true := by
  exact Certificate.checkMask_split projection candidates clauses 533783732292124357050457674195155554207694858267490304812931423308322199192674273279606785 7410693711188236507108543040557578948164454270888760421095742772901521356046464 533783732292124357050457674195155560337677021731045738246319531909558933667630762014015489 7410693711188236507108549170539742411719887704276869022332477247858010090455168 ⟨182, of_decide_eq_true rfl⟩ cert182 cert555 (by decide +kernel) checked182 checked555
/-- The coverage subtree at node 556; `checked556` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert556 : Certificate 303 598 1651 := (.reject ⟨739, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked556 : Certificate.checkMask projection candidates clauses 533783732292124357050457674195155554207696319769127635715849626993154915475693929212149761 7410693711188236507108543040556117446527123367970556736263026489881865423503488 cert556 = true := by
  decide +kernel
/-- The coverage subtree at node 180; `checked180` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert180 : Certificate 303 598 1651 := .split ⟨160, of_decide_eq_true rfl⟩ cert181 cert556
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked180 : Certificate.checkMask projection candidates clauses 533783732292124357050457674195155554207694858267490304812931423308322199192674273279606785 7410693711188236507108543040556117446527123367970556736263026489881865423503488 cert180 = true := by
  exact Certificate.checkMask_split projection candidates clauses 533783732292124357050457674195155554207694858267490304812931423308322199192674273279606785 7410693711188236507108543040556117446527123367970556736263026489881865423503488 533783732292124357050457674195155554207696319769127635715849626993154915475693929212149761 7410693711188236507108543040557578948164454270888760421095742772901521356046464 ⟨160, of_decide_eq_true rfl⟩ cert181 cert556 (by decide +kernel) checked181 checked556
/-- The coverage subtree at node 557; `checked557` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert557 : Certificate 303 598 1651 := (.reject ⟨732, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked557 : Certificate.checkMask projection candidates clauses 533783732292124357050457674195155554207694949611342637994363811038624243960363001775390721 7410693711188236507108543040556026102674790186538169005960981722193136927719552 cert557 = true := by
  decide +kernel
/-- The coverage subtree at node 179; `checked179` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert179 : Certificate 303 598 1651 := .split ⟨156, of_decide_eq_true rfl⟩ cert180 cert557
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked179 : Certificate.checkMask projection candidates clauses 533783732292124357050457674195155554207694858267490304812931423308322199192674273279606785 7410693711188236507108543040556026102674790186538169005960981722193136927719552 cert179 = true := by
  exact Certificate.checkMask_split projection candidates clauses 533783732292124357050457674195155554207694858267490304812931423308322199192674273279606785 7410693711188236507108543040556026102674790186538169005960981722193136927719552 533783732292124357050457674195155554207694949611342637994363811038624243960363001775390721 7410693711188236507108543040556117446527123367970556736263026489881865423503488 ⟨156, of_decide_eq_true rfl⟩ cert180 cert557 (by decide +kernel) checked180 checked557
/-- The coverage subtree at node 558; `checked558` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert558 : Certificate 303 598 1651 := (.reject ⟨463, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked558 : Certificate.checkMask projection candidates clauses 533783732292124357050457674195155554207694858267490304812931428260082356334195372876103681 7410693711188236507108543040556026102674790186538164054200824580672037331222656 cert558 = true := by
  decide +kernel
/-- The coverage subtree at node 178; `checked178` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert178 : Certificate 303 598 1651 := .split ⟨92, of_decide_eq_true rfl⟩ cert179 cert558
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked178 : Certificate.checkMask projection candidates clauses 533783732292124357050457674195155554207694858267490304812931423308322199192674273279606785 7410693711188236507108543040556026102674790186538164054200824580672037331222656 cert178 = true := by
  exact Certificate.checkMask_split projection candidates clauses 533783732292124357050457674195155554207694858267490304812931423308322199192674273279606785 7410693711188236507108543040556026102674790186538164054200824580672037331222656 533783732292124357050457674195155554207694858267490304812931428260082356334195372876103681 7410693711188236507108543040556026102674790186538169005960981722193136927719552 ⟨92, of_decide_eq_true rfl⟩ cert179 cert558 (by decide +kernel) checked179 checked558
/-- The coverage subtree at node 559; `checked559` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert559 : Certificate 303 598 1651 := (.reject ⟨417, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked559 : Certificate.checkMask projection candidates clauses 533783732292124357050457674195155554207694858267490306142159419093238072096481333559951361 7410693711188236507108543040556026102674788857310168269284951676864977050878080 cert559 = true := by
  decide +kernel
/-- The coverage subtree at node 177; `checked177` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert177 : Certificate 303 598 1651 := .split ⟨120, of_decide_eq_true rfl⟩ cert178 cert559
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked177 : Certificate.checkMask projection candidates clauses 533783732292124357050457674195155554207694858267490304812931423308322199192674273279606785 7410693711188236507108543040556026102674788857310168269284951676864977050878080 cert177 = true := by
  exact Certificate.checkMask_split projection candidates clauses 533783732292124357050457674195155554207694858267490304812931423308322199192674273279606785 7410693711188236507108543040556026102674788857310168269284951676864977050878080 533783732292124357050457674195155554207694858267490306142159419093238072096481333559951361 7410693711188236507108543040556026102674790186538164054200824580672037331222656 ⟨120, of_decide_eq_true rfl⟩ cert178 cert559 (by decide +kernel) checked178 checked559
/-- The coverage subtree at node 560; `checked560` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert560 : Certificate 303 598 1651 := (.reject ⟨147, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked560 : Certificate.checkMask projection candidates clauses 533783732292124357050457674195155554207694858267490304812931423308322199192674273296384001 7410693711188236507108543040556026102674788857310168269284951676864977034100864 cert560 = true := by
  decide +kernel
/-- The coverage subtree at node 176; `checked176` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert176 : Certificate 303 598 1651 := .split ⟨24, of_decide_eq_true rfl⟩ cert177 cert560
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked176 : Certificate.checkMask projection candidates clauses 533783732292124357050457674195155554207694858267490304812931423308322199192674273279606785 7410693711188236507108543040556026102674788857310168269284951676864977034100864 cert176 = true := by
  exact Certificate.checkMask_split projection candidates clauses 533783732292124357050457674195155554207694858267490304812931423308322199192674273279606785 7410693711188236507108543040556026102674788857310168269284951676864977034100864 533783732292124357050457674195155554207694858267490304812931423308322199192674273296384001 7410693711188236507108543040556026102674788857310168269284951676864977050878080 ⟨24, of_decide_eq_true rfl⟩ cert177 cert560 (by decide +kernel) checked177 checked560
/-- The coverage subtree at node 174; `checked174` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert174 : Certificate 303 598 1651 := .split ⟨221, of_decide_eq_true rfl⟩ cert175 cert176
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked174 : Certificate.checkMask projection candidates clauses 533783732292124357050454304201822160377720524890604427359097218665269381621114135328325633 7410693711188236507108543040556026102674788857310168269284951676864977034100864 cert174 = true := by
  exact Certificate.checkMask_split projection candidates clauses 533783732292124357050454304201822160377720524890604427359097218665269381621114135328325633 7410693711188236507108543040556026102674788857310168269284951676864977034100864 533783732292124357050457674195155554207694858267490304812931423308322199192674273279606785 7410693711191606500441936870530359479560666311144372912337769248425114985382016 ⟨221, of_decide_eq_true rfl⟩ cert175 cert176 (by decide +kernel) checked175 checked176
/-- The coverage subtree at node 561; `checked561` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert561 : Certificate 303 598 1651 := (.reject ⟨59, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked561 : Certificate.checkMask projection candidates clauses 533783732299535050761642540708930703418276550993213706377698214763794666997620575625281537 65509838709172170759666300358536737144960 cert561 = true := by
  decide +kernel
/-- The coverage subtree at node 173; `checked173` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert173 : Certificate 303 598 1651 := .split ⟨262, of_decide_eq_true rfl⟩ cert174 cert561
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked173 : Certificate.checkMask projection candidates clauses 533783732292124357050454304201822160377720524890604427359097218665269381621114135328325633 65509838709172170759666300358536737144960 cert173 = true := by
  exact Certificate.checkMask_split projection candidates clauses 533783732292124357050454304201822160377720524890604427359097218665269381621114135328325633 65509838709172170759666300358536737144960 533783732299535050761642540708930703418276550993213706377698214763794666997620575625281537 7410693711188236507108543040556026102674788857310168269284951676864977034100864 ⟨262, of_decide_eq_true rfl⟩ cert174 cert561 (by decide +kernel) checked174 checked561
/-- The coverage subtree at node 171; `checked171` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert171 : Certificate 303 598 1651 := .split ⟨19, of_decide_eq_true rfl⟩ cert172 cert173
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked171 : Certificate.checkMask projection candidates clauses 533783732292124357050454304201822160377720524890604427359097218665269381621114135327801345 65509838709172170759666300358536737144960 cert171 = true := by
  exact Certificate.checkMask_split projection candidates clauses 533783732292124357050454304201822160377720524890604427359097218665269381621114135327801345 65509838709172170759666300358536737144960 533783732292124357050454304201822160377720524890604427359097218665269381621114135328325633 65509838709172170759666300358536737669248 ⟨19, of_decide_eq_true rfl⟩ cert172 cert173 (by decide +kernel) checked172 checked173
/-- The coverage subtree at node 169; `checked169` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert169 : Certificate 303 598 1651 := .split ⟨18, of_decide_eq_true rfl⟩ cert170 cert171
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked169 : Certificate.checkMask projection candidates clauses 533783732292124357050454304201822160377720524890604427359097218665269381621114135327539201 65509838709172170759666300358536737144960 cert169 = true := by
  exact Certificate.checkMask_split projection candidates clauses 533783732292124357050454304201822160377720524890604427359097218665269381621114135327539201 65509838709172170759666300358536737144960 533783732292124357050454304201822160377720524890604427359097218665269381621114135327801345 65509838709172170759666300358536737407104 ⟨18, of_decide_eq_true rfl⟩ cert170 cert171 (by decide +kernel) checked170 checked171
/-- The coverage subtree at node 562; `checked562` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert562 : Certificate 303 598 1651 := (.reject ⟨579, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked562 : Certificate.checkMask projection candidates clauses 533783732292124357050454304201822160377720524890604597500280679134501113308417851211644929 65339697525711701527934613054820853039232 cert562 = true := by
  decide +kernel
/-- The coverage subtree at node 168; `checked168` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert168 : Certificate 303 598 1651 := .split ⟨127, of_decide_eq_true rfl⟩ cert169 cert562
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked168 : Certificate.checkMask projection candidates clauses 533783732292124357050454304201822160377720524890604427359097218665269381621114135327539201 65339697525711701527934613054820853039232 cert168 = true := by
  exact Certificate.checkMask_split projection candidates clauses 533783732292124357050454304201822160377720524890604427359097218665269381621114135327539201 65339697525711701527934613054820853039232 533783732292124357050454304201822160377720524890604597500280679134501113308417851211644929 65509838709172170759666300358536737144960 ⟨127, of_decide_eq_true rfl⟩ cert169 cert562 (by decide +kernel) checked169 checked562
/-- The coverage subtree at node 563; `checked563` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert563 : Certificate 303 598 1651 := (.reject ⟨554, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked563 : Certificate.checkMask projection candidates clauses 533783732292124357050454304201822160377720524890604427525250718138383865734090017862582273 65339531372212228413450500078938317996160 cert563 = true := by
  decide +kernel
/-- The coverage subtree at node 167; `checked167` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert167 : Certificate 303 598 1651 := .split ⟨117, of_decide_eq_true rfl⟩ cert168 cert563
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked167 : Certificate.checkMask projection candidates clauses 533783732292124357050454304201822160377720524890604427359097218665269381621114135327539201 65339531372212228413450500078938317996160 cert167 = true := by
  exact Certificate.checkMask_split projection candidates clauses 533783732292124357050454304201822160377720524890604427359097218665269381621114135327539201 65339531372212228413450500078938317996160 533783732292124357050454304201822160377720524890604427525250718138383865734090017862582273 65339697525711701527934613054820853039232 ⟨117, of_decide_eq_true rfl⟩ cert168 cert563 (by decide +kernel) checked168 checked563
/-- The coverage subtree at node 564; `checked564` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert564 : Certificate 303 598 1651 := (.reject ⟨625, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked564 : Certificate.checkMask projection candidates clauses 533783732292124357050454304201822160377720524890626205430580158726931037595989768493072385 43561459889272166751794525203305152462976 cert564 = true := by
  decide +kernel
/-- The coverage subtree at node 166; `checked166` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert166 : Certificate 303 598 1651 := .split ⟨134, of_decide_eq_true rfl⟩ cert167 cert564
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked166 : Certificate.checkMask projection candidates clauses 533783732292124357050454304201822160377720524890604427359097218665269381621114135327539201 43561459889272166751794525203305152462976 cert166 = true := by
  exact Certificate.checkMask_split projection candidates clauses 533783732292124357050454304201822160377720524890604427359097218665269381621114135327539201 43561459889272166751794525203305152462976 533783732292124357050454304201822160377720524890626205430580158726931037595989768493072385 65339531372212228413450500078938317996160 ⟨134, of_decide_eq_true rfl⟩ cert167 cert564 (by decide +kernel) checked167 checked564
/-- The coverage subtree at node 565; `checked565` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert565 : Certificate 303 598 1651 := (.reject ⟨568, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked565 : Certificate.checkMask projection candidates clauses 533783732292124357050454304201822160377720524890604432676009201804932873236342376448917505 43556142977289027088302909975064031084672 cert565 = true := by
  decide +kernel
/-- The coverage subtree at node 165; `checked165` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert165 : Certificate 303 598 1651 := .split ⟨122, of_decide_eq_true rfl⟩ cert166 cert565
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked165 : Certificate.checkMask projection candidates clauses 533783732292124357050454304201822160377720524890604427359097218665269381621114135327539201 43556142977289027088302909975064031084672 cert165 = true := by
  exact Certificate.checkMask_split projection candidates clauses 533783732292124357050454304201822160377720524890604427359097218665269381621114135327539201 43556142977289027088302909975064031084672 533783732292124357050454304201822160377720524890604432676009201804932873236342376448917505 43561459889272166751794525203305152462976 ⟨122, of_decide_eq_true rfl⟩ cert166 cert565 (by decide +kernel) checked166 checked565
/-- The coverage subtree at node 566; `checked566` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert566 : Certificate 303 598 1651 := (.reject ⟨634, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked566 : Certificate.checkMask projection candidates clauses 533783732292124357050454304201822160377720524890647983502063098788592693570865401658605569 11408903764990960223797700018304 cert566 = true := by
  decide +kernel
/-- The coverage subtree at node 164; `checked164` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert164 : Certificate 303 598 1651 := .split ⟨135, of_decide_eq_true rfl⟩ cert165 cert566
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked164 : Certificate.checkMask projection candidates clauses 533783732292124357050454304201822160377720524890604427359097218665269381621114135327539201 11408903764990960223797700018304 cert164 = true := by
  exact Certificate.checkMask_split projection candidates clauses 533783732292124357050454304201822160377720524890604427359097218665269381621114135327539201 11408903764990960223797700018304 533783732292124357050454304201822160377720524890647983502063098788592693570865401658605569 43556142977289027088302909975064031084672 ⟨135, of_decide_eq_true rfl⟩ cert165 cert566 (by decide +kernel) checked165 checked566
/-- The coverage subtree at node 567; `checked567` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert567 : Certificate 303 598 1651 := (.reject ⟨506, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked567 : Certificate.checkMask projection candidates clauses 533783732292124357050454304201822160377720524890604427359107359870071207456326108953182209 1267698963165125011824074375296 cert567 = true := by
  decide +kernel
/-- The coverage subtree at node 163; `checked163` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert163 : Certificate 303 598 1651 := .split ⟨103, of_decide_eq_true rfl⟩ cert164 cert567
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked163 : Certificate.checkMask projection candidates clauses 533783732292124357050454304201822160377720524890604427359097218665269381621114135327539201 1267698963165125011824074375296 cert163 = true := by
  exact Certificate.checkMask_split projection candidates clauses 533783732292124357050454304201822160377720524890604427359097218665269381621114135327539201 1267698963165125011824074375296 533783732292124357050454304201822160377720524890604427359107359870071207456326108953182209 11408903764990960223797700018304 ⟨103, of_decide_eq_true rfl⟩ cert164 cert567 (by decide +kernel) checked164 checked567
/-- The coverage subtree at node 568; `checked568` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert568 : Certificate 303 598 1651 := (.reject ⟨482, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked568 : Certificate.checkMask projection candidates clauses 533783732292124357050454304201822160377720524890604427359098486315869609850515632030744577 48362936895610327371169920 cert568 = true := by
  decide +kernel
/-- The coverage subtree at node 162; `checked162` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert162 : Certificate 303 598 1651 := .split ⟨100, of_decide_eq_true rfl⟩ cert163 cert568
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked162 : Certificate.checkMask projection candidates clauses 533783732292124357050454304201822160377720524890604427359097218665269381621114135327539201 48362936895610327371169920 cert162 = true := by
  exact Certificate.checkMask_split projection candidates clauses 533783732292124357050454304201822160377720524890604427359097218665269381621114135327539201 48362936895610327371169920 533783732292124357050454304201822160377720524890604427359098486315869609850515632030744577 1267698963165125011824074375296 ⟨100, of_decide_eq_true rfl⟩ cert163 cert568 (by decide +kernel) checked163 checked568
/-- The coverage subtree at node 569; `checked569` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert569 : Certificate 303 598 1651 := (.reject ⟨53, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked569 : Certificate.checkMask projection candidates clauses 533783732292124357050454304201822160377720524890604427359097218665269381621114135327604737 48362936895610327371104384 cert569 = true := by
  decide +kernel
/-- The coverage subtree at node 161; `checked161` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert161 : Certificate 303 598 1651 := .split ⟨16, of_decide_eq_true rfl⟩ cert162 cert569
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked161 : Certificate.checkMask projection candidates clauses 533783732292124357050454304201822160377720524890604427359097218665269381621114135327539201 48362936895610327371104384 cert161 = true := by
  exact Certificate.checkMask_split projection candidates clauses 533783732292124357050454304201822160377720524890604427359097218665269381621114135327539201 48362936895610327371104384 533783732292124357050454304201822160377720524890604427359097218665269381621114135327604737 48362936895610327371169920 ⟨16, of_decide_eq_true rfl⟩ cert162 cert569 (by decide +kernel) checked162 checked569
/-- The coverage subtree at node 570; `checked570` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert570 : Certificate 303 598 1651 := (.reject ⟨24, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked570 : Certificate.checkMask projection candidates clauses 533783732292124357050454304201822160377720524890604427359097218665269381621114135327539329 48362936895610327371104256 cert570 = true := by
  decide +kernel
/-- The coverage subtree at node 160; `checked160` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert160 : Certificate 303 598 1651 := .split ⟨7, of_decide_eq_true rfl⟩ cert161 cert570
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked160 : Certificate.checkMask projection candidates clauses 533783732292124357050454304201822160377720524890604427359097218665269381621114135327539201 48362936895610327371104256 cert160 = true := by
  exact Certificate.checkMask_split projection candidates clauses 533783732292124357050454304201822160377720524890604427359097218665269381621114135327539201 48362936895610327371104256 533783732292124357050454304201822160377720524890604427359097218665269381621114135327539329 48362936895610327371104384 ⟨7, of_decide_eq_true rfl⟩ cert161 cert570 (by decide +kernel) checked161 checked570
/-- The coverage subtree at node 571; `checked571` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert571 : Certificate 303 598 1651 := (.reject ⟨386, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked571 : Certificate.checkMask projection candidates clauses 533783732292124357050454304201822160377720524890604427359097218674940788178031168725188609 38691530338693293973454848 cert571 = true := by
  decide +kernel
/-- The coverage subtree at node 159; `checked159` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert159 : Certificate 303 598 1651 := .split ⟨83, of_decide_eq_true rfl⟩ cert160 cert571
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked159 : Certificate.checkMask projection candidates clauses 533783732292124357050454304201822160377720524890604427359097218665269381621114135327539201 38691530338693293973454848 cert159 = true := by
  exact Certificate.checkMask_split projection candidates clauses 533783732292124357050454304201822160377720524890604427359097218665269381621114135327539201 38691530338693293973454848 533783732292124357050454304201822160377720524890604427359097218674940788178031168725188609 48362936895610327371104256 ⟨83, of_decide_eq_true rfl⟩ cert160 cert571 (by decide +kernel) checked160 checked571
/-- The coverage subtree at node 572; `checked572` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert572 : Certificate 303 598 1651 := (.reject ⟨335, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked572 : Certificate.checkMask projection candidates clauses 533783732292124357050454304201822160377720524890604427359097218665274103987597004972752897 38686807972210424328241152 cert572 = true := by
  decide +kernel
/-- The coverage subtree at node 158; `checked158` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert158 : Certificate 303 598 1651 := .split ⟨72, of_decide_eq_true rfl⟩ cert159 cert572
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked158 : Certificate.checkMask projection candidates clauses 533783732292124357050454304201822160377720524890604427359097218665269381621114135327539201 38686807972210424328241152 cert158 = true := by
  exact Certificate.checkMask_split projection candidates clauses 533783732292124357050454304201822160377720524890604427359097218665269381621114135327539201 38686807972210424328241152 533783732292124357050454304201822160377720524890604427359097218665274103987597004972752897 38691530338693293973454848 ⟨72, of_decide_eq_true rfl⟩ cert159 cert572 (by decide +kernel) checked159 checked572
/-- The coverage subtree at node 573; `checked573` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert573 : Certificate 303 598 1651 := (.reject ⟨277, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked573 : Certificate.checkMask projection candidates clauses 533783732292124357050454304201822160377720524890604427359097218665269382774035639934386177 38686806819288919721394176 cert573 = true := by
  decide +kernel
/-- The coverage subtree at node 157; `checked157` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert157 : Certificate 303 598 1651 := .split ⟨60, of_decide_eq_true rfl⟩ cert158 cert573
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked157 : Certificate.checkMask projection candidates clauses 533783732292124357050454304201822160377720524890604427359097218665269381621114135327539201 38686806819288919721394176 cert157 = true := by
  exact Certificate.checkMask_split projection candidates clauses 533783732292124357050454304201822160377720524890604427359097218665269381621114135327539201 38686806819288919721394176 533783732292124357050454304201822160377720524890604427359097218665269382774035639934386177 38686807972210424328241152 ⟨60, of_decide_eq_true rfl⟩ cert158 cert573 (by decide +kernel) checked158 checked573
/-- The coverage subtree at node 574; `checked574` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert574 : Certificate 303 598 1651 := (.reject ⟨42, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked574 : Certificate.checkMask projection candidates clauses 533783732292124357050454304201822160377720524890604427359097218665269381621114135327555585 38686806819288919721377792 cert574 = true := by
  decide +kernel
/-- The coverage subtree at node 156; `checked156` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert156 : Certificate 303 598 1651 := .split ⟨14, of_decide_eq_true rfl⟩ cert157 cert574
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked156 : Certificate.checkMask projection candidates clauses 533783732292124357050454304201822160377720524890604427359097218665269381621114135327539201 38686806819288919721377792 cert156 = true := by
  exact Certificate.checkMask_split projection candidates clauses 533783732292124357050454304201822160377720524890604427359097218665269381621114135327539201 38686806819288919721377792 533783732292124357050454304201822160377720524890604427359097218665269381621114135327555585 38686806819288919721394176 ⟨14, of_decide_eq_true rfl⟩ cert157 cert574 (by decide +kernel) checked157 checked574
/-- The coverage subtree at node 575; `checked575` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert575 : Certificate 303 598 1651 := (.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨231, of_decide_eq_true rfl⟩
(.reject ⟨117, of_decide_eq_true rfl⟩)
(.split ⟨219, of_decide_eq_true rfl⟩
(.reject ⟨151, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨269, of_decide_eq_true rfl⟩)
(.split ⟨244, of_decide_eq_true rfl⟩
(.reject ⟨144, of_decide_eq_true rfl⟩)
(.split ⟨299, of_decide_eq_true rfl⟩
(.reject ⟨271, of_decide_eq_true rfl⟩)
(.split ⟨260, of_decide_eq_true rfl⟩
(.reject ⟨282, of_decide_eq_true rfl⟩)
(.split ⟨179, of_decide_eq_true rfl⟩
(.reject ⟨104, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.reject ⟨136, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.reject ⟨137, of_decide_eq_true rfl⟩)
(.split ⟨151, of_decide_eq_true rfl⟩
(.reject ⟨163, of_decide_eq_true rfl⟩)
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨286, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨99, of_decide_eq_true rfl⟩)
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨92, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨100, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨60, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨94, of_decide_eq_true rfl⟩)
(.split ⟨296, of_decide_eq_true rfl⟩
(.reject ⟨148, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.reject ⟨287, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.reject ⟨288, of_decide_eq_true rfl⟩)
(.split ⟨64, of_decide_eq_true rfl⟩
(.reject ⟨289, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨290, of_decide_eq_true rfl⟩)
(.split ⟨131, of_decide_eq_true rfl⟩
(.reject ⟨291, of_decide_eq_true rfl⟩)
(.split ⟨156, of_decide_eq_true rfl⟩
(.reject ⟨293, of_decide_eq_true rfl⟩)
(.split ⟨175, of_decide_eq_true rfl⟩
(.reject ⟨294, of_decide_eq_true rfl⟩)
(.split ⟨229, of_decide_eq_true rfl⟩
(.reject ⟨295, of_decide_eq_true rfl⟩)
(.split ⟨222, of_decide_eq_true rfl⟩
(.reject ⟨301, of_decide_eq_true rfl⟩)
(.split ⟨239, of_decide_eq_true rfl⟩
(.reject ⟨305, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨309, of_decide_eq_true rfl⟩)
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨278, of_decide_eq_true rfl⟩)
(.split ⟨57, of_decide_eq_true rfl⟩
(.reject ⟨313, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨189, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.reject ⟨316, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨318, of_decide_eq_true rfl⟩)
(.split ⟨200, of_decide_eq_true rfl⟩
(.reject ⟨320, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨105, of_decide_eq_true rfl⟩)
(.split ⟨129, of_decide_eq_true rfl⟩
(.reject ⟨132, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨199, of_decide_eq_true rfl⟩
(.reject ⟨199, of_decide_eq_true rfl⟩)
(.split ⟨80, of_decide_eq_true rfl⟩
(.reject ⟨281, of_decide_eq_true rfl⟩)
(.split ⟨226, of_decide_eq_true rfl⟩
(.reject ⟨378, of_decide_eq_true rfl⟩)
(.split ⟨55, of_decide_eq_true rfl⟩
(.reject ⟨440, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨251, of_decide_eq_true rfl⟩)
(.split ⟨202, of_decide_eq_true rfl⟩
(.reject ⟨253, of_decide_eq_true rfl⟩)
(.split ⟨287, of_decide_eq_true rfl⟩
(.reject ⟨462, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨514, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨37, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨36, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨38, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨39, of_decide_eq_true rfl⟩)
(.split ⟨65, of_decide_eq_true rfl⟩
(.reject ⟨515, of_decide_eq_true rfl⟩)
(.split ⟨290, of_decide_eq_true rfl⟩
(.reject ⟨518, of_decide_eq_true rfl⟩)
(.split ⟨297, of_decide_eq_true rfl⟩
(.reject ⟨519, of_decide_eq_true rfl⟩)
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨521, of_decide_eq_true rfl⟩)
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨530, of_decide_eq_true rfl⟩)
(.split ⟨230, of_decide_eq_true rfl⟩
(.reject ⟨531, of_decide_eq_true rfl⟩)
(.split ⟨130, of_decide_eq_true rfl⟩
(.reject ⟨589, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨593, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨196, of_decide_eq_true rfl⟩)
(.split ⟨291, of_decide_eq_true rfl⟩
(.reject ⟨275, of_decide_eq_true rfl⟩)
(.split ⟨126, of_decide_eq_true rfl⟩
(.reject ⟨594, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨597, of_decide_eq_true rfl⟩)
(.split ⟨255, of_decide_eq_true rfl⟩
(.reject ⟨678, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨704, of_decide_eq_true rfl⟩)
(.split ⟨167, of_decide_eq_true rfl⟩
(.reject ⟨705, of_decide_eq_true rfl⟩)
(.split ⟨163, of_decide_eq_true rfl⟩
(.reject ⟨731, of_decide_eq_true rfl⟩)
(.split ⟨169, of_decide_eq_true rfl⟩
(.reject ⟨748, of_decide_eq_true rfl⟩)
(.split ⟨250, of_decide_eq_true rfl⟩
(.reject ⟨769, of_decide_eq_true rfl⟩)
(.split ⟨180, of_decide_eq_true rfl⟩
(.reject ⟨780, of_decide_eq_true rfl⟩)
(.split ⟨204, of_decide_eq_true rfl⟩
(.reject ⟨783, of_decide_eq_true rfl⟩)
(.split ⟨237, of_decide_eq_true rfl⟩
(.reject ⟨785, of_decide_eq_true rfl⟩)
(.split ⟨45, of_decide_eq_true rfl⟩
(.reject ⟨789, of_decide_eq_true rfl⟩)
(.split ⟨201, of_decide_eq_true rfl⟩
(.reject ⟨200, of_decide_eq_true rfl⟩)
(.split ⟨82, of_decide_eq_true rfl⟩
(.reject ⟨827, of_decide_eq_true rfl⟩)
(.split ⟨97, of_decide_eq_true rfl⟩
(.reject ⟨380, of_decide_eq_true rfl⟩)
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨928, of_decide_eq_true rfl⟩)
(.split ⟨56, of_decide_eq_true rfl⟩
(.reject ⟨940, of_decide_eq_true rfl⟩)
(.split ⟨181, of_decide_eq_true rfl⟩
(.reject ⟨941, of_decide_eq_true rfl⟩)
(.split ⟨241, of_decide_eq_true rfl⟩
(.reject ⟨945, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨990, of_decide_eq_true rfl⟩)
(.split ⟨274, of_decide_eq_true rfl⟩
(.reject ⟨992, of_decide_eq_true rfl⟩)
(.split ⟨245, of_decide_eq_true rfl⟩
(.reject ⟨202, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨997, of_decide_eq_true rfl⟩)
(.split ⟨238, of_decide_eq_true rfl⟩
(.reject ⟨300, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.reject ⟨939, of_decide_eq_true rfl⟩)
(.split ⟨5, of_decide_eq_true rfl⟩
(.reject ⟨944, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨1006, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.reject ⟨451, of_decide_eq_true rfl⟩)
(.split ⟨263, of_decide_eq_true rfl⟩
(.reject ⟨1015, of_decide_eq_true rfl⟩)
(.split ⟨218, of_decide_eq_true rfl⟩
(.reject ⟨1105, of_decide_eq_true rfl⟩)
(.split ⟨228, of_decide_eq_true rfl⟩
(.reject ⟨1128, of_decide_eq_true rfl⟩)
(.split ⟨276, of_decide_eq_true rfl⟩
(.reject ⟨1211, of_decide_eq_true rfl⟩)
(.split ⟨207, of_decide_eq_true rfl⟩
(.reject ⟨1214, of_decide_eq_true rfl⟩)
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1218, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1219, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨1220, of_decide_eq_true rfl⟩)
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨476, of_decide_eq_true rfl⟩)
(.split ⟨225, of_decide_eq_true rfl⟩
(.reject ⟨1221, of_decide_eq_true rfl⟩)
(.split ⟨271, of_decide_eq_true rfl⟩
(.reject ⟨1223, of_decide_eq_true rfl⟩)
(.split ⟨272, of_decide_eq_true rfl⟩
(.reject ⟨1224, of_decide_eq_true rfl⟩)
(.split ⟨277, of_decide_eq_true rfl⟩
(.reject ⟨1225, of_decide_eq_true rfl⟩)
(.split ⟨282, of_decide_eq_true rfl⟩
(.reject ⟨1295, of_decide_eq_true rfl⟩)
(.split ⟨261, of_decide_eq_true rfl⟩
(.reject ⟨1255, of_decide_eq_true rfl⟩)
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.split ⟨134, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨198, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨213, of_decide_eq_true rfl⟩
(.split ⟨235, of_decide_eq_true rfl⟩
(.split ⟨242, of_decide_eq_true rfl⟩
(.split ⟨254, of_decide_eq_true rfl⟩
(.split ⟨262, of_decide_eq_true rfl⟩
(.split ⟨221, of_decide_eq_true rfl⟩
(.reject ⟨66, of_decide_eq_true rfl⟩)
(.split ⟨123, of_decide_eq_true rfl⟩
(.reject ⟨321, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨185, of_decide_eq_true rfl⟩
(.split ⟨283, of_decide_eq_true rfl⟩
(.split ⟨217, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨1184, of_decide_eq_true rfl⟩)
(.split ⟨279, of_decide_eq_true rfl⟩
(.split ⟨301, of_decide_eq_true rfl⟩
(.reject ⟨1573, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨134, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨145, of_decide_eq_true rfl⟩)
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨302, of_decide_eq_true rfl⟩
(.reject ⟨1621, of_decide_eq_true rfl⟩)
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨298, of_decide_eq_true rfl⟩)
(.split ⟨182, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨191, of_decide_eq_true rfl⟩
(.split ⟨58, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨434, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨595, of_decide_eq_true rfl⟩)
(.reject ⟨467, of_decide_eq_true rfl⟩))
(.reject ⟨471, of_decide_eq_true rfl⟩)))
(.reject ⟨306, of_decide_eq_true rfl⟩))
(.reject ⟨262, of_decide_eq_true rfl⟩))
(.reject ⟨24, of_decide_eq_true rfl⟩))
(.reject ⟨384, of_decide_eq_true rfl⟩))
(.reject ⟨319, of_decide_eq_true rfl⟩)))
(.reject ⟨57, of_decide_eq_true rfl⟩))
(.reject ⟨40, of_decide_eq_true rfl⟩))
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.reject ⟨482, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨16, of_decide_eq_true rfl⟩)
(.split ⟨168, of_decide_eq_true rfl⟩
(.reject ⟨19, of_decide_eq_true rfl⟩)
(.split ⟨194, of_decide_eq_true rfl⟩
(.reject ⟨20, of_decide_eq_true rfl⟩)
(.split ⟨197, of_decide_eq_true rfl⟩
(.reject ⟨21, of_decide_eq_true rfl⟩)
(.split ⟨83, of_decide_eq_true rfl⟩
(.reject ⟨24, of_decide_eq_true rfl⟩)
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨61, of_decide_eq_true rfl⟩)
(.split ⟨220, of_decide_eq_true rfl⟩
(.reject ⟨87, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨388, of_decide_eq_true rfl⟩)
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨58, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.reject ⟨393, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨394, of_decide_eq_true rfl⟩)
(.split ⟨246, of_decide_eq_true rfl⟩
(.reject ⟨203, of_decide_eq_true rfl⟩)
(.split ⟨96, of_decide_eq_true rfl⟩
(.reject ⟨395, of_decide_eq_true rfl⟩)
(.split ⟨152, of_decide_eq_true rfl⟩
(.reject ⟨398, of_decide_eq_true rfl⟩)
(.split ⟨154, of_decide_eq_true rfl⟩
(.reject ⟨399, of_decide_eq_true rfl⟩)
(.split ⟨160, of_decide_eq_true rfl⟩
(.reject ⟨400, of_decide_eq_true rfl⟩)
(.split ⟨256, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨251, of_decide_eq_true rfl⟩
(.reject ⟨407, of_decide_eq_true rfl⟩)
(.split ⟨270, of_decide_eq_true rfl⟩
(.reject ⟨408, of_decide_eq_true rfl⟩)
(.split ⟨280, of_decide_eq_true rfl⟩
(.reject ⟨409, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.reject ⟨413, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨10, of_decide_eq_true rfl⟩)
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨85, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨466, of_decide_eq_true rfl⟩)
(.split ⟨300, of_decide_eq_true rfl⟩
(.reject ⟨68, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.reject ⟨467, of_decide_eq_true rfl⟩)
(.split ⟨232, of_decide_eq_true rfl⟩
(.reject ⟨469, of_decide_eq_true rfl⟩)
(.split ⟨124, of_decide_eq_true rfl⟩
(.accept ⟨596, of_decide_eq_true rfl⟩)
(.reject ⟨472, of_decide_eq_true rfl⟩)))))))))))))))))))))
(.reject ⟨389, of_decide_eq_true rfl⟩)))))
(.reject ⟨29, of_decide_eq_true rfl⟩))))))))
(.reject ⟨336, of_decide_eq_true rfl⟩))))
(.reject ⟨814, of_decide_eq_true rfl⟩)))))
(.reject ⟨1245, of_decide_eq_true rfl⟩)))
(.reject ⟨994, of_decide_eq_true rfl⟩))
(.reject ⟨815, of_decide_eq_true rfl⟩))
(.reject ⟨569, of_decide_eq_true rfl⟩))
(.reject ⟨463, of_decide_eq_true rfl⟩))))
(.reject ⟨1138, of_decide_eq_true rfl⟩))
(.reject ⟨1114, of_decide_eq_true rfl⟩))
(.reject ⟨1070, of_decide_eq_true rfl⟩))
(.reject ⟨1058, of_decide_eq_true rfl⟩))
(.reject ⟨933, of_decide_eq_true rfl⟩))
(.reject ⟨929, of_decide_eq_true rfl⟩))
(.reject ⟨459, of_decide_eq_true rfl⟩))
(.reject ⟨47, of_decide_eq_true rfl⟩))
(.reject ⟨888, of_decide_eq_true rfl⟩))
(.reject ⟨579, of_decide_eq_true rfl⟩))
(.reject ⟨625, of_decide_eq_true rfl⟩))
(.reject ⟨632, of_decide_eq_true rfl⟩))
(.reject ⟨563, of_decide_eq_true rfl⟩))
(.reject ⟨560, of_decide_eq_true rfl⟩))
(.reject ⟨339, of_decide_eq_true rfl⟩))
(.reject ⟨556, of_decide_eq_true rfl⟩))
(.reject ⟨528, of_decide_eq_true rfl⟩))
(.reject ⟨417, of_decide_eq_true rfl⟩))
(.reject ⟨242, of_decide_eq_true rfl⟩))
(.reject ⟨240, of_decide_eq_true rfl⟩))
(.reject ⟨71, of_decide_eq_true rfl⟩))
(.reject ⟨1, of_decide_eq_true rfl⟩))
(.split ⟨254, of_decide_eq_true rfl⟩
(.reject ⟨114, of_decide_eq_true rfl⟩)
(.split ⟨235, of_decide_eq_true rfl⟩
(.reject ⟨115, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.reject ⟨197, of_decide_eq_true rfl⟩)
(.split ⟨154, of_decide_eq_true rfl⟩
(.reject ⟨214, of_decide_eq_true rfl⟩)
(.split ⟨168, of_decide_eq_true rfl⟩
(.reject ⟨183, of_decide_eq_true rfl⟩)
(.split ⟨190, of_decide_eq_true rfl⟩
(.reject ⟨215, of_decide_eq_true rfl⟩)
(.split ⟨198, of_decide_eq_true rfl⟩
(.reject ⟨224, of_decide_eq_true rfl⟩)
(.split ⟨83, of_decide_eq_true rfl⟩
(.reject ⟨232, of_decide_eq_true rfl⟩)
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨262, of_decide_eq_true rfl⟩
(.reject ⟨233, of_decide_eq_true rfl⟩)
(.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨18, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.reject ⟨234, of_decide_eq_true rfl⟩)
(.split ⟨100, of_decide_eq_true rfl⟩
(.reject ⟨384, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨388, of_decide_eq_true rfl⟩)
(.split ⟨58, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨221, of_decide_eq_true rfl⟩)
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨85, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.reject ⟨393, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨394, of_decide_eq_true rfl⟩)
(.split ⟨246, of_decide_eq_true rfl⟩
(.reject ⟨203, of_decide_eq_true rfl⟩)
(.split ⟨96, of_decide_eq_true rfl⟩
(.reject ⟨395, of_decide_eq_true rfl⟩)
(.split ⟨152, of_decide_eq_true rfl⟩
(.reject ⟨398, of_decide_eq_true rfl⟩)
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨219, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.reject ⟨50, of_decide_eq_true rfl⟩)
(.split ⟨160, of_decide_eq_true rfl⟩
(.reject ⟨400, of_decide_eq_true rfl⟩)
(.split ⟨194, of_decide_eq_true rfl⟩
(.reject ⟨402, of_decide_eq_true rfl⟩)
(.split ⟨197, of_decide_eq_true rfl⟩
(.reject ⟨403, of_decide_eq_true rfl⟩)
(.split ⟨256, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨251, of_decide_eq_true rfl⟩
(.reject ⟨116, of_decide_eq_true rfl⟩)
(.split ⟨270, of_decide_eq_true rfl⟩
(.reject ⟨408, of_decide_eq_true rfl⟩)
(.split ⟨280, of_decide_eq_true rfl⟩
(.reject ⟨409, of_decide_eq_true rfl⟩)
(.split ⟨134, of_decide_eq_true rfl⟩
(.reject ⟨465, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨466, of_decide_eq_true rfl⟩)
(.split ⟨300, of_decide_eq_true rfl⟩
(.reject ⟨68, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.reject ⟨467, of_decide_eq_true rfl⟩)
(.split ⟨232, of_decide_eq_true rfl⟩
(.reject ⟨469, of_decide_eq_true rfl⟩)
(.split ⟨124, of_decide_eq_true rfl⟩
(.accept ⟨597, of_decide_eq_true rfl⟩)
(.reject ⟨472, of_decide_eq_true rfl⟩)))))))))))))))))))))))))
(.reject ⟨336, of_decide_eq_true rfl⟩))))
(.reject ⟨58, of_decide_eq_true rfl⟩))
(.reject ⟨59, of_decide_eq_true rfl⟩)))
(.reject ⟨29, of_decide_eq_true rfl⟩))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
(.reject ⟨98, of_decide_eq_true rfl⟩)))))))))))
(.reject ⟨238, of_decide_eq_true rfl⟩))))
(.reject ⟨91, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked575 : Certificate.checkMask projection candidates clauses 533783732292124357050454304201822160377720524890604427359097218665270562212734852738842625 38685626227668202310074368 cert575 = true := by
  decide +kernel
/-- The coverage subtree at node 155; `checked155` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert155 : Certificate 303 598 1651 := .split ⟨70, of_decide_eq_true rfl⟩ cert156 cert575
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked155 : Certificate.checkMask projection candidates clauses 533783732292124357050454304201822160377720524890604427359097218665269381621114135327539201 38685626227668202310074368 cert155 = true := by
  exact Certificate.checkMask_split projection candidates clauses 533783732292124357050454304201822160377720524890604427359097218665269381621114135327539201 38685626227668202310074368 533783732292124357050454304201822160377720524890604427359097218665270562212734852738842625 38686806819288919721377792 ⟨70, of_decide_eq_true rfl⟩ cert156 cert575 (by decide +kernel) checked156 checked575
/-- The coverage subtree at node 153; `checked153` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert153 : Certificate 303 598 1651 := .split ⟨34, of_decide_eq_true rfl⟩ cert154 cert155
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked153 : Certificate.checkMask projection candidates clauses 533783732292124357050454304201822160377720524890604427359097218665269381621114118147670017 38685626227668202310074368 cert153 = true := by
  exact Certificate.checkMask_split projection candidates clauses 533783732292124357050454304201822160377720524890604427359097218665269381621114118147670017 38685626227668202310074368 533783732292124357050454304201822160377720524890604427359097218665269381621114135327539201 38685626227668219489943552 ⟨34, of_decide_eq_true rfl⟩ cert154 cert155 (by decide +kernel) checked154 checked155
/-- The coverage subtree at node 151; `checked151` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert151 : Certificate 303 598 1651 := .split ⟨252, of_decide_eq_true rfl⟩ cert152 cert153
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked151 : Certificate.checkMask projection candidates clauses 533783732292117120044876971939608187191157481896363597985055616130016915522113623577067521 38685626227668202310074368 cert151 = true := by
  exact Certificate.checkMask_split projection candidates clauses 533783732292117120044876971939608187191157481896363597985055616130016915522113623577067521 38685626227668202310074368 533783732292124357050454304201822160377720524890604427359097218665269381621114118147670017 7237005577332262213973186563042994240829374041602573938092326668696880676864 ⟨252, of_decide_eq_true rfl⟩ cert152 cert153 (by decide +kernel) checked152 checked153
/-- The coverage subtree at node 149; `checked149` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert149 : Certificate 303 598 1651 := .split ⟨243, of_decide_eq_true rfl⟩ cert150 cert151
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked149 : Certificate.checkMask projection candidates clauses 533783732292117105910100453712533550524777475953015471365184441125065250549264013236109313 38685626227668202310074368 cert149 = true := by
  exact Certificate.checkMask_split projection candidates clauses 533783732292117105910100453712533550524777475953015471365184441125065250549264013236109313 38685626227668202310074368 533783732292117120044876971939608187191157481896363597985055616130016915522113623577067521 14134776518227074636666380005943348126619871175043637291200517812651032576 ⟨243, of_decide_eq_true rfl⟩ cert150 cert151 (by decide +kernel) checked150 checked151
/-- The coverage subtree at node 147; `checked147` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert147 : Certificate 303 598 1651 := .split ⟨208, of_decide_eq_true rfl⟩ cert148 cert149
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked147 : Certificate.checkMask projection candidates clauses 533783732292117105910100453301157411194475965414273175725846814879381284140869047398957057 38685626227668202310074368 cert147 = true := by
  exact Certificate.checkMask_split projection candidates clauses 533783732292117105910100453301157411194475965414273175725846814879381284140869047398957057 38685626227668202310074368 533783732292117105910100453712533550524777475953015471365184441125065250549264013236109313 411376139330301510538742295639337626284369592636063168147226624 ⟨208, of_decide_eq_true rfl⟩ cert148 cert149 (by decide +kernel) checked148 checked149
/-- The coverage subtree at node 145; `checked145` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert145 : Certificate 303 598 1651 := .split ⟨162, of_decide_eq_true rfl⟩ cert146 cert147
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked145 : Certificate.checkMask projection candidates clauses 533783732292117105910100453301157411194470119407723852114174000140050419008790423668785153 38685626227668202310074368 cert145 = true := by
  exact Certificate.checkMask_split projection candidates clauses 533783732292117105910100453301157411194470119407723852114174000140050419008790423668785153 38685626227668202310074368 533783732292117105910100453301157411194475965414273175725846814879381284140869047398957057 5846006549323611672814778016491359746826040246272 ⟨162, of_decide_eq_true rfl⟩ cert146 cert147 (by decide +kernel) checked146 checked147
/-- The coverage subtree at node 143; `checked143` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert143 : Certificate 303 598 1651 := .split ⟨35, of_decide_eq_true rfl⟩ cert144 cert145
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked143 : Certificate.checkMask projection candidates clauses 533783732292117105910100453301157411194470119407723852114174000140050419008790389309046785 38685626227668202310074368 cert143 = true := by
  exact Certificate.checkMask_split projection candidates clauses 533783732292117105910100453301157411194470119407723852114174000140050419008790389309046785 38685626227668202310074368 533783732292117105910100453301157411194470119407723852114174000140050419008790423668785153 38685626227668236669812736 ⟨35, of_decide_eq_true rfl⟩ cert144 cert145 (by decide +kernel) checked144 checked145
/-- The coverage subtree at node 141; `checked141` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert141 : Certificate 303 598 1651 := .split ⟨288, of_decide_eq_true rfl⟩ cert142 cert143
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked141 : Certificate.checkMask projection candidates clauses 533286409055707319267945071053010590354369663256926504396733536163157259511777855933513729 38685626227668202310074368 cert141 = true := by
  exact Certificate.checkMask_split projection candidates clauses 533286409055707319267945071053010590354369663256926504396733536163157259511777855933513729 38685626227668202310074368 533783732292117105910100453301157411194470119407723852114174000140050419008790389309046785 497323236409786642155382248146820840100456150797347717440464015578785724680735685607424 ⟨288, of_decide_eq_true rfl⟩ cert142 cert143 (by decide +kernel) checked142 checked143
/-- The coverage subtree at node 139; `checked139` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert139 : Certificate 303 598 1651 := .split ⟨298, of_decide_eq_true rfl⟩ cert140 cert141
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked139 : Certificate.checkMask projection candidates clauses 24027414972085797700833648950666050091502564840442441737698423824561934570943679387664385 38685626227668202310074368 cert139 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24027414972085797700833648950666050091502564840442441737698423824561934570943679387664385 38685626227668202310074368 533286409055707319267945071053010590354369663256926504396733536163157259511777855933513729 509258994083621521567111422102344540262867098416484062659035112377280951168502378855923712 ⟨298, of_decide_eq_true rfl⟩ cert140 cert141 (by decide +kernel) checked140 checked141
/-- The coverage subtree at node 137; `checked137` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert137 : Certificate 303 598 1651 := .split ⟨38, of_decide_eq_true rfl⟩ cert138 cert139
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked137 : Certificate.checkMask projection candidates clauses 24027414972085797700833648950666050091502564840442441737698423824561934570943404509757441 38685626227668202310074368 cert137 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24027414972085797700833648950666050091502564840442441737698423824561934570943404509757441 38685626227668202310074368 24027414972085797700833648950666050091502564840442441737698423824561934570943679387664385 38685626227668477187981312 ⟨38, of_decide_eq_true rfl⟩ cert138 cert139 (by decide +kernel) checked138 checked139
/-- The coverage subtree at node 135; `checked135` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert135 : Certificate 303 598 1651 := .split ⟨144, of_decide_eq_true rfl⟩ cert136 cert137
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked135 : Certificate.checkMask projection candidates clauses 24027414972085797700833648950666050091502564818141696539167800683026216298295043003777025 38685626227668202310074368 cert135 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24027414972085797700833648950666050091502564818141696539167800683026216298295043003777025 38685626227668202310074368 24027414972085797700833648950666050091502564840442441737698423824561934570943404509757441 22300745198530623180221344500316563816054784 ⟨144, of_decide_eq_true rfl⟩ cert136 cert137 (by decide +kernel) checked136 checked137
/-- The coverage subtree at node 133; `checked133` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert133 : Certificate 303 598 1651 := .split ⟨284, of_decide_eq_true rfl⟩ cert134 cert135
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked133 : Certificate.checkMask projection candidates clauses 23996332269810186035698937560156873788996286308716862306827771684470393829731759667806209 38685626227668202310074368 cert133 = true := by
  exact Certificate.checkMask_split projection candidates clauses 23996332269810186035698937560156873788996286308716862306827771684470393829731759667806209 38685626227668202310074368 24027414972085797700833648950666050091502564818141696539167800683026216298295043003777025 31082702275611665134711390509176302506278509424834232340029037241448696231485646045184 ⟨284, of_decide_eq_true rfl⟩ cert134 cert135 (by decide +kernel) checked134 checked135
/-- The coverage subtree at node 131; `checked131` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert131 : Certificate 303 598 1651 := .split ⟨146, of_decide_eq_true rfl⟩ cert132 cert133
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked131 : Certificate.checkMask projection candidates clauses 23996332269810186035698937560156873788996286219513881512705279118327520739138313643884545 38685626227668202310074368 cert131 = true := by
  exact Certificate.checkMask_split projection candidates clauses 23996332269810186035698937560156873788996286219513881512705279118327520739138313643884545 38685626227668202310074368 23996332269810186035698937560156873788996286308716862306827771684470393829731759667806209 89202980794122492604828499318261648333996032 ⟨146, of_decide_eq_true rfl⟩ cert132 cert133 (by decide +kernel) checked132 checked133
/-- The coverage subtree at node 129; `checked129` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert129 : Certificate 303 598 1651 := .split ⟨143, of_decide_eq_true rfl⟩ cert130 cert131
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked129 : Certificate.checkMask projection candidates clauses 23996332269810186035698937560156873788996286208363508913439967547559661602814132890894337 38685626227668202310074368 cert129 = true := by
  exact Certificate.checkMask_split projection candidates clauses 23996332269810186035698937560156873788996286208363508913439967547559661602814132890894337 38685626227668202310074368 23996332269810186035698937560156873788996286219513881512705279118327520739138313643884545 11150372599265311609453485363992383063064576 ⟨143, of_decide_eq_true rfl⟩ cert130 cert131 (by decide +kernel) checked130 checked131
/-- The coverage subtree at node 127; `checked127` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert127 : Certificate 303 598 1651 := .split ⟨145, of_decide_eq_true rfl⟩ cert128 cert129
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked127 : Certificate.checkMask projection candidates clauses 23996332269810186035698937560156873788996286163762018516378721264488225057517409878933505 38685626227668202310074368 cert127 = true := by
  exact Certificate.checkMask_split projection candidates clauses 23996332269810186035698937560156873788996286163762018516378721264488225057517409878933505 38685626227668202310074368 23996332269810186035698937560156873788996286208363508913439967547559661602814132890894337 44601490397061246321757062772964925322035200 ⟨145, of_decide_eq_true rfl⟩ cert128 cert129 (by decide +kernel) checked128 checked129
/-- The coverage subtree at node 125; `checked125` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert125 : Certificate 303 598 1651 := .split ⟨139, of_decide_eq_true rfl⟩ cert126 cert127
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked125 : Certificate.checkMask projection candidates clauses 23996332269810186035698937560156873788996286163065120228924639291315233861497148581871617 38685626227668202310074368 cert125 = true := by
  exact Certificate.checkMask_split projection candidates clauses 23996332269810186035698937560156873788996286163065120228924639291315233861497148581871617 38685626227668202310074368 23996332269810186035698937560156873788996286163762018516378721264488225057517409878933505 696898287454082011858617423688463607136256 ⟨139, of_decide_eq_true rfl⟩ cert126 cert127 (by decide +kernel) checked126 checked127
/-- The coverage subtree at node 123; `checked123` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert123 : Certificate 303 598 1651 := .split ⟨141, of_decide_eq_true rfl⟩ cert124 cert125
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked123 : Certificate.checkMask projection candidates clauses 23996332269810186035698937560156873788996286160277527079108311398623269077416103393624065 38685626227668202310074368 cert123 = true := by
  exact Certificate.checkMask_split projection candidates clauses 23996332269810186035698937560156873788996286160277527079108311398623269077416103393624065 38685626227668202310074368 23996332269810186035698937560156873788996286163065120228924639291315233861497148581871617 2787593149816327931377591011749247498321920 ⟨141, of_decide_eq_true rfl⟩ cert124 cert125 (by decide +kernel) checked124 checked125
/-- The coverage subtree at node 121; `checked121` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert121 : Certificate 303 598 1651 := .split ⟨223, of_decide_eq_true rfl⟩ cert122 cert123
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked121 : Certificate.checkMask projection candidates clauses 23996332269810186035685457586823298469098952652734017263771492826411998791175551588499457 38685626227668202310074368 cert121 = true := by
  exact Certificate.checkMask_split projection candidates clauses 23996332269810186035685457586823298469098952652734017263771492826411998791175551588499457 38685626227668202310074368 23996332269810186035698937560156873788996286160277527079108311398623269077416103393624065 13479973333575319897333507543509815336818610896896513908754115198976 ⟨223, of_decide_eq_true rfl⟩ cert122 cert123 (by decide +kernel) checked122 checked123
/-- The coverage subtree at node 119; `checked119` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert119 : Certificate 303 598 1651 := .split ⟨264, of_decide_eq_true rfl⟩ cert120 cert121
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked119 : Certificate.checkMask projection candidates clauses 23996332240167411190932511558389126306874848242296901189367508432310857285149790400675841 38685626227668202310074368 cert119 = true := by
  exact Certificate.checkMask_split projection candidates clauses 23996332240167411190932511558389126306874848242296901189367508432310857285149790400675841 38685626227668202310074368 23996332269810186035685457586823298469098952652734017263771492826411998791175551588499457 29642774844752946028434172162224104410437116074403984432786767733693963497897984 ⟨264, of_decide_eq_true rfl⟩ cert120 cert121 (by decide +kernel) checked120 checked121
/-- The coverage subtree at node 117; `checked117` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert117 : Certificate 303 598 1651 := .split ⟨286, of_decide_eq_true rfl⟩ cert118 cert119
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked117 : Certificate.checkMask projection candidates clauses 23872001431064964530393665996352421096849734204597564260007392438087567410896657056792577 38685626227668202310074368 cert117 = true := by
  exact Certificate.checkMask_split projection candidates clauses 23872001431064964530393665996352421096849734204597564260007392438087567410896657056792577 38685626227668202310074368 23996332240167411190932511558389126306874848242296901189367508432310857285149790400675841 124330809102446660538845562036705210025114037699336929360116032908916101921335653957632 ⟨286, of_decide_eq_true rfl⟩ cert118 cert119 (by decide +kernel) checked118 checked119
/-- The coverage subtree at node 115; `checked115` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert115 : Certificate 303 598 1651 := .split ⟨110, of_decide_eq_true rfl⟩ cert116 cert117
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked115 : Certificate.checkMask projection candidates clauses 23872001431064964530393665996352421096849734204597564258709318223453860503764032974487553 38685626227668202310074368 cert115 = true := by
  exact Certificate.checkMask_split projection candidates clauses 23872001431064964530393665996352421096849734204597564258709318223453860503764032974487553 38685626227668202310074368 23872001431064964530393665996352421096849734204597564260007392438087567410896657056792577 1298074253319333134800826392379392 ⟨110, of_decide_eq_true rfl⟩ cert116 cert117 (by decide +kernel) checked116 checked117
/-- The coverage subtree at node 113; `checked113` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert113 : Certificate 303 598 1651 := .split ⟨265, of_decide_eq_true rfl⟩ cert114 cert115
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked113 : Certificate.checkMask projection candidates clauses 23872001371779414840887773939484076772401525383723332109901349435251577491712510598840321 38685626227668202310074368 cert113 = true := by
  exact Certificate.checkMask_split projection candidates clauses 23872001371779414840887773939484076772401525383723332109901349435251577491712510598840321 38685626227668202310074368 23872001431064964530393665996352421096849734204597564258709318223453860503764032974487553 59285549689505892056868344324448208820874232148807968826887909239719724685721600 ⟨265, of_decide_eq_true rfl⟩ cert114 cert115 (by decide +kernel) checked114 checked115
/-- The coverage subtree at node 111; `checked111` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert111 : Certificate 303 598 1651 := .split ⟨78, of_decide_eq_true rfl⟩ cert112 cert113
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked111 : Certificate.checkMask projection candidates clauses 23872001371779414840887773939484076772401525383723332109901349434949346036808853305163777 38685626227668202310074368 cert111 = true := by
  exact Certificate.checkMask_split projection candidates clauses 23872001371779414840887773939484076772401525383723332109901349434949346036808853305163777 38685626227668202310074368 23872001371779414840887773939484076772401525383723332109901349435251577491712510598840321 38987857682571859603750912 ⟨78, of_decide_eq_true rfl⟩ cert112 cert113 (by decide +kernel) checked112 checked113
/-- The coverage subtree at node 109; `checked109` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert109 : Certificate 303 598 1651 := .split ⟨108, of_decide_eq_true rfl⟩ cert110 cert111
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked109 : Certificate.checkMask projection candidates clauses 23872001371779414840887773939484076772401525383723332109576830881290919310025697284587521 38685626227668202310074368 cert109 = true := by
  exact Certificate.checkMask_split projection candidates clauses 23872001371779414840887773939484076772401525383723332109576830881290919310025697284587521 38685626227668202310074368 23872001371779414840887773939484076772401525383723332109901349434949346036808853305163777 324518592344052954451358330650624 ⟨108, of_decide_eq_true rfl⟩ cert110 cert111 (by decide +kernel) checked110 checked111
/-- The coverage subtree at node 107; `checked107` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert107 : Certificate 303 598 1651 := .split ⟨266, of_decide_eq_true rfl⟩ cert108 cert109
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked107 : Certificate.checkMask projection candidates clauses 23872001253208315461875989825747388123505107741974867811960893304886353285922652533293057 38685626227668202310074368 cert107 = true := by
  exact Certificate.checkMask_split projection candidates clauses 23872001253208315461875989825747388123505107741974867811960893304886353285922652533293057 38685626227668202310074368 23872001371779414840887773939484076772401525383723332109576830881290919310025697284587521 118571099379011784113736688648896417641748464297615937615090192251771247061368832 ⟨266, of_decide_eq_true rfl⟩ cert108 cert109 (by decide +kernel) checked108 checked109
/-- The coverage subtree at node 105; `checked105` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert105 : Certificate 303 598 1651 := .split ⟨37, of_decide_eq_true rfl⟩ cert106 cert107
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked105 : Certificate.checkMask projection candidates clauses 23872001253208315461875989825747388123505107741974867811960893304886353285922515094339585 38685626227668202310074368 cert105 = true := by
  exact Certificate.checkMask_split projection candidates clauses 23872001253208315461875989825747388123505107741974867811960893304886353285922515094339585 38685626227668202310074368 23872001253208315461875989825747388123505107741974867811960893304886353285922652533293057 38685626227668339749027840 ⟨37, of_decide_eq_true rfl⟩ cert106 cert107 (by decide +kernel) checked106 checked107
/-- The coverage subtree at node 103; `checked103` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert103 : Certificate 303 598 1651 := .split ⟨39, of_decide_eq_true rfl⟩ cert104 cert105
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked103 : Certificate.checkMask projection candidates clauses 23872001253208315461875989825747388123505107741974867811960893304886353285921965338525697 38685626227668202310074368 cert103 = true := by
  exact Certificate.checkMask_split projection candidates clauses 23872001253208315461875989825747388123505107741974867811960893304886353285921965338525697 38685626227668202310074368 23872001253208315461875989825747388123505107741974867811960893304886353285922515094339585 38685626227668752065888256 ⟨39, of_decide_eq_true rfl⟩ cert104 cert105 (by decide +kernel) checked104 checked105
/-- The coverage subtree at node 101; `checked101` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert101 : Certificate 303 598 1651 := .split ⟨40, of_decide_eq_true rfl⟩ cert102 cert103
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked101 : Certificate.checkMask projection candidates clauses 23872001253208315461875989825747388123505107741974867811960893304886353285920865826897921 38685626227668202310074368 cert101 = true := by
  exact Certificate.checkMask_split projection candidates clauses 23872001253208315461875989825747388123505107741974867811960893304886353285920865826897921 38685626227668202310074368 23872001253208315461875989825747388123505107741974867811960893304886353285921965338525697 38685626227669301821702144 ⟨40, of_decide_eq_true rfl⟩ cert102 cert103 (by decide +kernel) checked102 checked103
/-- The coverage subtree at node 99; `checked99` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert99 : Certificate 303 598 1651 := .split ⟨54, of_decide_eq_true rfl⟩ cert100 cert101
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked99 : Certificate.checkMask projection candidates clauses 23872001253208315461875989825747388123505107741974867811960893304886353267906467317415937 38685626227668202310074368 cert99 = true := by
  exact Certificate.checkMask_split projection candidates clauses 23872001253208315461875989825747388123505107741974867811960893304886353267906467317415937 38685626227668202310074368 23872001253208315461875989825747388123505107741974867811960893304886353285920865826897921 38685626245682600819556352 ⟨54, of_decide_eq_true rfl⟩ cert100 cert101 (by decide +kernel) checked100 checked101
/-- The coverage subtree at node 97; `checked97` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert97 : Certificate 303 598 1651 := .split ⟨153, of_decide_eq_true rfl⟩ cert98 cert99
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked97 : Certificate.checkMask projection candidates clauses 23872001253208315461875989825747388123505096323993326164281844838598597671945376255442945 38685626227668202310074368 cert97 = true := by
  exact Certificate.checkMask_split projection candidates clauses 23872001253208315461875989825747388123505096323993326164281844838598597671945376255442945 38685626227668202310074368 23872001253208315461875989825747388123505107741974867811960893304886353267906467317415937 11417981541647679048504973381823629293372047360 ⟨153, of_decide_eq_true rfl⟩ cert98 cert99 (by decide +kernel) checked98 checked99
/-- The coverage subtree at node 95; `checked95` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert95 : Certificate 303 598 1651 := .split ⟨227, of_decide_eq_true rfl⟩ cert96 cert97
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked95 : Certificate.checkMask projection candidates clauses 23872001253208315461660310252410183005147760203297169118892747683218273092096547373449217 38685626227668202310074368 cert95 = true := by
  exact Certificate.checkMask_split projection candidates clauses 23872001253208315461660310252410183005147760203297169118892747683218273092096547373449217 38685626227668202310074368 23872001253208315461875989825747388123505096323993326164281844838598597671945376255442945 215679573337205118357336120696157045389097194065950807517031192068096 ⟨227, of_decide_eq_true rfl⟩ cert96 cert97 (by decide +kernel) checked96 checked97
/-- The coverage subtree at node 93; `checked93` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert93 : Certificate 303 598 1651 := .split ⟨210, of_decide_eq_true rfl⟩ cert94 cert95
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked93 : Certificate.checkMask projection candidates clauses 23872001253208315461660308606905625683941718048327986561542242700482407458516684024840193 38685626227668202310074368 cert93 = true := by
  exact Certificate.checkMask_split projection candidates clauses 23872001253208315461660308606905625683941718048327986561542242700482407458516684024840193 38685626227668202310074368 23872001253208315461660310252410183005147760203297169118892747683218273092096547373449217 1645504557321206042154969182557350505021421491861248065658683392 ⟨210, of_decide_eq_true rfl⟩ cert94 cert95 (by decide +kernel) checked94 checked95
/-- The coverage subtree at node 91; `checked91` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert91 : Certificate 303 598 1651 := .split ⟨209, of_decide_eq_true rfl⟩ cert92 cert93
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked91 : Certificate.checkMask projection candidates clauses 23872001253208315461660307784153347023338696970843395282866990209114474641726752350535681 38685626227668202310074368 cert91 = true := by
  exact Certificate.checkMask_split projection candidates clauses 23872001253208315461660307784153347023338696970843395282866990209114474641726752350535681 38685626227668202310074368 23872001253208315461660308606905625683941718048327986561542242700482407458516684024840193 822752278660603021077484591278675252530053559044458133984378880 ⟨209, of_decide_eq_true rfl⟩ cert92 cert93 (by decide +kernel) checked92 checked93
/-- The coverage subtree at node 89; `checked89` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert89 : Certificate 303 598 1651 := .split ⟨81, of_decide_eq_true rfl⟩ cert90 cert91
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked89 : Certificate.checkMask projection candidates clauses 23872001253208315461660307784153347023338696970843395282866990206696623002497494001123329 38685626227668202310074368 cert89 = true := by
  exact Certificate.checkMask_split projection candidates clauses 23872001253208315461660307784153347023338696970843395282866990206696623002497494001123329 38685626227668202310074368 23872001253208315461660307784153347023338696970843395282866990209114474641726752350535681 41103477866897460659486720 ⟨81, of_decide_eq_true rfl⟩ cert90 cert91 (by decide +kernel) checked90 checked91
/-- The coverage subtree at node 87; `checked87` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert87 : Certificate 303 598 1651 := .split ⟨21, of_decide_eq_true rfl⟩ cert88 cert89
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked87 : Certificate.checkMask projection candidates clauses 23872001253208315461660307784153347023338696970843395282866990206696623002497493999026177 38685626227668202310074368 cert87 = true := by
  exact Certificate.checkMask_split projection candidates clauses 23872001253208315461660307784153347023338696970843395282866990206696623002497493999026177 38685626227668202310074368 23872001253208315461660307784153347023338696970843395282866990206696623002497494001123329 38685626227668202312171520 ⟨21, of_decide_eq_true rfl⟩ cert88 cert89 (by decide +kernel) checked88 checked89
/-- The coverage subtree at node 85; `checked85` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert85 : Certificate 303 598 1651 := .split ⟨278, of_decide_eq_true rfl⟩ cert86 cert87
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked85 : Certificate.checkMask projection candidates clauses 23871515585985259029392577918676641143612036369133632247986677253594188276426192696901633 38685626227668202310074368 cert85 = true := by
  exact Certificate.checkMask_split projection candidates clauses 23871515585985259029392577918676641143612036369133632247986677253594188276426192696901633 38685626227668202310074368 23872001253208315461660307784153347023338696970843395282866990206696623002497493999026177 485667223056432267729865476705879726660601709763034880312991788060953739503612198912 ⟨278, of_decide_eq_true rfl⟩ cert86 cert87 (by decide +kernel) checked86 checked87
/-- The coverage subtree at node 83; `checked83` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert83 : Certificate 303 598 1651 := .split ⟨215, of_decide_eq_true rfl⟩ cert84 cert85
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked83 : Certificate.checkMask projection candidates clauses 23871515585985259029392525262530806865018687410119790412770517806046488001870565541412865 38685626227668202310074368 cert83 = true := by
  exact Certificate.checkMask_split projection candidates clauses 23871515585985259029392525262530806865018687410119790412770517806046488001870565541412865 38685626227668202310074368 23871515585985259029392577918676641143612036369133632247986677253594188276426192696901633 52656145834278593348959013841835216159486233326502223829465563136 ⟨215, of_decide_eq_true rfl⟩ cert84 cert85 (by decide +kernel) checked84 checked85
/-- The coverage subtree at node 81; `checked81` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert81 : Certificate 303 598 1651 := .split ⟨216, of_decide_eq_true rfl⟩ cert82 cert83
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked81 : Certificate.checkMask projection candidates clauses 23871515585985259029392419950239138307831989492092106742338198910951087452759311230435329 38685626227668202310074368 cert81 = true := by
  exact Certificate.checkMask_split projection candidates clauses 23871515585985259029392419950239138307831989492092106742338198910951087452759311230435329 38685626227668202310074368 23871515585985259029392525262530806865018687410119790412770517806046488001870565541412865 105312291668557186697918027683670432318933781026776779456621051904 ⟨216, of_decide_eq_true rfl⟩ cert82 cert83 (by decide +kernel) checked82 checked83
/-- The coverage subtree at node 79; `checked79` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert79 : Certificate 303 598 1651 := .split ⟨48, of_decide_eq_true rfl⟩ cert80 cert81
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked79 : Certificate.checkMask projection candidates clauses 23871515585985259029392419950239138307831989492092106742338198910951087452477836253724673 38685626227668202310074368 cert79 = true := by
  exact Certificate.checkMask_split projection candidates clauses 23871515585985259029392419950239138307831989492092106742338198910951087452477836253724673 38685626227668202310074368 23871515585985259029392419950239138307831989492092106742338198910951087452759311230435329 38685626227949677286785024 ⟨48, of_decide_eq_true rfl⟩ cert80 cert81 (by decide +kernel) checked80 checked81
/-- The coverage subtree at node 77; `checked77` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert77 : Certificate 303 598 1651 := .split ⟨233, of_decide_eq_true rfl⟩ cert78 cert79
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked77 : Certificate.checkMask projection candidates clauses 23871515585985259015588927256658010732962477767538055837435980966610314342152787806126081 38685626227668202310074368 cert77 = true := by
  exact Certificate.checkMask_split projection candidates clauses 23871515585985259015588927256658010732962477767538055837435980966610314342152787806126081 38685626227668202310074368 23871515585985259029392419950239138307831989492092106742338198910951087452477836253724673 13803492693581127574869511724554050904902217983026399337993250757672960 ⟨233, of_decide_eq_true rfl⟩ cert78 cert79 (by decide +kernel) checked78 checked79
/-- The coverage subtree at node 75; `checked75` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert75 : Certificate 303 598 1651 := .split ⟨253, of_decide_eq_true rfl⟩ cert76 cert77
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked75 : Certificate.checkMask projection candidates clauses 23871515585970785004434262732230064359836391779056397089352775896105382144151798664921089 38685626227668202310074368 cert75 = true := by
  exact Certificate.checkMask_split projection candidates clauses 23871515585970785004434262732230064359836391779056397089352775896105382144151798664921089 38685626227668202310074368 23871515585985259015588927256658010732962477767538055837435980966610314342152787806126081 14474011154664524427946373126085988481658748083205109190558425669191451279360 ⟨253, of_decide_eq_true rfl⟩ cert76 cert77 (by decide +kernel) checked76 checked77
/-- The coverage subtree at node 73; `checked73` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert73 : Certificate 303 598 1651 := .split ⟨109, of_decide_eq_true rfl⟩ cert74 cert75
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked73 : Certificate.checkMask projection candidates clauses 23871515585970785004434262732230064359836391779056397088703738788788528690585486623768577 38685626227668202310074368 cert73 = true := by
  exact Certificate.checkMask_split projection candidates clauses 23871515585970785004434262732230064359836391779056397088703738788788528690585486623768577 38685626227668202310074368 23871515585970785004434262732230064359836391779056397089352775896105382144151798664921089 649037146002479681234514351226880 ⟨109, of_decide_eq_true rfl⟩ cert74 cert75 (by decide +kernel) checked74 checked75
/-- The coverage subtree at node 71; `checked71` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert71 : Certificate 303 598 1651 := .split ⟨205, of_decide_eq_true rfl⟩ cert72 cert73
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked71 : Certificate.checkMask projection candidates clauses 23871515585970785004434262680808046943548702961713610133786535508078032889536115894124545 38685626227668202310074368 cert71 = true := by
  exact Certificate.checkMask_split projection candidates clauses 23871515585970785004434262680808046943548702961713610133786535508078032889536115894124545 38685626227668202310074368 23871515585970785004434262732230064359836391779056397088703738788788528690585486623768577 51422017416287688817342786954917203319396122028717573039718400 ⟨205, of_decide_eq_true rfl⟩ cert72 cert73 (by decide +kernel) checked72 checked73
/-- The coverage subtree at node 69; `checked69` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert69 : Certificate 303 598 1651 := .split ⟨183, of_decide_eq_true rfl⟩ cert70 cert71
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked69 : Certificate.checkMask projection candidates clauses 23871515585970785004434262680808034683584376034602743267010318305604563939623138425307137 38685626227668202310074368 cert69 = true := by
  exact Certificate.checkMask_split projection candidates clauses 23871515585970785004434262680808034683584376034602743267010318305604563939623138425307137 38685626227668202310074368 23871515585970785004434262680808046943548702961713610133786535508078032889536115894124545 12259964326927110866866776217241159095177581179778891776 ⟨183, of_decide_eq_true rfl⟩ cert70 cert71 (by decide +kernel) checked70 checked71
/-- The coverage subtree at node 67; `checked67` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert67 : Certificate 303 598 1651 := .split ⟨184, of_decide_eq_true rfl⟩ cert68 cert69
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked67 : Certificate.checkMask projection candidates clauses 23871515585970785004434262680808010163655722180381009533457883900657626039797183487672321 38685626227668202310074368 cert67 = true := by
  exact Certificate.checkMask_split projection candidates clauses 23871515585970785004434262680808010163655722180381009533457883900657626039797183487672321 38685626227668202310074368 23871515585970785004434262680808034683584376034602743267010318305604563939623138425307137 24519928653854221733733552434443632564127494157247709184 ⟨184, of_decide_eq_true rfl⟩ cert68 cert69 (by decide +kernel) checked68 checked69
/-- The coverage subtree at node 65; `checked65` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert65 : Certificate 303 598 1651 := .split ⟨49, of_decide_eq_true rfl⟩ cert66 cert67
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked65 : Certificate.checkMask projection candidates clauses 23871515585970785004434262680808010163655722180381009533457883900657626039234233534251009 38685626227668202310074368 cert65 = true := by
  exact Certificate.checkMask_split projection candidates clauses 23871515585970785004434262680808010163655722180381009533457883900657626039234233534251009 38685626227668202310074368 23871515585970785004434262680808010163655722180381009533457883900657626039797183487672321 38685626228231152263495680 ⟨49, of_decide_eq_true rfl⟩ cert66 cert67 (by decide +kernel) checked66 checked67
/-- The coverage subtree at node 63; `checked63` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert63 : Certificate 303 598 1651 := .split ⟨42, of_decide_eq_true rfl⟩ cert64 cert65
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked63 : Certificate.checkMask projection candidates clauses 23871515585970785004434262680808010163655722180381009533457883900657626039229835487739905 38685626227668202310074368 cert63 = true := by
  exact Certificate.checkMask_split projection candidates clauses 23871515585970785004434262680808010163655722180381009533457883900657626039229835487739905 38685626227668202310074368 23871515585970785004434262680808010163655722180381009533457883900657626039234233534251009 38685626227672600356585472 ⟨42, of_decide_eq_true rfl⟩ cert64 cert65 (by decide +kernel) checked64 checked65
/-- The coverage subtree at node 61; `checked61` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert61 : Certificate 303 598 1651 := .split ⟨214, of_decide_eq_true rfl⟩ cert62 cert63
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked61 : Certificate.checkMask projection candidates clauses 23871515585970785004434236352735093024359047700874088615849804176883775901952021909995521 38685626227668202310074368 cert61 = true := by
  exact Certificate.checkMask_split projection candidates clauses 23871515585970785004434236352735093024359047700874088615849804176883775901952021909995521 38685626227668202310074368 23871515585970785004434262680808010163655722180381009533457883900657626039229835487739905 26328072917139296674479506920917608079762459476364946015887818752 ⟨214, of_decide_eq_true rfl⟩ cert62 cert63 (by decide +kernel) checked62 checked63
/-- The coverage subtree at node 59; `checked59` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert59 : Certificate 303 598 1651 := .split ⟨267, of_decide_eq_true rfl⟩ cert60 cert61
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked59 : Certificate.checkMask projection candidates clauses 23871515348828586246410668125261715726566212417377160020617929024074643853745932407406593 38685626227668202310074368 cert59 = true := by
  exact Certificate.checkMask_split projection candidates clauses 23871515348828586246410668125261715726566212417377160020617929024074643853745932407406593 38685626227668202310074368 23871515585970785004434236352735093024359047700874088615849804176883775901952021909995521 237142198758023568227473377297792835283496928595231875191494758275874291812663296 ⟨267, of_decide_eq_true rfl⟩ cert60 cert61 (by decide +kernel) checked60 checked61
/-- The coverage subtree at node 57; `checked57` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert57 : Certificate 303 598 1651 := .split ⟨125, of_decide_eq_true rfl⟩ cert58 cert59
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked57 : Certificate.checkMask projection candidates clauses 23871515348828586246410668125261715726566212417377117485322063906766710931920003436380161 38685626227668202310074368 cert57 = true := by
  exact Certificate.checkMask_split projection candidates clauses 23871515348828586246410668125261715726566212417377117485322063906766710931920003436380161 38685626227668202310074368 23871515348828586246410668125261715726566212417377160020617929024074643853745932407406593 42535295865155993559149494131281100800 ⟨125, of_decide_eq_true rfl⟩ cert58 cert59 (by decide +kernel) checked58 checked59
/-- The coverage subtree at node 55; `checked55` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert55 : Certificate 303 598 1651 := .split ⟨176, of_decide_eq_true rfl⟩ cert56 cert57
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked55 : Certificate.checkMask projection candidates clauses 23871515348828586246410668125261715630785241113259063837925374709872386955748808299905025 38685626227668202310074368 cert55 = true := by
  exact Certificate.checkMask_split projection candidates clauses 23871515348828586246410668125261715630785241113259063837925374709872386955748808299905025 38685626227668202310074368 23871515348828586246410668125261715726566212417377117485322063906766710931920003436380161 95780971304118053647396689235579950203839397446549504 ⟨176, of_decide_eq_true rfl⟩ cert56 cert57 (by decide +kernel) checked56 checked57
/-- The coverage subtree at node 53; `checked53` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert53 : Certificate 303 598 1651 := .split ⟨249, of_decide_eq_true rfl⟩ cert54 cert55
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked53 : Certificate.checkMask projection candidates clauses 23871515348827681620713501592484968982464860738978960166170174392965828693373746478579713 38685626227668202310074368 cert53 = true := by
  exact Certificate.checkMask_split projection candidates clauses 23871515348827681620713501592484968982464860738978960166170174392965828693373746478579713 38685626227668202310074368 23871515348828586246410668125261715630785241113259063837925374709872386955748808299905025 904625697166532776746648320380374280103671755200355592184490043264131399680 ⟨249, of_decide_eq_true rfl⟩ cert54 cert55 (by decide +kernel) checked54 checked55
/-- The coverage subtree at node 51; `checked51` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert51 : Certificate 303 598 1651 := .split ⟨0, of_decide_eq_true rfl⟩ cert52 cert53
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked51 : Certificate.checkMask projection candidates clauses 23871515348827681620713501592484968982464860738978960166170174392965828693373746478579712 38685626227668202310074368 cert51 = true := by
  exact Certificate.checkMask_split projection candidates clauses 23871515348827681620713501592484968982464860738978960166170174392965828693373746478579712 38685626227668202310074368 23871515348827681620713501592484968982464860738978960166170174392965828693373746478579713 38685626227668202310074369 ⟨0, of_decide_eq_true rfl⟩ cert52 cert53 (by decide +kernel) checked52 checked53
/-- The coverage subtree at node 49; `checked49` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert49 : Certificate 303 598 1651 := .split ⟨174, of_decide_eq_true rfl⟩ cert50 cert51
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked49 : Certificate.checkMask projection candidates clauses 23871515348827681620713501592484968958519617912949446754321002093742247699330947694460928 38685626227668202310074368 cert49 = true := by
  exact Certificate.checkMask_split projection candidates clauses 23871515348827681620713501592484968958519617912949446754321002093742247699330947694460928 38685626227668202310074368 23871515348827681620713501592484968982464860738978960166170174392965828693373746478579712 23945242826029513411849172337909207221711001094193152 ⟨174, of_decide_eq_true rfl⟩ cert50 cert51 (by decide +kernel) checked50 checked51
/-- The coverage subtree at node 47; `checked47` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert47 : Certificate 303 598 1651 := .split ⟨236, of_decide_eq_true rfl⟩ cert48 cert49
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked47 : Certificate.checkMask projection candidates clauses 23871515348827681510285560043835948359563524116517039515103258539016062816730560113672192 38685626227668202310074368 cert47 = true := by
  exact Certificate.checkMask_split projection candidates clauses 23871515348827681510285560043835948359563524116517039515103258539016062816730560113672192 38685626227668202310074368 23871515348827681620713501592484968958519617912949446754321002093742247699330947694460928 110427941548649020598956093796432407239217743593411811110268589890863104 ⟨236, of_decide_eq_true rfl⟩ cert48 cert49 (by decide +kernel) checked48 checked49
/-- The coverage subtree at node 45; `checked45` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert45 : Certificate 303 598 1651 := .split ⟨240, of_decide_eq_true rfl⟩ cert46 cert47
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked45 : Certificate.checkMask projection candidates clauses 23871515348827679743438495265451618776266023373598523687619361663397104695124358821052416 38685626227668202310074368 cert45 = true := by
  exact Certificate.checkMask_split projection candidates clauses 23871515348827679743438495265451618776266023373598523687619361663397104695124358821052416 38685626227668202310074368 23871515348827681510285560043835948359563524116517039515103258539016062816730560113672192 1766847064778384329583297500742918515827483896914304584349274403602694144 ⟨240, of_decide_eq_true rfl⟩ cert46 cert47 (by decide +kernel) checked46 checked47
/-- The coverage subtree at node 43; `checked43` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert43 : Certificate 303 598 1651 := .split ⟨292, of_decide_eq_true rfl⟩ cert44 cert45
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked43 : Certificate.checkMask projection candidates clauses 15914343566271093468952379295102485334658724960840960208571938033106552742923824812523520 38685626227668202310074368 cert43 = true := by
  exact Certificate.checkMask_split projection candidates clauses 15914343566271093468952379295102485334658724960840960208571938033106552742923824812523520 38685626227668202310074368 23871515348827679743438495265451618776266023373598523687619361663397104695124358821052416 7957171782556586274486115970349133441607298412757563479047423668976178179868736318603264 ⟨292, of_decide_eq_true rfl⟩ cert44 cert45 (by decide +kernel) checked44 checked45
/-- The coverage subtree at node 41; `checked41` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert41 : Certificate 303 598 1651 := .split ⟨150, of_decide_eq_true rfl⟩ cert42 cert43
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked41 : Certificate.checkMask projection candidates clauses 15914343566271093468952379295102485334658723533593267502612056974820583293428688429776896 38685626227668202310074368 cert41 = true := by
  exact Certificate.checkMask_split projection candidates clauses 15914343566271093468952379295102485334658723533593267502612056974820583293428688429776896 38685626227668202310074368 15914343566271093468952379295102485334658724960840960208571938033106552742923824812523520 1427247692705959881096971595677163338692820992 ⟨150, of_decide_eq_true rfl⟩ cert42 cert43 (by decide +kernel) checked42 checked43
/-- The coverage subtree at node 39; `checked39` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert39 : Certificate 303 598 1651 := .split ⟨257, of_decide_eq_true rfl⟩ cert40 cert41
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked39 : Certificate.checkMask projection candidates clauses 15914343566039509290477746904255343364641347717886727533280775846741668125412862170497024 38685626227668202310074368 cert39 = true := by
  exact Certificate.checkMask_split projection candidates clauses 15914343566039509290477746904255343364641347717886727533280775846741668125412862170497024 38685626227668202310074368 15914343566271093468952379295102485334658723533593267502612056974820583293428688429776896 231584178474632390847141970017375815706539969331281166764541395684028569354240 ⟨257, of_decide_eq_true rfl⟩ cert40 cert41 (by decide +kernel) checked40 checked41
/-- The coverage subtree at node 37; `checked37` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert37 : Certificate 303 598 1651 := .split ⟨195, of_decide_eq_true rfl⟩ cert38 cert39
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked37 : Certificate.checkMask projection candidates clauses 15914343566039509290477746904205126550758254271776041217895114515412849281857149894393856 38685626227668202310074368 cert37 = true := by
  exact Certificate.checkMask_split projection candidates clauses 15914343566039509290477746904205126550758254271776041217895114515412849281857149894393856 38685626227668202310074368 15914343566039509290477746904255343364641347717886727533280775846741668125412862170497024 50216813883093446110686315385661370014445071223914586177536 ⟨195, of_decide_eq_true rfl⟩ cert38 cert39 (by decide +kernel) checked38 checked39
/-- The coverage subtree at node 35; `checked35` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert35 : Certificate 303 598 1651 := .split ⟨259, of_decide_eq_true rfl⟩ cert36 cert37
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked35 : Certificate.checkMask projection candidates clauses 15914343565113172576579217340816558670688751008949881340569990003097188609793844857274368 38685626227668202310074368 cert35 = true := by
  exact Certificate.checkMask_split projection candidates clauses 15914343565113172576579217340816558670688751008949881340569990003097188609793844857274368 38685626227668202310074368 15914343566039509290477746904205126550758254271776041217895114515412849281857149894393856 926336713898529563388567880069503262826159877325124551001286899731507347193856 ⟨259, of_decide_eq_true rfl⟩ cert36 cert37 (by decide +kernel) checked36 checked37
/-- The coverage subtree at node 33; `checked33` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert33 : Certificate 303 598 1651 := .split ⟨177, of_decide_eq_true rfl⟩ cert34 cert35
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked33 : Certificate.checkMask projection candidates clauses 15914343565113172576579217340816558479126808400713774045776611609308540657451454584324096 38685626227668202310074368 cert33 = true := by
  exact Certificate.checkMask_split projection candidates clauses 15914343565113172576579217340816558479126808400713774045776611609308540657451454584324096 38685626227668202310074368 15914343565113172576579217340816558670688751008949881340569990003097188609793844857274368 191561942608236107294793378432474274180010592583024640 ⟨177, of_decide_eq_true rfl⟩ cert34 cert35 (by decide +kernel) checked34 checked35
/-- The coverage subtree at node 31; `checked31` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert31 : Certificate 303 598 1651 := .split ⟨178, of_decide_eq_true rfl⟩ cert32 cert33
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked31 : Certificate.checkMask projection candidates clauses 15914343565113172576579217340816558096002923184241559456189854821731244752766674038423552 38685626227668202310074368 cert31 = true := by
  exact Certificate.checkMask_split projection candidates clauses 15914343565113172576579217340816558096002923184241559456189854821731244752766674038423552 38685626227668202310074368 15914343565113172576579217340816558479126808400713774045776611609308540657451454584324096 383123885216472214589586756826262922132352982855974912 ⟨178, of_decide_eq_true rfl⟩ cert32 cert33 (by decide +kernel) checked32 checked33
/-- The coverage subtree at node 576; `checked576` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert576 : Certificate 303 598 1651 := (.reject ⟨108, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked576 : Certificate.checkMask projection candidates clauses 15914343565113172576579217340816558096002923184241559456189854821731244752766742757900288 38685626227668133590597632 cert576 = true := by
  decide +kernel
/-- The coverage subtree at node 30; `checked30` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert30 : Certificate 303 598 1651 := .split ⟨36, of_decide_eq_true rfl⟩ cert31 cert576
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked30 : Certificate.checkMask projection candidates clauses 15914343565113172576579217340816558096002923184241559456189854821731244752766674038423552 38685626227668133590597632 cert30 = true := by
  exact Certificate.checkMask_split projection candidates clauses 15914343565113172576579217340816558096002923184241559456189854821731244752766674038423552 38685626227668133590597632 15914343565113172576579217340816558096002923184241559456189854821731244752766742757900288 38685626227668202310074368 ⟨36, of_decide_eq_true rfl⟩ cert31 cert576 (by decide +kernel) checked31 checked576
/-- The coverage subtree at node 28; `checked28` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert28 : Certificate 303 598 1651 := .split ⟨61, of_decide_eq_true rfl⟩ cert29 cert30
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked28 : Certificate.checkMask projection candidates clauses 15914343565113172576579217340816558096002923184241559456189854821731242446923664824729600 38685626227668133590597632 cert28 = true := by
  exact Certificate.checkMask_split projection candidates clauses 15914343565113172576579217340816558096002923184241559456189854821731242446923664824729600 38685626227668133590597632 15914343565113172576579217340816558096002923184241559456189854821731244752766674038423552 38685628533511142804291584 ⟨61, of_decide_eq_true rfl⟩ cert29 cert30 (by decide +kernel) checked29 checked30
/-- The coverage subtree at node 26; `checked26` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert26 : Certificate 303 598 1651 := .split ⟨142, of_decide_eq_true rfl⟩ cert27 cert28
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked26 : Certificate.checkMask projection candidates clauses 15914343565113172576579217340816558096002923178666373156557199036347312878761574448234496 38685626227668133590597632 cert26 = true := by
  exact Certificate.checkMask_split projection candidates clauses 15914343565113172576579217340816558096002923178666373156557199036347312878761574448234496 38685626227668133590597632 15914343565113172576579217340816558096002923184241559456189854821731242446923664824729600 5575186299632655824069555795830223967092736 ⟨142, of_decide_eq_true rfl⟩ cert27 cert28 (by decide +kernel) checked27 checked28
/-- The coverage subtree at node 577; `checked577` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert577 : Certificate 303 598 1651 := (.reject ⟨427, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked577 : Certificate.checkMask projection candidates clauses 15914343565113172576579217340816558096002923178666373156557199075032939106429708038832128 0 cert577 = true := by
  decide +kernel
/-- The coverage subtree at node 25; `checked25` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert25 : Certificate 303 598 1651 := .split ⟨85, of_decide_eq_true rfl⟩ cert26 cert577
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked25 : Certificate.checkMask projection candidates clauses 15914343565113172576579217340816558096002923178666373156557199036347312878761574448234496 0 cert25 = true := by
  exact Certificate.checkMask_split projection candidates clauses 15914343565113172576579217340816558096002923178666373156557199036347312878761574448234496 0 15914343565113172576579217340816558096002923178666373156557199075032939106429708038832128 38685626227668133590597632 ⟨85, of_decide_eq_true rfl⟩ cert26 cert577 (by decide +kernel) checked26 checked577
/-- The coverage subtree at node 23; `checked23` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert23 : Certificate 303 598 1651 := .split ⟨73, of_decide_eq_true rfl⟩ cert24 cert25
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked23 : Certificate.checkMask projection candidates clauses 15914343565113172576579217340816558096002923178666373156557199036337868145795835157807104 0 cert23 = true := by
  exact Certificate.checkMask_split projection candidates clauses 15914343565113172576579217340816558096002923178666373156557199036337868145795835157807104 0 15914343565113172576579217340816558096002923178666373156557199036347312878761574448234496 9444732965739290427392 ⟨73, of_decide_eq_true rfl⟩ cert24 cert25 (by decide +kernel) checked24 checked25
/-- The coverage subtree at node 21; `checked21` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert21 : Certificate 303 598 1651 := .split ⟨203, of_decide_eq_true rfl⟩ cert22 cert23
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked21 : Certificate.checkMask projection candidates clauses 15914343565113172576579217327961053741931000974330676417827898216160244195533492475396096 0 cert21 = true := by
  exact Certificate.checkMask_split projection candidates clauses 15914343565113172576579217327961053741931000974330676417827898216160244195533492475396096 0 15914343565113172576579217340816558096002923178666373156557199036337868145795835157807104 12855504354071922204335696738729300820177623950262342682411008 ⟨203, of_decide_eq_true rfl⟩ cert22 cert23 (by decide +kernel) checked22 checked23
/-- The coverage subtree at node 19; `checked19` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert19 : Certificate 303 598 1651 := .split ⟨149, of_decide_eq_true rfl⟩ cert20 cert21
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked19 : Certificate.checkMask projection candidates clauses 15914343565113172576579217327961053741931000260706830064847957687017259470785924284022784 0 cert19 = true := by
  exact Certificate.checkMask_split projection candidates clauses 15914343565113172576579217327961053741931000260706830064847957687017259470785924284022784 0 15914343565113172576579217327961053741931000974330676417827898216160244195533492475396096 713623846352979940529142984724747568191373312 ⟨149, of_decide_eq_true rfl⟩ cert20 cert21 (by decide +kernel) checked20 checked21
/-- The coverage subtree at node 17; `checked17` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert17 : Certificate 303 598 1651 := .split ⟨74, of_decide_eq_true rfl⟩ cert18 cert19
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked17 : Certificate.checkMask projection candidates clauses 15914343565113172576579217327961053741931000260706830064847957686998370004854445703168000 0 cert17 = true := by
  exact Certificate.checkMask_split projection candidates clauses 15914343565113172576579217327961053741931000260706830064847957686998370004854445703168000 0 15914343565113172576579217327961053741931000260706830064847957687017259470785924284022784 18889465931478580854784 ⟨74, of_decide_eq_true rfl⟩ cert18 cert19 (by decide +kernel) checked18 checked19
/-- The coverage subtree at node 15; `checked15` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert15 : Certificate 303 598 1651 := .split ⟨293, of_decide_eq_true rfl⟩ cert16 cert17
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked15 : Certificate.checkMask projection candidates clauses 27606985387262786858716403435191703106753110426417266100453377686110208 0 cert15 = true := by
  exact Certificate.checkMask_split projection candidates clauses 27606985387262786858716403435191703106753110426417266100453377686110208 0 15914343565113172576579217327961053741931000260706830064847957686998370004854445703168000 15914343565113172548972231940698266883214596825515126958094847260581103904401068017057792 ⟨293, of_decide_eq_true rfl⟩ cert16 cert17 (by decide +kernel) checked16 checked17
/-- The coverage subtree at node 13; `checked13` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert13 : Certificate 303 598 1651 := .split ⟨234, of_decide_eq_true rfl⟩ cert14 cert15
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked13 : Certificate.checkMask projection candidates clauses 100531708977379986083601296948674537735719879803280790913024 0 cert13 = true := by
  exact Certificate.checkMask_split projection candidates clauses 100531708977379986083601296948674537735719879803280790913024 0 27606985387262786858716403435191703106753110426417266100453377686110208 27606985387162255149739023449108101809804435888681546220650096895197184 ⟨234, of_decide_eq_true rfl⟩ cert14 cert15 (by decide +kernel) checked14 checked15
/-- The coverage subtree at node 11; `checked11` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert11 : Certificate 303 598 1651 := .split ⟨196, of_decide_eq_true rfl⟩ cert12 cert13
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked11 : Certificate.checkMask projection candidates clauses 98081211193093862228666177351875078082192691856238706688 0 cert11 = true := by
  exact Certificate.checkMask_split projection candidates clauses 98081211193093862228666177351875078082192691856238706688 0 100531708977379986083601296948674537735719879803280790913024 100433627766186892221372630771322662657637687111424552206336 ⟨196, of_decide_eq_true rfl⟩ cert12 cert13 (by decide +kernel) checked12 checked13
/-- The coverage subtree at node 9; `checked9` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert9 : Certificate 303 598 1651 := .split ⟨186, of_decide_eq_true rfl⟩ cert10 cert11
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked9 : Certificate.checkMask projection candidates clauses 1496577676975293731967614255290330593388036488167424 0 cert9 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1496577676975293731967614255290330593388036488167424 0 98081211193093862228666177351875078082192691856238706688 98079714615416886934934209737619787751599303819750539264 ⟨186, of_decide_eq_true rfl⟩ cert10 cert11 (by decide +kernel) checked10 checked11
/-- The coverage subtree at node 7; `checked7` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert7 : Certificate 303 598 1651 := .split ⟨170, of_decide_eq_true rfl⟩ cert8 cert9
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked7 : Certificate.checkMask projection candidates clauses 348449143727040986588856781260361564160000 0 cert7 = true := by
  exact Certificate.checkMask_split projection candidates clauses 348449143727040986588856781260361564160000 0 1496577676975293731967614255290330593388036488167424 1496577676626844588240573268701473812127674924007424 ⟨170, of_decide_eq_true rfl⟩ cert8 cert9 (by decide +kernel) checked8 checked9
/-- The coverage subtree at node 5; `checked5` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert5 : Certificate 303 598 1651 := .split ⟨138, of_decide_eq_true rfl⟩ cert6 cert7
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked5 : Certificate.checkMask projection candidates clauses 2361183250230915629056 0 cert5 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2361183250230915629056 0 348449143727040986588856781260361564160000 348449143727040986586495598010130648530944 ⟨138, of_decide_eq_true rfl⟩ cert6 cert7 (by decide +kernel) checked6 checked7
/-- The coverage subtree at node 3; `checked3` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert3 : Certificate 303 598 1651 := .split ⟨71, of_decide_eq_true rfl⟩ cert4 cert5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked3 : Certificate.checkMask projection candidates clauses 8796093022208 0 cert3 = true := by
  exact Certificate.checkMask_split projection candidates clauses 8796093022208 0 2361183250230915629056 2361183241434822606848 ⟨71, of_decide_eq_true rfl⟩ cert4 cert5 (by decide +kernel) checked4 checked5
/-- The coverage subtree at node 1; `checked1` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert1 : Certificate 303 598 1651 := .split ⟨43, of_decide_eq_true rfl⟩ cert2 cert3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked1 : Certificate.checkMask projection candidates clauses 0 0 cert1 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 0 8796093022208 8796093022208 ⟨43, of_decide_eq_true rfl⟩ cert2 cert3 (by decide +kernel) checked2 checked3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem coverage (r : Row 303) (h : ∀ i, Satisfies (clauses i) r) :
    ∃ j, (fun i ↦ r (projection i)) = candidates j :=
  Certificate.coversMask projection candidates clauses cert1 checked1 r h
end TopologyByExample.Slices.CompactHausdorff.Candidates
