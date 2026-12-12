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
def projection (i : Fin 28) : Fin 276 := (if i.val < 14 then (if i.val < 7 then (if i.val < 3 then (if i.val < 1 then ⟨91, of_decide_eq_true rfl⟩ else (if i.val < 2 then ⟨64, of_decide_eq_true rfl⟩ else ⟨29, of_decide_eq_true rfl⟩)) else (if i.val < 5 then (if i.val < 4 then ⟨270, of_decide_eq_true rfl⟩ else ⟨166, of_decide_eq_true rfl⟩) else (if i.val < 6 then ⟨209, of_decide_eq_true rfl⟩ else ⟨53, of_decide_eq_true rfl⟩))) else (if i.val < 10 then (if i.val < 8 then ⟨96, of_decide_eq_true rfl⟩ else (if i.val < 9 then ⟨98, of_decide_eq_true rfl⟩ else ⟨210, of_decide_eq_true rfl⟩)) else (if i.val < 12 then (if i.val < 11 then ⟨63, of_decide_eq_true rfl⟩ else ⟨193, of_decide_eq_true rfl⟩) else (if i.val < 13 then ⟨211, of_decide_eq_true rfl⟩ else ⟨113, of_decide_eq_true rfl⟩)))) else (if i.val < 21 then (if i.val < 17 then (if i.val < 15 then ⟨47, of_decide_eq_true rfl⟩ else (if i.val < 16 then ⟨185, of_decide_eq_true rfl⟩ else ⟨117, of_decide_eq_true rfl⟩)) else (if i.val < 19 then (if i.val < 18 then ⟨44, of_decide_eq_true rfl⟩ else ⟨118, of_decide_eq_true rfl⟩) else (if i.val < 20 then ⟨200, of_decide_eq_true rfl⟩ else ⟨272, of_decide_eq_true rfl⟩))) else (if i.val < 24 then (if i.val < 22 then ⟨85, of_decide_eq_true rfl⟩ else (if i.val < 23 then ⟨86, of_decide_eq_true rfl⟩ else ⟨138, of_decide_eq_true rfl⟩)) else (if i.val < 26 then (if i.val < 25 then ⟨78, of_decide_eq_true rfl⟩ else ⟨79, of_decide_eq_true rfl⟩) else (if i.val < 27 then ⟨51, of_decide_eq_true rfl⟩ else ⟨46, of_decide_eq_true rfl⟩)))))
end
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The clauses of the encoded Boolean theory, indexed in certificate order. -/
@[expose]
noncomputable def clauses (i : Fin 1497) : List (Literal 276) := (if i.val < 748 then (if i.val < 374 then (if i.val < 187 then (if i.val < 93 then (if i.val < 46 then (if i.val < 23 then (if i.val < 11 then (if i.val < 5 then (if i.val < 2 then (if i.val < 1 then [(⟨0, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, true)] else [(⟨3, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)]) else (if i.val < 3 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true)] else (if i.val < 4 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, true)] else [(⟨3, of_decide_eq_true rfl⟩, false), (⟨248, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 8 then (if i.val < 6 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨253, of_decide_eq_true rfl⟩, true)] else (if i.val < 7 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)])) else (if i.val < 9 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] else (if i.val < 10 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)] else [(⟨5, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 17 then (if i.val < 14 then (if i.val < 12 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)] else (if i.val < 13 then [(⟨6, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨6, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, true)])) else (if i.val < 15 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else (if i.val < 16 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else [(⟨7, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 20 then (if i.val < 18 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else (if i.val < 19 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else [(⟨7, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, true)])) else (if i.val < 21 then [(⟨241, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, true)] else (if i.val < 22 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 34 then (if i.val < 28 then (if i.val < 25 then (if i.val < 24 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)]) else (if i.val < 26 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else (if i.val < 27 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 31 then (if i.val < 29 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)] else (if i.val < 30 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨205, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true), (⟨85, of_decide_eq_true rfl⟩, true)])) else (if i.val < 32 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)] else (if i.val < 33 then [(⟨9, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)] else [(⟨10, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 40 then (if i.val < 37 then (if i.val < 35 then [(⟨11, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)] else (if i.val < 36 then [(⟨12, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)])) else (if i.val < 38 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else (if i.val < 39 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 43 then (if i.val < 41 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else (if i.val < 42 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)])) else (if i.val < 44 then [(⟨15, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, true)] else (if i.val < 45 then [(⟨15, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] else [(⟨15, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 69 then (if i.val < 57 then (if i.val < 51 then (if i.val < 48 then (if i.val < 47 then [(⟨15, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)]) else (if i.val < 49 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else (if i.val < 50 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨16, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 54 then (if i.val < 52 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] else (if i.val < 53 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)] else [(⟨16, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)])) else (if i.val < 55 then [(⟨18, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)] else (if i.val < 56 then [(⟨19, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, false)] else [(⟨29, of_decide_eq_true rfl⟩, false), (⟨31, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 63 then (if i.val < 60 then (if i.val < 58 then [(⟨20, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else (if i.val < 59 then [(⟨20, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨21, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)])) else (if i.val < 61 then [(⟨242, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, false)] else (if i.val < 62 then [(⟨21, of_decide_eq_true rfl⟩, false), (⟨202, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, false)] else [(⟨21, of_decide_eq_true rfl⟩, false), (⟨202, of_decide_eq_true rfl⟩, true), (⟨238, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 66 then (if i.val < 64 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] else (if i.val < 65 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)] else [(⟨23, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)])) else (if i.val < 67 then [(⟨23, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)] else (if i.val < 68 then [(⟨23, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)] else [(⟨23, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 81 then (if i.val < 75 then (if i.val < 72 then (if i.val < 70 then [(⟨23, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] else (if i.val < 71 then [(⟨23, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true), (⟨200, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨23, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true), (⟨200, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)])) else (if i.val < 73 then [(⟨23, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true), (⟨44, of_decide_eq_true rfl⟩, true)] else (if i.val < 74 then [(⟨23, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨23, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 78 then (if i.val < 76 then [(⟨23, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] else (if i.val < 77 then [(⟨243, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, false), (⟨189, of_decide_eq_true rfl⟩, true)] else [(⟨23, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, true)])) else (if i.val < 79 then [(⟨23, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] else (if i.val < 80 then [(⟨23, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨249, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 87 then (if i.val < 84 then (if i.val < 82 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)] else (if i.val < 83 then [(⟨25, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else [(⟨25, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)])) else (if i.val < 85 then [(⟨25, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else (if i.val < 86 then [(⟨25, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 90 then (if i.val < 88 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false)] else (if i.val < 89 then [(⟨29, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true)] else [(⟨29, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true), (⟨30, of_decide_eq_true rfl⟩, true)])) else (if i.val < 91 then [(⟨30, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true)] else (if i.val < 92 then [(⟨30, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨30, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false)]))))))) else (if i.val < 140 then (if i.val < 116 then (if i.val < 104 then (if i.val < 98 then (if i.val < 95 then (if i.val < 94 then [(⟨32, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true)] else [(⟨32, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)]) else (if i.val < 96 then [(⟨54, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] else (if i.val < 97 then [(⟨33, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] else [(⟨33, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨236, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 101 then (if i.val < 99 then [(⟨33, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else (if i.val < 100 then [(⟨34, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)] else [(⟨34, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)])) else (if i.val < 102 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false)] else (if i.val < 103 then [(⟨36, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 110 then (if i.val < 107 then (if i.val < 105 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)] else (if i.val < 106 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, true)])) else (if i.val < 108 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)] else (if i.val < 109 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 113 then (if i.val < 111 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, true)] else (if i.val < 112 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)])) else (if i.val < 114 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)] else (if i.val < 115 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨157, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 128 then (if i.val < 122 then (if i.val < 119 then (if i.val < 117 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else (if i.val < 118 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)])) else (if i.val < 120 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, true)] else (if i.val < 121 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 125 then (if i.val < 123 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, false)] else (if i.val < 124 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨249, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)])) else (if i.val < 126 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)] else (if i.val < 127 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨249, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 134 then (if i.val < 131 then (if i.val < 129 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)] else (if i.val < 130 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨189, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)])) else (if i.val < 132 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, false)] else (if i.val < 133 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 137 then (if i.val < 135 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true), (⟨270, of_decide_eq_true rfl⟩, true)] else (if i.val < 136 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)])) else (if i.val < 138 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else (if i.val < 139 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 163 then (if i.val < 151 then (if i.val < 145 then (if i.val < 142 then (if i.val < 141 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, false)]) else (if i.val < 143 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else (if i.val < 144 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 148 then (if i.val < 146 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else (if i.val < 147 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)])) else (if i.val < 149 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨193, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else (if i.val < 150 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 157 then (if i.val < 154 then (if i.val < 152 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else (if i.val < 153 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, false)])) else (if i.val < 155 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)] else (if i.val < 156 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true), (⟨54, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, false)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 160 then (if i.val < 158 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true), (⟨198, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else (if i.val < 159 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else [(⟨41, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)])) else (if i.val < 161 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else (if i.val < 162 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 175 then (if i.val < 169 then (if i.val < 166 then (if i.val < 164 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true)] else (if i.val < 165 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)])) else (if i.val < 167 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else (if i.val < 168 then [(⟨44, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 172 then (if i.val < 170 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else (if i.val < 171 then [(⟨44, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] else [(⟨44, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)])) else (if i.val < 173 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] else (if i.val < 174 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 181 then (if i.val < 178 then (if i.val < 176 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)] else (if i.val < 177 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])) else (if i.val < 179 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, true)] else (if i.val < 180 then [(⟨44, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 184 then (if i.val < 182 then [(⟨170, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, true)] else (if i.val < 183 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)] else [(⟨209, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, false), (⟨186, of_decide_eq_true rfl⟩, true)])) else (if i.val < 185 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, true)] else (if i.val < 186 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 280 then (if i.val < 233 then (if i.val < 210 then (if i.val < 198 then (if i.val < 192 then (if i.val < 189 then (if i.val < 188 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] else [(⟨46, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)]) else (if i.val < 190 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, false)] else (if i.val < 191 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] else [(⟨46, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 195 then (if i.val < 193 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)] else (if i.val < 194 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else [(⟨46, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)])) else (if i.val < 196 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else (if i.val < 197 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)] else [(⟨46, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 204 then (if i.val < 201 then (if i.val < 199 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, true)] else (if i.val < 200 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] else [(⟨46, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true), (⟨138, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)])) else (if i.val < 202 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)] else (if i.val < 203 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨46, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 207 then (if i.val < 205 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)] else (if i.val < 206 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)] else [(⟨46, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)])) else (if i.val < 208 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, true)] else (if i.val < 209 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, false)] else [(⟨46, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, false)]))))) else (if i.val < 221 then (if i.val < 215 then (if i.val < 212 then (if i.val < 211 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] else [(⟨46, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)]) else (if i.val < 213 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] else (if i.val < 214 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨189, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, true), (⟨238, of_decide_eq_true rfl⟩, true)] else [(⟨46, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 218 then (if i.val < 216 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] else (if i.val < 217 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)] else [(⟨47, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false)])) else (if i.val < 219 then [(⟨47, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false)] else (if i.val < 220 then [(⟨47, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, false)] else [(⟨47, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 227 then (if i.val < 224 then (if i.val < 222 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else (if i.val < 223 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)])) else (if i.val < 225 then [(⟨49, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true)] else (if i.val < 226 then [(⟨49, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else [(⟨49, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 230 then (if i.val < 228 then [(⟨49, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, true)] else (if i.val < 229 then [(⟨49, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, true)] else [(⟨49, of_decide_eq_true rfl⟩, false), (⟨264, of_decide_eq_true rfl⟩, true)])) else (if i.val < 231 then [(⟨49, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] else (if i.val < 232 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)] else [(⟨51, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 256 then (if i.val < 244 then (if i.val < 238 then (if i.val < 235 then (if i.val < 234 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else [(⟨51, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)]) else (if i.val < 236 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)] else (if i.val < 237 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)] else [(⟨51, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 241 then (if i.val < 239 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else (if i.val < 240 then [(⟨52, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] else [(⟨52, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, true)])) else (if i.val < 242 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] else (if i.val < 243 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else [(⟨64, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 250 then (if i.val < 247 then (if i.val < 245 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else (if i.val < 246 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)] else [(⟨53, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)])) else (if i.val < 248 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)] else (if i.val < 249 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)] else [(⟨64, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 253 then (if i.val < 251 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)] else (if i.val < 252 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else [(⟨203, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)])) else (if i.val < 254 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else (if i.val < 255 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else [(⟨64, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 268 then (if i.val < 262 then (if i.val < 259 then (if i.val < 257 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)] else (if i.val < 258 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else [(⟨64, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨236, of_decide_eq_true rfl⟩, true)])) else (if i.val < 260 then [(⟨58, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else (if i.val < 261 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else [(⟨64, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 265 then (if i.val < 263 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else (if i.val < 264 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] else [(⟨64, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)])) else (if i.val < 266 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else (if i.val < 267 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] else [(⟨64, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 274 then (if i.val < 271 then (if i.val < 269 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨162, of_decide_eq_true rfl⟩, true)] else (if i.val < 270 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)] else [(⟨64, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)])) else (if i.val < 272 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true), (⟨66, of_decide_eq_true rfl⟩, true)] else (if i.val < 273 then [(⟨59, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] else [(⟨59, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 277 then (if i.val < 275 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else (if i.val < 276 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)] else [(⟨60, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)])) else (if i.val < 278 then [(⟨60, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else (if i.val < 279 then [(⟨60, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)] else [(⟨64, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true), (⟨54, of_decide_eq_true rfl⟩, false)]))))))) else (if i.val < 327 then (if i.val < 303 then (if i.val < 291 then (if i.val < 285 then (if i.val < 282 then (if i.val < 281 then [(⟨61, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)] else [(⟨64, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)]) else (if i.val < 283 then [(⟨62, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else (if i.val < 284 then [(⟨62, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨64, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 288 then (if i.val < 286 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)] else (if i.val < 287 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, true)] else [(⟨64, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)])) else (if i.val < 289 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, true)] else (if i.val < 290 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨202, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨64, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 297 then (if i.val < 294 then (if i.val < 292 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else (if i.val < 293 then [(⟨65, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else [(⟨65, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)])) else (if i.val < 295 then [(⟨65, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] else (if i.val < 296 then [(⟨65, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] else [(⟨65, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 300 then (if i.val < 298 then [(⟨65, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else (if i.val < 299 then [(⟨65, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else [(⟨65, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)])) else (if i.val < 301 then [(⟨65, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else (if i.val < 302 then [(⟨65, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] else [(⟨65, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 315 then (if i.val < 309 then (if i.val < 306 then (if i.val < 304 then [(⟨66, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else (if i.val < 305 then [(⟨66, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, false)] else [(⟨68, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)])) else (if i.val < 307 then [(⟨68, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true)] else (if i.val < 308 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 312 then (if i.val < 310 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else (if i.val < 311 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, false)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true), (⟨84, of_decide_eq_true rfl⟩, true)])) else (if i.val < 313 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, true)] else (if i.val < 314 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true), (⟨221, of_decide_eq_true rfl⟩, false)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 321 then (if i.val < 318 then (if i.val < 316 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨247, of_decide_eq_true rfl⟩, true)] else (if i.val < 317 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true), (⟨238, of_decide_eq_true rfl⟩, true), (⟨97, of_decide_eq_true rfl⟩, false)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨253, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true), (⟨49, of_decide_eq_true rfl⟩, true)])) else (if i.val < 319 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else (if i.val < 320 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨248, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 324 then (if i.val < 322 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true)] else (if i.val < 323 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)])) else (if i.val < 325 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)] else (if i.val < 326 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 350 then (if i.val < 338 then (if i.val < 332 then (if i.val < 329 then (if i.val < 328 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true), (⟨198, of_decide_eq_true rfl⟩, false)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, true)]) else (if i.val < 330 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)] else (if i.val < 331 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true), (⟨97, of_decide_eq_true rfl⟩, false)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 335 then (if i.val < 333 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else (if i.val < 334 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)])) else (if i.val < 336 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else (if i.val < 337 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true), (⟨92, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 344 then (if i.val < 341 then (if i.val < 339 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨248, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true), (⟨247, of_decide_eq_true rfl⟩, true)] else (if i.val < 340 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨253, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true), (⟨221, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨248, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true), (⟨253, of_decide_eq_true rfl⟩, true)])) else (if i.val < 342 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨247, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true), (⟨221, of_decide_eq_true rfl⟩, true)] else (if i.val < 343 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨72, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 347 then (if i.val < 345 then [(⟨73, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else (if i.val < 346 then [(⟨73, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, true)] else [(⟨74, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])) else (if i.val < 348 then [(⟨75, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)] else (if i.val < 349 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨76, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 362 then (if i.val < 356 then (if i.val < 353 then (if i.val < 351 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else (if i.val < 352 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] else [(⟨76, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)])) else (if i.val < 354 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else (if i.val < 355 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨76, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 359 then (if i.val < 357 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else (if i.val < 358 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨76, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)])) else (if i.val < 360 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)] else (if i.val < 361 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] else [(⟨76, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 368 then (if i.val < 365 then (if i.val < 363 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 364 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else [(⟨76, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)])) else (if i.val < 366 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)] else (if i.val < 367 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨76, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 371 then (if i.val < 369 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else (if i.val < 370 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, true)] else [(⟨76, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)])) else (if i.val < 372 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, true)] else (if i.val < 373 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else [(⟨76, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)]))))))))) else (if i.val < 561 then (if i.val < 467 then (if i.val < 420 then (if i.val < 397 then (if i.val < 385 then (if i.val < 379 then (if i.val < 376 then (if i.val < 375 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else [(⟨76, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, true)]) else (if i.val < 377 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else (if i.val < 378 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)] else [(⟨76, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 382 then (if i.val < 380 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, false)] else (if i.val < 381 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨249, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨76, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)])) else (if i.val < 383 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else (if i.val < 384 then [(⟨109, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, true)] else [(⟨109, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 391 then (if i.val < 388 then (if i.val < 386 then [(⟨109, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else (if i.val < 387 then [(⟨109, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, true)] else [(⟨109, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)])) else (if i.val < 389 then [(⟨109, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true), (⟨122, of_decide_eq_true rfl⟩, true)] else (if i.val < 390 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, false)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 394 then (if i.val < 392 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true), (⟨8, of_decide_eq_true rfl⟩, true)] else (if i.val < 393 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)] else [(⟨78, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)])) else (if i.val < 395 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)] else (if i.val < 396 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else [(⟨78, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 408 then (if i.val < 402 then (if i.val < 399 then (if i.val < 398 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else [(⟨78, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true), (⟨113, of_decide_eq_true rfl⟩, true)]) else (if i.val < 400 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true), (⟨47, of_decide_eq_true rfl⟩, true)] else (if i.val < 401 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨193, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)] else [(⟨78, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 405 then (if i.val < 403 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)] else (if i.val < 404 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)] else [(⟨79, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, true)])) else (if i.val < 406 then [(⟨80, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)] else (if i.val < 407 then [(⟨80, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else [(⟨81, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, true), (⟨54, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 414 then (if i.val < 411 then (if i.val < 409 then [(⟨81, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, true)] else (if i.val < 410 then [(⟨81, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, true), (⟨138, of_decide_eq_true rfl⟩, true)] else [(⟨81, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, true), (⟨140, of_decide_eq_true rfl⟩, true)])) else (if i.val < 412 then [(⟨81, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, true), (⟨141, of_decide_eq_true rfl⟩, true)] else (if i.val < 413 then [(⟨81, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, true), (⟨40, of_decide_eq_true rfl⟩, false)] else [(⟨81, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 417 then (if i.val < 415 then [(⟨81, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else (if i.val < 416 then [(⟨81, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else [(⟨81, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)])) else (if i.val < 418 then [(⟨81, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else (if i.val < 419 then [(⟨81, of_decide_eq_true rfl⟩, false), (⟨189, of_decide_eq_true rfl⟩, true), (⟨198, of_decide_eq_true rfl⟩, false)] else [(⟨81, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 443 then (if i.val < 431 then (if i.val < 425 then (if i.val < 422 then (if i.val < 421 then [(⟨81, of_decide_eq_true rfl⟩, false), (⟨189, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)] else [(⟨81, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, true)]) else (if i.val < 423 then [(⟨81, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)] else (if i.val < 424 then [(⟨82, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨82, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 428 then (if i.val < 426 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] else (if i.val < 427 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)] else [(⟨85, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)])) else (if i.val < 429 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else (if i.val < 430 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)] else [(⟨85, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 437 then (if i.val < 434 then (if i.val < 432 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)] else (if i.val < 433 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, true)] else [(⟨86, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true), (⟨47, of_decide_eq_true rfl⟩, true)])) else (if i.val < 435 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false)] else (if i.val < 436 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨87, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 440 then (if i.val < 438 then [(⟨88, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)] else (if i.val < 439 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)])) else (if i.val < 441 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else (if i.val < 442 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨249, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 455 then (if i.val < 449 then (if i.val < 446 then (if i.val < 444 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else (if i.val < 445 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨91, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)])) else (if i.val < 447 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else (if i.val < 448 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨91, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 452 then (if i.val < 450 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)] else (if i.val < 451 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else [(⟨91, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, true)])) else (if i.val < 453 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else (if i.val < 454 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)] else [(⟨91, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 461 then (if i.val < 458 then (if i.val < 456 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)] else (if i.val < 457 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false)] else [(⟨91, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)])) else (if i.val < 459 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else (if i.val < 460 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else [(⟨91, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 464 then (if i.val < 462 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else (if i.val < 463 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)] else [(⟨91, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)])) else (if i.val < 465 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else (if i.val < 466 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)] else [(⟨91, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 514 then (if i.val < 490 then (if i.val < 478 then (if i.val < 472 then (if i.val < 469 then (if i.val < 468 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true)] else [(⟨94, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, true)]) else (if i.val < 470 then [(⟨94, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)] else (if i.val < 471 then [(⟨94, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else [(⟨94, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 475 then (if i.val < 473 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else (if i.val < 474 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else [(⟨96, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)])) else (if i.val < 476 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else (if i.val < 477 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)] else [(⟨96, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 484 then (if i.val < 481 then (if i.val < 479 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)] else (if i.val < 480 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else [(⟨241, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)])) else (if i.val < 482 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, false)] else (if i.val < 483 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 487 then (if i.val < 485 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else (if i.val < 486 then [(⟨98, of_decide_eq_true rfl⟩, false), (⟨193, of_decide_eq_true rfl⟩, true)] else [(⟨98, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)])) else (if i.val < 488 then [(⟨99, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 489 then [(⟨99, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 502 then (if i.val < 496 then (if i.val < 493 then (if i.val < 491 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] else (if i.val < 492 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)])) else (if i.val < 494 then [(⟨102, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else (if i.val < 495 then [(⟨103, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨189, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 499 then (if i.val < 497 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)] else (if i.val < 498 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)])) else (if i.val < 500 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else (if i.val < 501 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true), (⟨121, of_decide_eq_true rfl⟩, true)] else [(⟨108, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 508 then (if i.val < 505 then (if i.val < 503 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)] else (if i.val < 504 then [(⟨109, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else [(⟨110, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)])) else (if i.val < 506 then [(⟨110, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else (if i.val < 507 then [(⟨110, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] else [(⟨110, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 511 then (if i.val < 509 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)] else (if i.val < 510 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)])) else (if i.val < 512 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else (if i.val < 513 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 537 then (if i.val < 525 then (if i.val < 519 then (if i.val < 516 then (if i.val < 515 then [(⟨112, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, false)] else [(⟨243, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)]) else (if i.val < 517 then [(⟨243, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else (if i.val < 518 then [(⟨114, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 522 then (if i.val < 520 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else (if i.val < 521 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)])) else (if i.val < 523 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)] else (if i.val < 524 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 531 then (if i.val < 528 then (if i.val < 526 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)] else (if i.val < 527 then [(⟨116, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else [(⟨116, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)])) else (if i.val < 529 then [(⟨116, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] else (if i.val < 530 then [(⟨116, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)] else [(⟨116, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 534 then (if i.val < 532 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, true)] else (if i.val < 533 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)] else [(⟨117, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)])) else (if i.val < 535 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)] else (if i.val < 536 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] else [(⟨118, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 549 then (if i.val < 543 then (if i.val < 540 then (if i.val < 538 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)] else (if i.val < 539 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, true)] else [(⟨243, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨189, of_decide_eq_true rfl⟩, true), (⟨141, of_decide_eq_true rfl⟩, true)])) else (if i.val < 541 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else (if i.val < 542 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨120, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 546 then (if i.val < 544 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] else (if i.val < 545 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else [(⟨120, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)])) else (if i.val < 547 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, true)] else (if i.val < 548 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true), (⟨171, of_decide_eq_true rfl⟩, true)] else [(⟨120, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 555 then (if i.val < 552 then (if i.val < 550 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else (if i.val < 551 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)] else [(⟨243, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, false)])) else (if i.val < 553 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else (if i.val < 554 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨121, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 558 then (if i.val < 556 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] else (if i.val < 557 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] else [(⟨121, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)])) else (if i.val < 559 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, true)] else (if i.val < 560 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)] else [(⟨121, of_decide_eq_true rfl⟩, false), (⟨157, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 654 then (if i.val < 607 then (if i.val < 584 then (if i.val < 572 then (if i.val < 566 then (if i.val < 563 then (if i.val < 562 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)] else [(⟨121, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)]) else (if i.val < 564 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else (if i.val < 565 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] else [(⟨121, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 569 then (if i.val < 567 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)] else (if i.val < 568 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)] else [(⟨122, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)])) else (if i.val < 570 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, true)] else (if i.val < 571 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)] else [(⟨122, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 578 then (if i.val < 575 then (if i.val < 573 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)] else (if i.val < 574 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, true)] else [(⟨122, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, true)])) else (if i.val < 576 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else (if i.val < 577 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)] else [(⟨122, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 581 then (if i.val < 579 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else (if i.val < 580 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else [(⟨122, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)])) else (if i.val < 582 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)] else (if i.val < 583 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨122, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, false)]))))) else (if i.val < 595 then (if i.val < 589 then (if i.val < 586 then (if i.val < 585 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true), (⟨105, of_decide_eq_true rfl⟩, false)] else [(⟨122, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, true)]) else (if i.val < 587 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] else (if i.val < 588 then [(⟨91, of_decide_eq_true rfl⟩, true), (⟨18, of_decide_eq_true rfl⟩, true)] else [(⟨112, of_decide_eq_true rfl⟩, false), (⟨202, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 592 then (if i.val < 590 then [(⟨209, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, false)] else (if i.val < 591 then [(⟨209, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, false)] else [(⟨124, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)])) else (if i.val < 593 then [(⟨125, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else (if i.val < 594 then [(⟨125, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨125, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 601 then (if i.val < 598 then (if i.val < 596 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)] else (if i.val < 597 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)])) else (if i.val < 599 then [(⟨127, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)] else (if i.val < 600 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 604 then (if i.val < 602 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else (if i.val < 603 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)])) else (if i.val < 605 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨236, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)] else (if i.val < 606 then [(⟨130, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, true)] else [(⟨131, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 630 then (if i.val < 618 then (if i.val < 612 then (if i.val < 609 then (if i.val < 608 then [(⟨131, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)] else [(⟨132, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)]) else (if i.val < 610 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)] else (if i.val < 611 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] else [(⟨133, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 615 then (if i.val < 613 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, true)] else (if i.val < 614 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)] else [(⟨133, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)])) else (if i.val < 616 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, true)] else (if i.val < 617 then [(⟨140, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true), (⟨272, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true), (⟨54, of_decide_eq_true rfl⟩, true)] else [(⟨140, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true), (⟨272, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 624 then (if i.val < 621 then (if i.val < 619 then [(⟨140, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true), (⟨272, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true), (⟨198, of_decide_eq_true rfl⟩, false)] else (if i.val < 620 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨205, of_decide_eq_true rfl⟩, true)])) else (if i.val < 622 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else (if i.val < 623 then [(⟨137, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else [(⟨137, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 627 then (if i.val < 625 then [(⟨137, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else (if i.val < 626 then [(⟨137, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨137, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)])) else (if i.val < 628 then [(⟨137, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)] else (if i.val < 629 then [(⟨166, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)] else [(⟨137, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 642 then (if i.val < 636 then (if i.val < 633 then (if i.val < 631 then [(⟨137, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)] else (if i.val < 632 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else [(⟨138, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)])) else (if i.val < 634 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)] else (if i.val < 635 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else [(⟨138, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 639 then (if i.val < 637 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)] else (if i.val < 638 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)] else [(⟨138, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)])) else (if i.val < 640 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨193, of_decide_eq_true rfl⟩, true)] else (if i.val < 641 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else [(⟨138, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 648 then (if i.val < 645 then (if i.val < 643 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else (if i.val < 644 then [(⟨139, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨139, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)])) else (if i.val < 646 then [(⟨139, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else (if i.val < 647 then [(⟨139, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)] else [(⟨140, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 651 then (if i.val < 649 then [(⟨140, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else (if i.val < 650 then [(⟨140, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else [(⟨140, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨189, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, true)])) else (if i.val < 652 then [(⟨140, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else (if i.val < 653 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else [(⟨141, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true), (⟨120, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 701 then (if i.val < 677 then (if i.val < 665 then (if i.val < 659 then (if i.val < 656 then (if i.val < 655 then [(⟨141, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)] else [(⟨141, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, true)]) else (if i.val < 657 then [(⟨141, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else (if i.val < 658 then [(⟨141, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨141, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 662 then (if i.val < 660 then [(⟨141, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else (if i.val < 661 then [(⟨141, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, true)] else [(⟨142, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)])) else (if i.val < 663 then [(⟨142, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, true)] else (if i.val < 664 then [(⟨142, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] else [(⟨143, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 671 then (if i.val < 668 then (if i.val < 666 then [(⟨143, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else (if i.val < 667 then [(⟨143, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else [(⟨143, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)])) else (if i.val < 669 then [(⟨144, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)] else (if i.val < 670 then [(⟨144, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)] else [(⟨145, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 674 then (if i.val < 672 then [(⟨146, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)] else (if i.val < 673 then [(⟨147, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨147, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)])) else (if i.val < 675 then [(⟨147, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)] else (if i.val < 676 then [(⟨148, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨149, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 689 then (if i.val < 683 then (if i.val < 680 then (if i.val < 678 then [(⟨149, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)] else (if i.val < 679 then [(⟨150, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else [(⟨150, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)])) else (if i.val < 681 then [(⟨150, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] else (if i.val < 682 then [(⟨151, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)] else [(⟨151, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨244, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 686 then (if i.val < 684 then [(⟨152, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else (if i.val < 685 then [(⟨152, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, true)] else [(⟨153, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)])) else (if i.val < 687 then [(⟨154, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] else (if i.val < 688 then [(⟨155, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)] else [(⟨155, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 695 then (if i.val < 692 then (if i.val < 690 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else (if i.val < 691 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)])) else (if i.val < 693 then [(⟨157, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else (if i.val < 694 then [(⟨158, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨158, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 698 then (if i.val < 696 then [(⟨159, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else (if i.val < 697 then [(⟨160, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, true)] else [(⟨160, of_decide_eq_true rfl⟩, false), (⟨226, of_decide_eq_true rfl⟩, true)])) else (if i.val < 699 then [(⟨161, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)] else (if i.val < 700 then [(⟨161, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)] else [(⟨162, of_decide_eq_true rfl⟩, false), (⟨161, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 724 then (if i.val < 712 then (if i.val < 706 then (if i.val < 703 then (if i.val < 702 then [(⟨162, of_decide_eq_true rfl⟩, false), (⟨228, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)]) else (if i.val < 704 then [(⟨163, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] else (if i.val < 705 then [(⟨165, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else [(⟨165, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 709 then (if i.val < 707 then [(⟨165, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true)] else (if i.val < 708 then [(⟨165, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, true)] else [(⟨166, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)])) else (if i.val < 710 then [(⟨166, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else (if i.val < 711 then [(⟨166, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)] else [(⟨166, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 718 then (if i.val < 715 then (if i.val < 713 then [(⟨166, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else (if i.val < 714 then [(⟨166, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, true)] else [(⟨166, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, true)])) else (if i.val < 716 then [(⟨166, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)] else (if i.val < 717 then [(⟨166, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, true)] else [(⟨166, of_decide_eq_true rfl⟩, false), (⟨236, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 721 then (if i.val < 719 then [(⟨166, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else (if i.val < 720 then [(⟨166, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else [(⟨166, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)])) else (if i.val < 722 then [(⟨167, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else (if i.val < 723 then [(⟨167, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, false)]))))) else (if i.val < 736 then (if i.val < 730 then (if i.val < 727 then (if i.val < 725 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, false)] else (if i.val < 726 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else [(⟨168, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)])) else (if i.val < 728 then [(⟨241, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else (if i.val < 729 then [(⟨168, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] else [(⟨168, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 733 then (if i.val < 731 then [(⟨168, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else (if i.val < 732 then [(⟨168, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)] else [(⟨168, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)])) else (if i.val < 734 then [(⟨241, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else (if i.val < 735 then [(⟨168, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else [(⟨168, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 742 then (if i.val < 739 then (if i.val < 737 then [(⟨168, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else (if i.val < 738 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, false)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, false)])) else (if i.val < 740 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, false)] else (if i.val < 741 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, false)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 745 then (if i.val < 743 then [(⟨251, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, false)] else (if i.val < 744 then [(⟨259, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true), (⟨221, of_decide_eq_true rfl⟩, true)] else [(⟨202, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)])) else (if i.val < 746 then [(⟨170, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else (if i.val < 747 then [(⟨170, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨170, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)])))))))))) else (if i.val < 1122 then (if i.val < 935 then (if i.val < 841 then (if i.val < 794 then (if i.val < 771 then (if i.val < 759 then (if i.val < 753 then (if i.val < 750 then (if i.val < 749 then [(⟨170, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨169, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)]) else (if i.val < 751 then [(⟨169, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else (if i.val < 752 then [(⟨170, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)] else [(⟨170, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 756 then (if i.val < 754 then [(⟨170, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else (if i.val < 755 then [(⟨170, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] else [(⟨170, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)])) else (if i.val < 757 then [(⟨170, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨213, of_decide_eq_true rfl⟩, true)] else (if i.val < 758 then [(⟨170, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] else [(⟨170, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 765 then (if i.val < 762 then (if i.val < 760 then [(⟨170, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)] else (if i.val < 761 then [(⟨170, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else [(⟨113, of_decide_eq_true rfl⟩, true), (⟨10, of_decide_eq_true rfl⟩, true)])) else (if i.val < 763 then [(⟨242, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true), (⟨212, of_decide_eq_true rfl⟩, true)] else (if i.val < 764 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true), (⟨138, of_decide_eq_true rfl⟩, true)] else [(⟨209, of_decide_eq_true rfl⟩, true), (⟨54, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 768 then (if i.val < 766 then [(⟨242, of_decide_eq_true rfl⟩, true), (⟨23, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true), (⟨44, of_decide_eq_true rfl⟩, true)] else (if i.val < 767 then [(⟨242, of_decide_eq_true rfl⟩, true), (⟨23, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨242, of_decide_eq_true rfl⟩, true), (⟨23, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true), (⟨141, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)])) else (if i.val < 769 then [(⟨242, of_decide_eq_true rfl⟩, true), (⟨23, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true), (⟨141, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else (if i.val < 770 then [(⟨242, of_decide_eq_true rfl⟩, true), (⟨23, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true), (⟨183, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)] else [(⟨242, of_decide_eq_true rfl⟩, true), (⟨23, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true), (⟨183, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 782 then (if i.val < 776 then (if i.val < 773 then (if i.val < 772 then [(⟨209, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, false), (⟨189, of_decide_eq_true rfl⟩, true)] else [(⟨172, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)]) else (if i.val < 774 then [(⟨174, of_decide_eq_true rfl⟩, false), (⟨173, of_decide_eq_true rfl⟩, true)] else (if i.val < 775 then [(⟨175, of_decide_eq_true rfl⟩, false), (⟨174, of_decide_eq_true rfl⟩, true)] else [(⟨177, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 779 then (if i.val < 777 then [(⟨177, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)] else (if i.val < 778 then [(⟨177, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] else [(⟨177, of_decide_eq_true rfl⟩, false), (⟨249, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)])) else (if i.val < 780 then [(⟨272, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else (if i.val < 781 then [(⟨178, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, true)] else [(⟨121, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 788 then (if i.val < 785 then (if i.val < 783 then [(⟨179, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] else (if i.val < 784 then [(⟨179, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else [(⟨179, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)])) else (if i.val < 786 then [(⟨179, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else (if i.val < 787 then [(⟨179, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, true)] else [(⟨179, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 791 then (if i.val < 789 then [(⟨179, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else (if i.val < 790 then [(⟨179, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] else [(⟨179, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)])) else (if i.val < 792 then [(⟨179, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)] else (if i.val < 793 then [(⟨179, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)] else [(⟨179, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 817 then (if i.val < 805 then (if i.val < 799 then (if i.val < 796 then (if i.val < 795 then [(⟨179, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else [(⟨180, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true)]) else (if i.val < 797 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] else (if i.val < 798 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else [(⟨181, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 802 then (if i.val < 800 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)] else (if i.val < 801 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)] else [(⟨181, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)])) else (if i.val < 803 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else (if i.val < 804 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] else [(⟨181, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 811 then (if i.val < 808 then (if i.val < 806 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)] else (if i.val < 807 then [(⟨182, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨182, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, true)])) else (if i.val < 809 then [(⟨183, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨247, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, false)] else (if i.val < 810 then [(⟨183, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else [(⟨183, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 814 then (if i.val < 812 then [(⟨183, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, true)] else (if i.val < 813 then [(⟨183, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] else [(⟨183, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨255, of_decide_eq_true rfl⟩, true)])) else (if i.val < 815 then [(⟨183, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true), (⟨255, of_decide_eq_true rfl⟩, true)] else (if i.val < 816 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 829 then (if i.val < 823 then (if i.val < 820 then (if i.val < 818 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] else (if i.val < 819 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)])) else (if i.val < 821 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, true)] else (if i.val < 822 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 826 then (if i.val < 824 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)] else (if i.val < 825 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, false), (⟨189, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)])) else (if i.val < 827 then [(⟨186, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else (if i.val < 828 then [(⟨186, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true), (⟨97, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 835 then (if i.val < 832 then (if i.val < 830 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)] else (if i.val < 831 then [(⟨188, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] else [(⟨188, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)])) else (if i.val < 833 then [(⟨188, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)] else (if i.val < 834 then [(⟨188, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)] else [(⟨189, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 838 then (if i.val < 836 then [(⟨190, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, false)] else (if i.val < 837 then [(⟨190, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else [(⟨191, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)])) else (if i.val < 839 then [(⟨192, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)] else (if i.val < 840 then [(⟨192, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else [(⟨193, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 888 then (if i.val < 864 then (if i.val < 852 then (if i.val < 846 then (if i.val < 843 then (if i.val < 842 then [(⟨193, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else [(⟨194, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)]) else (if i.val < 844 then [(⟨194, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false)] else (if i.val < 845 then [(⟨194, of_decide_eq_true rfl⟩, false), (⟨248, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true)] else [(⟨195, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 849 then (if i.val < 847 then [(⟨195, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else (if i.val < 848 then [(⟨195, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else [(⟨195, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)])) else (if i.val < 850 then [(⟨196, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, true)] else (if i.val < 851 then [(⟨196, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)] else [(⟨196, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨167, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 858 then (if i.val < 855 then (if i.val < 853 then [(⟨196, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)] else (if i.val < 854 then [(⟨196, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else [(⟨196, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, true)])) else (if i.val < 856 then [(⟨196, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, true)] else (if i.val < 857 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, true)] else [(⟨197, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 861 then (if i.val < 859 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, true)] else (if i.val < 860 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true)] else [(⟨197, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)])) else (if i.val < 862 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else (if i.val < 863 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)] else [(⟨197, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 876 then (if i.val < 870 then (if i.val < 867 then (if i.val < 865 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else (if i.val < 866 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨197, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)])) else (if i.val < 868 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, true)] else (if i.val < 869 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)] else [(⟨197, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 873 then (if i.val < 871 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else (if i.val < 872 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨197, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)])) else (if i.val < 874 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨157, of_decide_eq_true rfl⟩, true)] else (if i.val < 875 then [(⟨198, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] else [(⟨198, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 882 then (if i.val < 879 then (if i.val < 877 then [(⟨198, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else (if i.val < 878 then [(⟨198, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)] else [(⟨198, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, false)])) else (if i.val < 880 then [(⟨198, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true), (⟨238, of_decide_eq_true rfl⟩, true)] else (if i.val < 881 then [(⟨199, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, true)] else [(⟨200, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 885 then (if i.val < 883 then [(⟨200, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)] else (if i.val < 884 then [(⟨200, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨200, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)])) else (if i.val < 886 then [(⟨200, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else (if i.val < 887 then [(⟨200, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)] else [(⟨200, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true), (⟨49, of_decide_eq_true rfl⟩, false)])))))) else (if i.val < 911 then (if i.val < 899 then (if i.val < 893 then (if i.val < 890 then (if i.val < 889 then [(⟨200, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true), (⟨109, of_decide_eq_true rfl⟩, false)] else [(⟨200, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true), (⟨97, of_decide_eq_true rfl⟩, false)]) else (if i.val < 891 then [(⟨200, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, false)] else (if i.val < 892 then [(⟨200, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true), (⟨171, of_decide_eq_true rfl⟩, true)] else [(⟨200, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true), (⟨238, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 896 then (if i.val < 894 then [(⟨200, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else (if i.val < 895 then [(⟨203, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else [(⟨203, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)])) else (if i.val < 897 then [(⟨203, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)] else (if i.val < 898 then [(⟨200, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else [(⟨200, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 905 then (if i.val < 902 then (if i.val < 900 then [(⟨200, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else (if i.val < 901 then [(⟨200, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] else [(⟨200, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)])) else (if i.val < 903 then [(⟨203, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, true)] else (if i.val < 904 then [(⟨203, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨203, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 908 then (if i.val < 906 then [(⟨203, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] else (if i.val < 907 then [(⟨203, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else [(⟨203, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)])) else (if i.val < 909 then [(⟨203, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)] else (if i.val < 910 then [(⟨203, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, true)] else [(⟨203, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 923 then (if i.val < 917 then (if i.val < 914 then (if i.val < 912 then [(⟨203, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)] else (if i.val < 913 then [(⟨203, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true)] else [(⟨203, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)])) else (if i.val < 915 then [(⟨203, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true), (⟨30, of_decide_eq_true rfl⟩, true)] else (if i.val < 916 then [(⟨203, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else [(⟨206, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 920 then (if i.val < 918 then [(⟨206, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, true)] else (if i.val < 919 then [(⟨209, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else [(⟨209, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)])) else (if i.val < 921 then [(⟨209, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)] else (if i.val < 922 then [(⟨209, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else [(⟨208, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 929 then (if i.val < 926 then (if i.val < 924 then [(⟨208, of_decide_eq_true rfl⟩, false), (⟨236, of_decide_eq_true rfl⟩, true)] else (if i.val < 925 then [(⟨209, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] else [(⟨209, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)])) else (if i.val < 927 then [(⟨209, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] else (if i.val < 928 then [(⟨166, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else [(⟨209, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 932 then (if i.val < 930 then [(⟨209, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else (if i.val < 931 then [(⟨209, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨249, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else [(⟨209, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true)])) else (if i.val < 933 then [(⟨210, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)] else (if i.val < 934 then [(⟨210, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)] else [(⟨210, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 1028 then (if i.val < 981 then (if i.val < 958 then (if i.val < 946 then (if i.val < 940 then (if i.val < 937 then (if i.val < 936 then [(⟨210, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else [(⟨210, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, true)]) else (if i.val < 938 then [(⟨211, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)] else (if i.val < 939 then [(⟨211, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true), (⟨113, of_decide_eq_true rfl⟩, true)] else [(⟨212, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 943 then (if i.val < 941 then [(⟨212, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false)] else (if i.val < 942 then [(⟨212, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, true)] else [(⟨212, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)])) else (if i.val < 944 then [(⟨213, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] else (if i.val < 945 then [(⟨214, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] else [(⟨214, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 952 then (if i.val < 949 then (if i.val < 947 then [(⟨214, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else (if i.val < 948 then [(⟨214, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨189, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)] else [(⟨214, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)])) else (if i.val < 950 then [(⟨214, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)] else (if i.val < 951 then [(⟨243, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false)] else [(⟨243, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 955 then (if i.val < 953 then [(⟨243, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false)] else (if i.val < 954 then [(⟨243, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false)] else [(⟨243, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)])) else (if i.val < 956 then [(⟨214, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)] else (if i.val < 957 then [(⟨214, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] else [(⟨214, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 969 then (if i.val < 963 then (if i.val < 960 then (if i.val < 959 then [(⟨215, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)] else [(⟨215, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)]) else (if i.val < 961 then [(⟨216, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else (if i.val < 962 then [(⟨216, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)] else [(⟨217, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 966 then (if i.val < 964 then [(⟨217, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else (if i.val < 965 then [(⟨218, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨161, of_decide_eq_true rfl⟩, true)])) else (if i.val < 967 then [(⟨220, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, true)] else (if i.val < 968 then [(⟨220, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)] else [(⟨221, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 975 then (if i.val < 972 then (if i.val < 970 then [(⟨221, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)] else (if i.val < 971 then [(⟨221, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else [(⟨221, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)])) else (if i.val < 973 then [(⟨221, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false)] else (if i.val < 974 then [(⟨221, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, true)] else [(⟨221, of_decide_eq_true rfl⟩, false), (⟨247, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 978 then (if i.val < 976 then [(⟨221, of_decide_eq_true rfl⟩, false), (⟨253, of_decide_eq_true rfl⟩, true)] else (if i.val < 977 then [(⟨221, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)] else [(⟨221, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)])) else (if i.val < 979 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else (if i.val < 980 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, true)] else [(⟨232, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, true), (⟨183, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1004 then (if i.val < 992 then (if i.val < 986 then (if i.val < 983 then (if i.val < 982 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)]) else (if i.val < 984 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, false)] else (if i.val < 985 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 989 then (if i.val < 987 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, true)] else (if i.val < 988 then [(⟨223, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else [(⟨223, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)])) else (if i.val < 990 then [(⟨223, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, true)] else (if i.val < 991 then [(⟨224, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else [(⟨224, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 998 then (if i.val < 995 then (if i.val < 993 then [(⟨224, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else (if i.val < 994 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)] else [(⟨226, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)])) else (if i.val < 996 then [(⟨226, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else (if i.val < 997 then [(⟨227, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, true)] else [(⟨228, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1001 then (if i.val < 999 then [(⟨228, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, true)] else (if i.val < 1000 then [(⟨229, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else [(⟨229, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1002 then [(⟨229, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true), (⟨252, of_decide_eq_true rfl⟩, true)] else (if i.val < 1003 then [(⟨229, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, true), (⟨251, of_decide_eq_true rfl⟩, true)] else [(⟨229, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1016 then (if i.val < 1010 then (if i.val < 1007 then (if i.val < 1005 then [(⟨230, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)] else (if i.val < 1006 then [(⟨230, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] else [(⟨230, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1008 then [(⟨230, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)] else (if i.val < 1009 then [(⟨230, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)] else [(⟨230, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1013 then (if i.val < 1011 then [(⟨231, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else (if i.val < 1012 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)] else [(⟨233, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1014 then [(⟨236, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, true)] else (if i.val < 1015 then [(⟨236, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)] else [(⟨236, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1022 then (if i.val < 1019 then (if i.val < 1017 then [(⟨236, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)] else (if i.val < 1018 then [(⟨236, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)] else [(⟨236, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1020 then [(⟨236, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, true)] else (if i.val < 1021 then [(⟨237, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1025 then (if i.val < 1023 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else (if i.val < 1024 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1026 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] else (if i.val < 1027 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 1075 then (if i.val < 1051 then (if i.val < 1039 then (if i.val < 1033 then (if i.val < 1030 then (if i.val < 1029 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1031 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, true)] else (if i.val < 1032 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1036 then (if i.val < 1034 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else (if i.val < 1035 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1037 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else (if i.val < 1038 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1045 then (if i.val < 1042 then (if i.val < 1040 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)] else (if i.val < 1041 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1043 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else (if i.val < 1044 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨247, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨248, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1048 then (if i.val < 1046 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨249, of_decide_eq_true rfl⟩, true)] else (if i.val < 1047 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨253, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1049 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true), (⟨84, of_decide_eq_true rfl⟩, true)] else (if i.val < 1050 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1063 then (if i.val < 1057 then (if i.val < 1054 then (if i.val < 1052 then [(⟨239, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)] else (if i.val < 1053 then [(⟨240, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨240, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1055 then [(⟨240, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else (if i.val < 1056 then [(⟨241, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else [(⟨241, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1060 then (if i.val < 1058 then [(⟨241, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)] else (if i.val < 1059 then [(⟨241, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)] else [(⟨241, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1061 then [(⟨241, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)] else (if i.val < 1062 then [(⟨241, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else [(⟨242, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1069 then (if i.val < 1066 then (if i.val < 1064 then [(⟨242, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else (if i.val < 1065 then [(⟨242, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, true)] else [(⟨242, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1067 then [(⟨242, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, true)] else (if i.val < 1068 then [(⟨242, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)] else [(⟨242, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1072 then (if i.val < 1070 then [(⟨242, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)] else (if i.val < 1071 then [(⟨242, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else [(⟨242, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1073 then [(⟨242, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)] else (if i.val < 1074 then [(⟨242, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, false)] else [(⟨242, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1098 then (if i.val < 1086 then (if i.val < 1080 then (if i.val < 1077 then (if i.val < 1076 then [(⟨242, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else [(⟨243, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1078 then [(⟨243, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else (if i.val < 1079 then [(⟨243, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨243, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1083 then (if i.val < 1081 then [(⟨243, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, true)] else (if i.val < 1082 then [(⟨243, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else [(⟨243, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1084 then [(⟨243, of_decide_eq_true rfl⟩, false), (⟨193, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else (if i.val < 1085 then [(⟨243, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨243, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1092 then (if i.val < 1089 then (if i.val < 1087 then [(⟨243, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)] else (if i.val < 1088 then [(⟨245, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] else [(⟨245, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1090 then [(⟨245, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else (if i.val < 1091 then [(⟨244, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨244, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1095 then (if i.val < 1093 then [(⟨244, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else (if i.val < 1094 then [(⟨246, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨250, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1096 then [(⟨250, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else (if i.val < 1097 then [(⟨250, of_decide_eq_true rfl⟩, false), (⟨189, of_decide_eq_true rfl⟩, true)] else [(⟨250, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1110 then (if i.val < 1104 then (if i.val < 1101 then (if i.val < 1099 then [(⟨250, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, true)] else (if i.val < 1100 then [(⟨251, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨251, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1102 then [(⟨251, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else (if i.val < 1103 then [(⟨251, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else [(⟨251, of_decide_eq_true rfl⟩, false), (⟨205, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1107 then (if i.val < 1105 then [(⟨251, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)] else (if i.val < 1106 then [(⟨251, of_decide_eq_true rfl⟩, false), (⟨247, of_decide_eq_true rfl⟩, true)] else [(⟨251, of_decide_eq_true rfl⟩, false), (⟨248, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1108 then [(⟨251, of_decide_eq_true rfl⟩, false), (⟨253, of_decide_eq_true rfl⟩, true)] else (if i.val < 1109 then [(⟨251, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else [(⟨251, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1116 then (if i.val < 1113 then (if i.val < 1111 then [(⟨252, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 1112 then [(⟨252, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else [(⟨252, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1114 then [(⟨252, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else (if i.val < 1115 then [(⟨254, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨254, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1119 then (if i.val < 1117 then [(⟨255, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true), (⟨44, of_decide_eq_true rfl⟩, true)] else (if i.val < 1118 then [(⟨255, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨255, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1120 then [(⟨255, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)] else (if i.val < 1121 then [(⟨255, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else [(⟨255, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)]))))))))) else (if i.val < 1309 then (if i.val < 1215 then (if i.val < 1168 then (if i.val < 1145 then (if i.val < 1133 then (if i.val < 1127 then (if i.val < 1124 then (if i.val < 1123 then [(⟨255, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else [(⟨255, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1125 then [(⟨255, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] else (if i.val < 1126 then [(⟨255, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, true)] else [(⟨255, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1130 then (if i.val < 1128 then [(⟨255, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else (if i.val < 1129 then [(⟨255, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else [(⟨255, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1131 then [(⟨256, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)] else (if i.val < 1132 then [(⟨256, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else [(⟨257, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1139 then (if i.val < 1136 then (if i.val < 1134 then [(⟨257, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] else (if i.val < 1135 then [(⟨258, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)] else [(⟨258, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1137 then [(⟨259, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, true)] else (if i.val < 1138 then [(⟨260, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)] else [(⟨261, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1142 then (if i.val < 1140 then [(⟨261, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] else (if i.val < 1141 then [(⟨261, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)] else [(⟨261, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true), (⟨76, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1143 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else (if i.val < 1144 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1156 then (if i.val < 1150 then (if i.val < 1147 then (if i.val < 1146 then [(⟨266, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] else [(⟨266, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1148 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else (if i.val < 1149 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)] else [(⟨267, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1153 then (if i.val < 1151 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else (if i.val < 1152 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true)] else [(⟨267, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1154 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, true)] else (if i.val < 1155 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1162 then (if i.val < 1159 then (if i.val < 1157 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨205, of_decide_eq_true rfl⟩, true)] else (if i.val < 1158 then [(⟨241, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true)] else [(⟨271, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1160 then [(⟨241, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else (if i.val < 1161 then [(⟨241, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else [(⟨241, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1165 then (if i.val < 1163 then [(⟨272, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else (if i.val < 1164 then [(⟨272, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨272, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1166 then [(⟨137, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else (if i.val < 1167 then [(⟨272, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)] else [(⟨272, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1191 then (if i.val < 1179 then (if i.val < 1173 then (if i.val < 1170 then (if i.val < 1169 then [(⟨272, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)] else [(⟨272, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1171 then [(⟨272, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, true)] else (if i.val < 1172 then [(⟨273, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1176 then (if i.val < 1174 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else (if i.val < 1175 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1177 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, true)] else (if i.val < 1178 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 1185 then (if i.val < 1182 then (if i.val < 1180 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)] else (if i.val < 1181 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1183 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)] else (if i.val < 1184 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1188 then (if i.val < 1186 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else (if i.val < 1187 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1189 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, false)] else (if i.val < 1190 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1203 then (if i.val < 1197 then (if i.val < 1194 then (if i.val < 1192 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else (if i.val < 1193 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1195 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)] else (if i.val < 1196 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 1200 then (if i.val < 1198 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true)] else (if i.val < 1199 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false)])) else (if i.val < 1201 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨31, of_decide_eq_true rfl⟩, true)] else (if i.val < 1202 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1209 then (if i.val < 1206 then (if i.val < 1204 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)] else (if i.val < 1205 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, false)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1207 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] else (if i.val < 1208 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1212 then (if i.val < 1210 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else (if i.val < 1211 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1213 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)] else (if i.val < 1214 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 1262 then (if i.val < 1238 then (if i.val < 1226 then (if i.val < 1220 then (if i.val < 1217 then (if i.val < 1216 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1218 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else (if i.val < 1219 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1223 then (if i.val < 1221 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else (if i.val < 1222 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1224 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else (if i.val < 1225 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1232 then (if i.val < 1229 then (if i.val < 1227 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else (if i.val < 1228 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1230 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] else (if i.val < 1231 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1235 then (if i.val < 1233 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)] else (if i.val < 1234 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, false)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1236 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else (if i.val < 1237 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false)]))))) else (if i.val < 1250 then (if i.val < 1244 then (if i.val < 1241 then (if i.val < 1239 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else (if i.val < 1240 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1242 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else (if i.val < 1243 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1247 then (if i.val < 1245 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)] else (if i.val < 1246 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1248 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else (if i.val < 1249 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1256 then (if i.val < 1253 then (if i.val < 1251 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] else (if i.val < 1252 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1254 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)] else (if i.val < 1255 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1259 then (if i.val < 1257 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else (if i.val < 1258 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1260 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, true)] else (if i.val < 1261 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1285 then (if i.val < 1273 then (if i.val < 1267 then (if i.val < 1264 then (if i.val < 1263 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1265 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 1266 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1270 then (if i.val < 1268 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else (if i.val < 1269 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1271 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false)] else (if i.val < 1272 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1279 then (if i.val < 1276 then (if i.val < 1274 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else (if i.val < 1275 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1277 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else (if i.val < 1278 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1282 then (if i.val < 1280 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)] else (if i.val < 1281 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1283 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else (if i.val < 1284 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1297 then (if i.val < 1291 then (if i.val < 1288 then (if i.val < 1286 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)] else (if i.val < 1287 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1289 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] else (if i.val < 1290 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1294 then (if i.val < 1292 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)] else (if i.val < 1293 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1295 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)] else (if i.val < 1296 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1303 then (if i.val < 1300 then (if i.val < 1298 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] else (if i.val < 1299 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1301 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else (if i.val < 1302 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨157, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1306 then (if i.val < 1304 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨161, of_decide_eq_true rfl⟩, true)] else (if i.val < 1305 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨162, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1307 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true)] else (if i.val < 1308 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 1403 then (if i.val < 1356 then (if i.val < 1332 then (if i.val < 1320 then (if i.val < 1314 then (if i.val < 1311 then (if i.val < 1310 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨167, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1312 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, true)] else (if i.val < 1313 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1317 then (if i.val < 1315 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, true)] else (if i.val < 1316 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1318 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else (if i.val < 1319 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1326 then (if i.val < 1323 then (if i.val < 1321 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, true)] else (if i.val < 1322 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1324 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, true)] else (if i.val < 1325 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨186, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1329 then (if i.val < 1327 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, true)] else (if i.val < 1328 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨189, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1330 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)] else (if i.val < 1331 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨193, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1344 then (if i.val < 1338 then (if i.val < 1335 then (if i.val < 1333 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, true)] else (if i.val < 1334 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1336 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)] else (if i.val < 1337 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1341 then (if i.val < 1339 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] else (if i.val < 1340 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨205, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1342 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, true)] else (if i.val < 1343 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1350 then (if i.val < 1347 then (if i.val < 1345 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)] else (if i.val < 1346 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1348 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)] else (if i.val < 1349 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨213, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1353 then (if i.val < 1351 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, true)] else (if i.val < 1352 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1354 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)] else (if i.val < 1355 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1379 then (if i.val < 1367 then (if i.val < 1361 then (if i.val < 1358 then (if i.val < 1357 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1359 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, true)] else (if i.val < 1360 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨228, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1364 then (if i.val < 1362 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)] else (if i.val < 1363 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1365 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else (if i.val < 1366 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1373 then (if i.val < 1370 then (if i.val < 1368 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, true)] else (if i.val < 1369 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨236, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1371 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, true)] else (if i.val < 1372 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1376 then (if i.val < 1374 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)] else (if i.val < 1375 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1377 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨247, of_decide_eq_true rfl⟩, true)] else (if i.val < 1378 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨248, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨249, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1391 then (if i.val < 1385 then (if i.val < 1382 then (if i.val < 1380 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, true)] else (if i.val < 1381 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1383 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨253, of_decide_eq_true rfl⟩, true)] else (if i.val < 1384 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1388 then (if i.val < 1386 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, true)] else (if i.val < 1387 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1389 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)] else (if i.val < 1390 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1397 then (if i.val < 1394 then (if i.val < 1392 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else (if i.val < 1393 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1395 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)] else (if i.val < 1396 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1400 then (if i.val < 1398 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, true)] else (if i.val < 1399 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1401 then [(⟨96, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else (if i.val < 1402 then [(⟨203, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨209, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 1450 then (if i.val < 1426 then (if i.val < 1414 then (if i.val < 1408 then (if i.val < 1405 then (if i.val < 1404 then [(⟨137, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨166, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1406 then [(⟨243, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else (if i.val < 1407 then [(⟨40, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨214, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1411 then (if i.val < 1409 then [(⟨65, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else (if i.val < 1410 then [(⟨211, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨267, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1412 then [(⟨241, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else (if i.val < 1413 then [(⟨242, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1420 then (if i.val < 1417 then (if i.val < 1415 then [(⟨197, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else (if i.val < 1416 then [(⟨45, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨170, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1418 then [(⟨44, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else (if i.val < 1419 then [(⟨185, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨46, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1423 then (if i.val < 1421 then [(⟨183, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else (if i.val < 1422 then [(⟨141, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨155, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1424 then [(⟨250, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else (if i.val < 1425 then [(⟨252, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨272, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1438 then (if i.val < 1432 then (if i.val < 1429 then (if i.val < 1427 then [(⟨136, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else (if i.val < 1428 then [(⟨53, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨76, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1430 then [(⟨101, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else (if i.val < 1431 then [(⟨207, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨187, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1435 then (if i.val < 1433 then [(⟨157, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else (if i.val < 1434 then [(⟨215, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨181, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1436 then [(⟨68, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else (if i.val < 1437 then [(⟨121, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨255, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1444 then (if i.val < 1441 then (if i.val < 1439 then [(⟨230, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else (if i.val < 1440 then [(⟨251, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨85, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1442 then [(⟨200, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else (if i.val < 1443 then [(⟨42, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨202, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1447 then (if i.val < 1445 then [(⟨7, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else (if i.val < 1446 then [(⟨115, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1448 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)] else (if i.val < 1449 then [(⟨96, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨203, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1473 then (if i.val < 1461 then (if i.val < 1455 then (if i.val < 1452 then (if i.val < 1451 then [(⟨209, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨137, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1453 then [(⟨166, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else (if i.val < 1454 then [(⟨243, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1458 then (if i.val < 1456 then [(⟨214, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else (if i.val < 1457 then [(⟨65, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨211, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1459 then [(⟨267, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else (if i.val < 1460 then [(⟨241, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨242, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1467 then (if i.val < 1464 then (if i.val < 1462 then [(⟨262, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else (if i.val < 1463 then [(⟨197, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1465 then [(⟨170, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else (if i.val < 1466 then [(⟨44, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1470 then (if i.val < 1468 then [(⟨46, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else (if i.val < 1469 then [(⟨183, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨141, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1471 then [(⟨155, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else (if i.val < 1472 then [(⟨250, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨252, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1485 then (if i.val < 1479 then (if i.val < 1476 then (if i.val < 1474 then [(⟨272, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else (if i.val < 1475 then [(⟨136, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨53, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1477 then [(⟨76, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else (if i.val < 1478 then [(⟨101, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨207, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1482 then (if i.val < 1480 then [(⟨187, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else (if i.val < 1481 then [(⟨157, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨215, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1483 then [(⟨181, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else (if i.val < 1484 then [(⟨68, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨121, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1491 then (if i.val < 1488 then (if i.val < 1486 then [(⟨255, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else (if i.val < 1487 then [(⟨230, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨251, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1489 then [(⟨85, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else (if i.val < 1490 then [(⟨200, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1494 then (if i.val < 1492 then [(⟨7, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else (if i.val < 1493 then [(⟨115, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1495 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)] else (if i.val < 1496 then [(⟨40, of_decide_eq_true rfl⟩, true)] else [(⟨243, of_decide_eq_true rfl⟩, true)])))))))))))
/-- The coverage subtree at node 2; `checked2` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert2 : Certificate 276 598 1497 := (.reject ⟨1495, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked2 : Certificate.checkMask projection candidates clauses 0 1099511627776 cert2 = true := by
  decide +kernel
/-- The coverage subtree at node 4; `checked4` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert4 : Certificate 276 598 1497 := (.reject ⟨112, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked4 : Certificate.checkMask projection candidates clauses 1099511627776 36893488147419103232 cert4 = true := by
  decide +kernel
/-- The coverage subtree at node 6; `checked6` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert6 : Certificate 276 598 1497 := (.reject ⟨113, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked6 : Certificate.checkMask projection candidates clauses 36893489246930731008 42535295865117307932921825928971026432 cert6 = true := by
  decide +kernel
/-- The coverage subtree at node 8; `checked8` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert8 : Certificate 276 598 1497 := (.reject ⟨114, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked8 : Certificate.checkMask projection candidates clauses 42535295865117307969815315175901757440 182687704666362864775460604089535377456991567872 cert8 = true := by
  decide +kernel
/-- The coverage subtree at node 10; `checked10` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert10 : Certificate 276 598 1497 := (.reject ⟨115, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked10 : Certificate.checkMask projection candidates clauses 182687704708898160640577912059350692632893325312 5986310706507378352962293074805895248510699696029696 cert10 = true := by
  decide +kernel
/-- The coverage subtree at node 12; `checked12` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert12 : Certificate 276 598 1497 := (.reject ⟨116, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked12 : Certificate.checkMask projection candidates clauses 5986493394212087251122933652717954599203332589355008 3064991081731777716716694054300618367237478244367204352 cert12 = true := by
  decide +kernel
/-- The coverage subtree at node 14; `checked14` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert14 : Certificate 276 598 1497 := (.reject ⟨117, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked14 : Certificate.checkMask projection candidates clauses 3070977575125989803967816987953336321836681576956559360 26328072917139296674479506920917608079723773850137277813577744384 cert14 = true := by
  decide +kernel
/-- The coverage subtree at node 16; `checked16` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert16 : Certificate 276 598 1497 := (.reject ⟨118, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked16 : Certificate.checkMask projection candidates clauses 26328072920210274249605496724885425067677110171973959390534303744 237142198758023568227473377297792835283496928595231875152809132048206089502588928 cert16 = true := by
  decide +kernel
/-- The coverage subtree at node 18; `checked18` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert18 : Certificate 276 598 1497 := (.reject ⟨293, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked18 : Certificate.checkMask projection candidates clauses 237142198758023594555546297508067084888993653480656942829919304022165480036892672 295147905179352825856 cert18 = true := by
  decide +kernel
/-- The coverage subtree at node 20; `checked20` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert20 : Certificate 276 598 1497 := (.reject ⟨294, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked20 : Certificate.checkMask projection candidates clauses 237142198758023594555546297508067084888993653480656942829919599170070659389718528 87112285931760246646623899502532662132736 cert20 = true := by
  decide +kernel
/-- The coverage subtree at node 22; `checked22` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert22 : Certificate 276 598 1497 := (.reject ⟨295, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked22 : Certificate.checkMask projection candidates clauses 237142198758023594555546297508067084889080765766588703076566223069573192051851264 196159429230833773869868419475239575503198607639501078528 cert22 = true := by
  decide +kernel
/-- The coverage subtree at node 24; `checked24` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert24 : Certificate 276 598 1497 := (.reject ⟨306, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked24 : Certificate.checkMask projection candidates clauses 237142198758023594555546493667496315722854635635008178316141726268180831552929792 147573952589676412928 cert24 = true := by
  decide +kernel
/-- The coverage subtree at node 26; `checked26` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert26 : Certificate 276 598 1497 := (.reject ⟨592, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked26 : Certificate.checkMask projection candidates clauses 237142198758023594555546493667496315722854635635008178316141873842133421229342720 680564733841876926926749214863536422912 cert26 = true := by
  decide +kernel
/-- The coverage subtree at node 28; `checked28` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert28 : Certificate 276 598 1497 := (.reject ⟨621, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked28 : Certificate.checkMask projection candidates clauses 237142198758023594555546493667496315722855316199742020193068800591348284765765632 144115188075855872 cert28 = true := by
  decide +kernel
/-- The coverage subtree at node 31; `checked31` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert31 : Certificate 276 598 1497 := (.reject ⟨799, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked31 : Certificate.checkMask projection candidates clauses 237142198758023594555546493667496315722855316199742020193068800735463472841621504 46768052394588893382517914646921056629024201113600 cert31 = true := by
  decide +kernel
/-- The coverage subtree at node 33; `checked33` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert33 : Certificate 276 598 1497 := (.reject ⟨706, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked33 : Certificate.checkMask projection candidates clauses 237142198758023594555546493667543083775249905093124538107715721792092462682996736 23384026197294446691258957323460528314529280425984 cert33 = true := by
  decide +kernel
/-- The coverage subtree at node 35; `checked35` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert35 : Certificate 276 598 1497 := (.reject ⟨707, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked35 : Certificate.checkMask projection candidates clauses 237142198758023594555546493667566467801447199539815797065039182320406957603684352 55213970774324510299478046898216203619608871777363092441300228150132736 cert35 = true := by
  decide +kernel
/-- The coverage subtree at node 37; `checked37` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert37 : Certificate 276 598 1497 := (.reject ⟨800, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked37 : Certificate.checkMask projection candidates clauses 237142198813237565329871003967044514699663403159424668842402274761707151394078720 1532495540865888858358347027150309183618739156543340544 cert37 = true := by
  decide +kernel
/-- The coverage subtree at node 39; `checked39` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert39 : Certificate 276 598 1497 := (.reject ⟨805, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked39 : Certificate.checkMask projection candidates clauses 237142198813237565329871005499540055565552261517771695992711458380446273577680896 13803492693581127574869511724554050904902217944340773110325082807336960 cert39 = true := by
  decide +kernel
/-- The coverage subtree at node 41; `checked41` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert41 : Certificate 276 598 1497 := (.reject ⟨944, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked41 : Certificate.checkMask projection candidates clauses 237142198827041058023452133074409567290106312422673913937052231490771322025279488 174224571863520493293247799005099684003840 cert41 = true := by
  decide +kernel
/-- The coverage subtree at node 43; `checked43` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert43 : Certificate 276 598 1497 := (.reject ⟨627, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked43 : Certificate.checkMask projection candidates clauses 237142198827041058023452133074409567290280536994537434430345479289776387349544960 118571099379011784113736688648896417641748464297615937576404566024103079111032832 cert43 = true := by
  decide +kernel
/-- The coverage subtree at node 45; `checked45` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert45 : Certificate 276 598 1497 := (.reject ⟨945, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked45 : Certificate.checkMask projection candidates clauses 355713298206052842137188821723305984932029001292153372006750045313879432100839424 842498333348457493583344221469363458551160763204392890068847558656 cert45 = true := by
  decide +kernel
/-- The coverage subtree at node 47; `checked47` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert47 : Certificate 276 598 1497 := (.reject ⟨957, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked47 : Certificate.checkMask projection candidates clauses 355713298206053684635522170180799568276250470655611923167513249706769466588659712 52656145834278593348959013841835216159447547700274555661515227136 cert47 = true := by
  decide +kernel
/-- The coverage subtree at node 49; `checked49` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert49 : Certificate 276 598 1497 := (.reject ⟨965, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked49 : Certificate.checkMask projection candidates clauses 355713298206053737291668004459392917235264312490828082615060949981325093744148480 2923003274661805836407369665432566039346224824320 cert49 = true := by
  decide +kernel
/-- The coverage subtree at node 51; `checked51` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert51 : Certificate 276 598 1497 := (.reject ⟨698, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked51 : Certificate.checkMask projection candidates clauses 355713298206053737291668004459395840238538974296664489984726382547364405609234432 34359738369 cert51 = true := by
  decide +kernel
/-- The coverage subtree at node 53; `checked53` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert53 : Certificate 276 598 1497 := (.reject ⟨0, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked53 : Certificate.checkMask projection candidates clauses 355713298206053737291668004459395840238538974296664489984726382547364405609234433 215679573337205118357336120696157045389097155380324579848863241732096 cert53 = true := by
  decide +kernel
/-- The coverage subtree at node 55; `checked55` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert55 : Certificate 276 598 1497 := (.reject ⟨996, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked55 : Certificate.checkMask projection candidates clauses 355713298206269416865005209577753176359235131342053587140106707127213234491228161 11692013098647223345629478661730264157281820082176 cert55 = true := by
  decide +kernel
/-- The coverage subtree at node 57; `checked57` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert57 : Certificate 276 598 1497 := (.reject ⟨1148, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked57 : Certificate.checkMask projection candidates clauses 355713298206269416865005209577764868372333778565399216618768437391370481951571969 20769187434139310514122019676618752 cert57 = true := by
  decide +kernel
/-- The coverage subtree at node 59; `checked59` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert59 : Certificate 276 598 1497 := (.reject ⟨1496, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked59 : Certificate.checkMask projection candidates clauses 355713298206269416865005209577764868372333778586168404052907747905492467268452353 14134776518227074636666380005943348126619871175004951664972849644700696576 cert59 = true := by
  decide +kernel
/-- The coverage subtree at node 61; `checked61` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert61 : Certificate 276 598 1497 := (.reject ⟨110, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked61 : Certificate.checkMask projection candidates clauses 355713312341045935092079846244144874315681905206039579057859412878342077609410561 50216813883093446110686315385661331328818843555746635841536 cert61 = true := by
  decide +kernel
/-- The coverage subtree at node 63; `checked63` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert63 : Certificate 276 598 1497 := (.reject ⟨145, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked63 : Certificate.checkMask projection candidates clauses 355713312341045935092130063058027967761792591521425240389188231721897789885513729 584115552256 cert63 = true := by
  decide +kernel
/-- The coverage subtree at node 65; `checked65` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert65 : Certificate 276 598 1497 := (.reject ⟨146, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked65 : Certificate.checkMask projection candidates clauses 355713312341045935092130063058027967761792591521425240389188231721898339641327617 1496577676626844588240573268701473812127709283745792 cert65 = true := by
  decide +kernel
/-- The coverage subtree at node 67; `checked67` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert67 : Certificate 276 598 1497 := (.reject ⟨181, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked67 : Certificate.checkMask projection candidates clauses 355713312341045935092130063059524545438419436109665813657889705534026014565335041 748288838313422294120286634350736906063871821742080 cert67 = true := by
  decide +kernel
/-- The coverage subtree at node 69; `checked69` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert69 : Certificate 276 598 1497 := (.reject ⟨755, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked69 : Certificate.checkMask projection candidates clauses 355713312341045935092130063060272834276732858403786100292240442440089852027338753 1267650600228229401531062943744 cert69 = true := by
  decide +kernel
/-- The coverage subtree at node 71; `checked71` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert71 : Certificate 276 598 1497 := (.reject ⟨756, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked71 : Certificate.checkMask projection candidates clauses 355713312341045935092130063060272834276732858403787367942840670669491348730544129 13164036458569648337239753460458804039861886925068638941148610560 cert71 = true := by
  decide +kernel
/-- The coverage subtree at node 73; `checked73` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert73 : Certificate 276 598 1497 := (.reject ⟨845, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked73 : Certificate.checkMask projection candidates clauses 355713312341045948256166521629921171516486318862591407804727595738130255519416321 35218731827200 cert73 = true := by
  decide +kernel
/-- The coverage subtree at node 75; `checked75` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert75 : Certificate 276 598 1497 := (.reject ⟨174, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked75 : Certificate.checkMask projection candidates clauses 355713312341045948256166521629921171516486318862591407804727595738165439891505153 200867255532373784442745261542645325315275374222883464151040 cert75 = true := by
  decide +kernel
/-- The coverage subtree at node 77; `checked77` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert77 : Certificate 276 598 1497 := (.reject ⟨184, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked77 : Certificate.checkMask projection candidates clauses 355713312341045948256367388885453545300929064124134053130042871112388288995917825 100433627766186892221372630771322662657637687111458911944704 cert77 = true := by
  decide +kernel
/-- The coverage subtree at node 79; `checked79` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert79 : Certificate 276 598 1497 := (.reject ⟨187, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked79 : Certificate.checkMask projection candidates clauses 355713312341045948256467822513219732193150436754905375792700508799499713548124161 28948022309329048855892746252171976963317496166410141009864396002012642148352 cert79 = true := by
  decide +kernel
/-- The coverage subtree at node 81; `checked81` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert81 : Certificate 276 598 1497 := (.reject ⟨299, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked81 : Certificate.checkMask projection candidates clauses 355742260363355277305323715259471904170113754251071785933710373195501691830534145 34361835520 cert81 = true := by
  decide +kernel
/-- The coverage subtree at node 83; `checked83` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert83 : Certificate 276 598 1497 := (.reject ⟨846, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked83 : Certificate.checkMask projection candidates clauses 355742260363355277305323715259471904170113754251071785933710373195501691832631297 18889465931512940593152 cert83 = true := by
  decide +kernel
/-- The coverage subtree at node 85; `checked85` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert85 : Certificate 276 598 1497 := (.reject ⟨857, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked85 : Certificate.checkMask projection candidates clauses 355742260363355277305323715259471904170113754251071785933729262661433170413486081 3138550867693340381917894711603833208051177722266376994816 cert85 = true := by
  decide +kernel
/-- The coverage subtree at node 87; `checked87` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert87 : Certificate 276 598 1497 := (.reject ⟨858, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked87 : Certificate.checkMask projection candidates clauses 355742260363355277305326853810339597510495672145783389766937313839155402430742529 6277101735386680763835789423207666416102355444498394251264 cert87 = true := by
  decide +kernel
/-- The coverage subtree at node 89; `checked89` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert89 : Certificate 276 598 1497 := (.reject ⟨859, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked89 : Certificate.checkMask projection candidates clauses 355742260363355277305333130912074984191259507935206597433353416194599866465255425 205688069665150755269371147819668813122841983204197517278314496 cert89 = true := by
  decide +kernel
/-- The coverage subtree at node 91; `checked91` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert91 : Certificate 276 598 1497 := (.reject ⟨872, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked91 : Certificate.checkMask projection candidates clauses 355742260363355277511021200577225739460630655754875410556195399398797349383831553 1393796574908163946345982392040556953862144 cert91 = true := by
  decide +kernel
/-- The coverage subtree at node 93; `checked93` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert93 : Certificate 276 598 1497 := (.reject ⟨647, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked93 : Certificate.checkMask projection candidates clauses 355742260363355277511021200577225739462024452329783574502541381790837871977955329 1125934266580992 cert93 = true := by
  decide +kernel
/-- The coverage subtree at node 95; `checked95` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert95 : Certificate 276 598 1497 := (.reject ⟨1076, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked95 : Certificate.checkMask projection candidates clauses 355742260363355277511021200577225739462024452329783574502541381791963771884797953 103079215104 cert95 = true := by
  decide +kernel
/-- The coverage subtree at node 97; `checked97` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert97 : Certificate 276 598 1497 := (.reject ⟨102, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked97 : Certificate.checkMask projection candidates clauses 355742260363355277511021200577225739462024452329783574502541381791963840604274689 7067388259113537318333190002971674063309935587502475832486424839530217472 cert97 = true := by
  decide +kernel
/-- The coverage subtree at node 99; `checked99` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert99 : Certificate 276 598 1497 := (.reject ⟨491, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked99 : Certificate.checkMask projection candidates clauses 355742267430743536624558518910415742433698515639719162005017214278388645774753793 633825300114114700782711341056 cert99 = true := by
  decide +kernel
/-- The coverage subtree at node 101; `checked101` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert101 : Certificate 276 598 1497 := (.reject ⟨1066, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked101 : Certificate.checkMask projection candidates clauses 355742267430743536624558518910415742433698515639719795830317328393089394126356481 4722366482904004952064 cert101 = true := by
  decide +kernel
/-- The coverage subtree at node 103; `checked103` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert103 : Certificate 276 598 1497 := (.reject ⟨343, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked103 : Certificate.checkMask projection candidates clauses 355742267430743536624558518910415742433698515639719795830322050759572263771570177 3533694129556768659166595001485837031654967793751237916243212436944977920 cert103 = true := by
  decide +kernel
/-- The coverage subtree at node 105; `checked105` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert105 : Certificate 276 598 1497 := (.reject ⟨177, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked105 : Certificate.checkMask projection candidates clauses 355742270964437666181327178077010743919535547294687589581559967002784666356809729 2535301200456458803027766149120 cert105 = true := by
  decide +kernel
/-- The coverage subtree at node 107; `checked107` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert107 : Certificate 276 598 1497 := (.reject ⟨492, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked107 : Certificate.checkMask projection candidates clauses 355742270964437666181327178077010743919535547294690124882760423461587659763220481 7410693711188236507108543040556026102609279018600996098525285376506474656694272 cert107 = true := by
  decide +kernel
/-- The coverage subtree at node 109; `checked109` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert109 : Certificate 276 598 1497 := (.reject ⟨1068, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked109 : Certificate.checkMask projection candidates clauses 363152964675625902688435721117566770022144826313291120981285708838094100060176385 1766847064778384329583297500742918515827483896875618958121606235652358144 cert109 = true := by
  decide +kernel
/-- The coverage subtree at node 111; `checked111` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert111 : Certificate 276 598 1497 := (.reject ⟨1077, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked111 : Certificate.checkMask projection candidates clauses 363152966442472967466820050700864270765063342140775017856904666959700301352796161 340282366920938463463374607466127949824 cert111 = true := by
  decide +kernel
/-- The coverage subtree at node 113; `checked113` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert113 : Certificate 276 598 1497 := (.reject ⟨593, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked113 : Certificate.checkMask projection candidates clauses 363152966442472967466820050700864270765063682423141938795368130334307733121007617 85070591730234615865843651892301791232 cert113 = true := by
  decide +kernel
/-- The coverage subtree at node 115; `checked115` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert115 : Certificate 276 598 1497 := (.reject ⟨597, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked115 : Certificate.checkMask projection candidates clauses 363152966442472967466820050700864270765063767493733669029983996177959591063060481 5444517870735015415413993718942651121664 cert115 = true := by
  decide +kernel
/-- The coverage subtree at node 117; `checked117` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert117 : Certificate 276 598 1497 := (.reject ⟨599, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked117 : Certificate.checkMask projection candidates clauses 363152966442472967466820050700864270765069212011604404045399410171678499354443777 1361129467683753853853498429761432584192 cert117 = true := by
  decide +kernel
/-- The coverage subtree at node 119; `checked119` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert119 : Certificate 276 598 1497 := (.reject ⟨600, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked119 : Certificate.checkMask projection candidates clauses 363152966442472967466820050700864270765070573141072087799253263670108226427289601 10889035741470030830827987437850942504960 cert119 = true := by
  decide +kernel
/-- The coverage subtree at node 121; `checked121` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert121 : Certificate 276 598 1497 := (.reject ⟨605, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked121 : Certificate.checkMask projection candidates clauses 363152966442472967466820050700864270765081462176813557830084091657546043010056193 1852673427797059126777135760139006525652319754650249024631321344126644433977344 cert121 = true := by
  decide +kernel
/-- The coverage subtree at node 123; `checked123` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert123 : Certificate 276 598 1497 := (.reject ⟨608, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked123 : Certificate.checkMask projection candidates clauses 365005639870270026593597186461003277290733781931463806854715413001672653084295169 2722258935367507707706996859488505430016 cert123 = true := by
  decide +kernel
/-- The coverage subtree at node 125; `checked125` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert125 : Certificate 276 598 1497 := (.reject ⟨610, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked125 : Certificate.checkMask projection candidates clauses 365005639870270026593597186461003277290736504190399174362423119998532107229986817 171798691840 cert125 = true := by
  decide +kernel
/-- The coverage subtree at node 127; `checked127` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert127 : Certificate 276 598 1497 := (.reject ⟨612, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked127 : Certificate.checkMask projection candidates clauses 365005639870270026593597186461003277290736504190399174362423119998532244668940289 3794275180128377091639574036764685364535950857523710002444946112771297466401161216 cert127 = true := by
  decide +kernel
/-- The coverage subtree at node 129; `checked129` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert129 : Certificate 276 598 1497 := (.reject ⟨614, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked129 : Certificate.checkMask projection candidates clauses 4159280819998647118233171223225688641826687361714109176807369232769829676710363137 14821387422376473014217086081112052205218558037201992197050570753012914953650176 cert129 = true := by
  decide +kernel
/-- The coverage subtree at node 131; `checked131` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert131 : Certificate 276 598 1497 := (.reject ⟨607, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked131 : Certificate.checkMask projection candidates clauses 4174102207421023591247388309306800694031905919751311169004419803522842557304274945 51539607552 cert131 = true := by
  decide +kernel
/-- The coverage subtree at node 133; `checked133` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert133 : Certificate 276 598 1497 := (.reject ⟨1079, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked133 : Certificate.checkMask projection candidates clauses 4174102207421023591247388309306800694031905919751311169004419803522842574484144129 713623846352979940529142984724747602551111680 cert133 = true := by
  decide +kernel
/-- The coverage subtree at node 135; `checked135` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert135 : Certificate 276 598 1497 := (.reject ⟨676, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked135 : Certificate.checkMask projection candidates clauses 4174102207421023591247388309306800694745529766104291109533562788247590142675517441 1569275433846670190958947355801916604025588861150368366592 cert135 = true := by
  decide +kernel
/-- The coverage subtree at node 137; `checked137` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert137 : Certificate 276 598 1497 := (.reject ⟨836, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked137 : Certificate.checkMask projection candidates clauses 4174102207421023591247389878582234541415720725051646911450166813836451258684145665 6739986666787659948666753771754907668409286105635143120310262300672 cert137 = true := by
  decide +kernel
/-- The coverage subtree at node 139; `checked139` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert139 : Certificate 276 598 1497 := (.reject ⟨1151, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked139 : Certificate.checkMask projection candidates clauses 4174102207421030331234056666242183208169492479959315320736272448979571534586707969 42949672960 cert139 = true := by
  decide +kernel
/-- The coverage subtree at node 152; `checked152` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert152 : Certificate 276 598 1497 := (.reject ⟨587, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked152 : Certificate.checkMask projection candidates clauses 4174102207421030331234056666242183208169492479959315320736272448979571543176642561 8019583649928452143947618266353320064 cert152 = true := by
  decide +kernel
/-- The coverage subtree at node 154; `checked154` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert154 : Certificate 276 598 1497 := (.reject ⟨54, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked154 : Certificate.checkMask projection candidates clauses 4174102207421030331234056666242183208169492479959315320736272448979571543176904705 8019583649928452143947618266353582208 cert154 = true := by
  decide +kernel
/-- The coverage subtree at node 157; `checked157` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert157 : Certificate 276 598 1497 := (.reject ⟨62, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked157 : Certificate.checkMask projection candidates clauses 4174102207421030331234056666242183208169492479959315320736272448979571543177428993 441711766201023834572860336287897485345819274557445695453150988017418368 cert157 = true := by
  decide +kernel
/-- The coverage subtree at node 173; `checked173` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert173 : Certificate 276 598 1497 := (.reject ⟨1428, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked173 : Certificate.checkMask projection candidates clauses 4174102207421030331240484418419219169271660328328679971146361260954702714518634497 30354259337515072593998811685940785538791232537232557574931909872527175626316136576 cert173 = true := by
  decide +kernel
/-- The coverage subtree at node 175; `checked175` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert175 : Certificate 276 598 1497 := (.reject ⟨131, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked175 : Certificate.checkMask projection candidates clauses 34528303648448047064357076712536702085559267188518359990705930163125082170850017281 57896488055860882219391823302622503625677042918120191548273697644064487325824 cert175 = true := by
  decide +kernel
/-- The coverage subtree at node 177; `checked177` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert177 : Certificate 276 598 1497 := (.reject ⟨1476, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked177 : Certificate.checkMask projection candidates clauses 34528303648448047064357076712536702085559267188518400555525137466465930065352589313 60708460778542089327115403980058268455078839397422237594491478774697555082647519360 cert177 = true := by
  decide +kernel
/-- The coverage subtree at node 252; `checked252` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert252 : Certificate 276 598 1497 := (.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨209, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨764, of_decide_eq_true rfl⟩)
(.split ⟨138, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨210, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨761, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨33, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨32, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨34, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨35, of_decide_eq_true rfl⟩)
(.split ⟨212, of_decide_eq_true rfl⟩
(.reject ⟨762, of_decide_eq_true rfl⟩)
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨193, of_decide_eq_true rfl⟩
(.split ⟨251, of_decide_eq_true rfl⟩
(.reject ⟨941, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1100, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1101, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨1102, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.reject ⟨438, of_decide_eq_true rfl⟩)
(.split ⟨205, of_decide_eq_true rfl⟩
(.reject ⟨1103, of_decide_eq_true rfl⟩)
(.split ⟨247, of_decide_eq_true rfl⟩
(.reject ⟨1105, of_decide_eq_true rfl⟩)
(.split ⟨248, of_decide_eq_true rfl⟩
(.reject ⟨1106, of_decide_eq_true rfl⟩)
(.split ⟨253, of_decide_eq_true rfl⟩
(.reject ⟨1107, of_decide_eq_true rfl⟩)
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨134, of_decide_eq_true rfl⟩
(.split ⟨139, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨158, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨273, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨270, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.accept ⟨0, of_decide_eq_true rfl⟩)
(.accept ⟨6, of_decide_eq_true rfl⟩))
(.split ⟨47, of_decide_eq_true rfl⟩
(.accept ⟨42, of_decide_eq_true rfl⟩)
(.reject ⟨219, of_decide_eq_true rfl⟩)))
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨1157, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.accept ⟨108, of_decide_eq_true rfl⟩)
(.accept ⟨114, of_decide_eq_true rfl⟩))
(.split ⟨47, of_decide_eq_true rfl⟩
(.accept ⟨145, of_decide_eq_true rfl⟩)
(.reject ⟨219, of_decide_eq_true rfl⟩)))))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨270, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨3, of_decide_eq_true rfl⟩)
(.accept ⟨45, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨1157, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨111, of_decide_eq_true rfl⟩)
(.accept ⟨148, of_decide_eq_true rfl⟩))))
(.reject ⟨218, of_decide_eq_true rfl⟩))))
(.reject ⟨64, of_decide_eq_true rfl⟩))
(.reject ⟨1171, of_decide_eq_true rfl⟩))
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨433, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨273, of_decide_eq_true rfl⟩
(.reject ⟨747, of_decide_eq_true rfl⟩)
(.split ⟨270, of_decide_eq_true rfl⟩
(.accept ⟨8, of_decide_eq_true rfl⟩)
(.accept ⟨116, of_decide_eq_true rfl⟩)))
(.reject ⟨219, of_decide_eq_true rfl⟩))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.reject ⟨218, of_decide_eq_true rfl⟩))))
(.reject ⟨662, of_decide_eq_true rfl⟩))
(.reject ⟨693, of_decide_eq_true rfl⟩))
(.reject ⟨668, of_decide_eq_true rfl⟩))
(.reject ⟨643, of_decide_eq_true rfl⟩))
(.reject ⟨619, of_decide_eq_true rfl⟩))
(.reject ⟨1108, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨1099, of_decide_eq_true rfl⟩))
(.reject ⟨742, of_decide_eq_true rfl⟩)))
(.reject ⟨840, of_decide_eq_true rfl⟩))
(.reject ⟨938, of_decide_eq_true rfl⟩))))))))
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨273, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨193, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨270, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨13, of_decide_eq_true rfl⟩)
(.accept ⟨22, of_decide_eq_true rfl⟩))
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨48, of_decide_eq_true rfl⟩)
(.accept ⟨54, of_decide_eq_true rfl⟩)))
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨1157, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨121, of_decide_eq_true rfl⟩)
(.accept ⟨130, of_decide_eq_true rfl⟩))
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨151, of_decide_eq_true rfl⟩)
(.accept ⟨157, of_decide_eq_true rfl⟩)))))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨270, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨16, of_decide_eq_true rfl⟩)
(.accept ⟨26, of_decide_eq_true rfl⟩))
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨51, of_decide_eq_true rfl⟩)
(.accept ⟨58, of_decide_eq_true rfl⟩)))
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨1157, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨124, of_decide_eq_true rfl⟩)
(.accept ⟨133, of_decide_eq_true rfl⟩))
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨154, of_decide_eq_true rfl⟩)
(.accept ⟨160, of_decide_eq_true rfl⟩)))))))
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨840, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨270, of_decide_eq_true rfl⟩
(.accept ⟨30, of_decide_eq_true rfl⟩)
(.accept ⟨136, of_decide_eq_true rfl⟩))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨270, of_decide_eq_true rfl⟩
(.accept ⟨34, of_decide_eq_true rfl⟩)
(.accept ⟨139, of_decide_eq_true rfl⟩))))
(.reject ⟨841, of_decide_eq_true rfl⟩))))
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨193, of_decide_eq_true rfl⟩
(.split ⟨270, of_decide_eq_true rfl⟩
(.accept ⟨19, of_decide_eq_true rfl⟩)
(.accept ⟨127, of_decide_eq_true rfl⟩))
(.reject ⟨840, of_decide_eq_true rfl⟩))
(.reject ⟨220, of_decide_eq_true rfl⟩))
(.reject ⟨219, of_decide_eq_true rfl⟩))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.reject ⟨218, of_decide_eq_true rfl⟩)))
(.reject ⟨64, of_decide_eq_true rfl⟩))
(.reject ⟨1171, of_decide_eq_true rfl⟩))
(.reject ⟨940, of_decide_eq_true rfl⟩))
(.reject ⟨434, of_decide_eq_true rfl⟩)))
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨932, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨933, of_decide_eq_true rfl⟩)
(.split ⟨193, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨762, of_decide_eq_true rfl⟩)
(.split ⟨270, of_decide_eq_true rfl⟩
(.accept ⟨62, of_decide_eq_true rfl⟩)
(.reject ⟨1084, of_decide_eq_true rfl⟩)))
(.reject ⟨935, of_decide_eq_true rfl⟩))
(.reject ⟨841, of_decide_eq_true rfl⟩)))
(.reject ⟨433, of_decide_eq_true rfl⟩))
(.reject ⟨220, of_decide_eq_true rfl⟩)))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.reject ⟨135, of_decide_eq_true rfl⟩)))
(.reject ⟨404, of_decide_eq_true rfl⟩))
(.reject ⟨233, of_decide_eq_true rfl⟩))
(.reject ⟨139, of_decide_eq_true rfl⟩))
(.split ⟨193, of_decide_eq_true rfl⟩
(.reject ⟨485, of_decide_eq_true rfl⟩)
(.split ⟨210, of_decide_eq_true rfl⟩
(.reject ⟨486, of_decide_eq_true rfl⟩)
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨840, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨933, of_decide_eq_true rfl⟩)
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨762, of_decide_eq_true rfl⟩)
(.split ⟨270, of_decide_eq_true rfl⟩
(.split ⟨273, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨66, of_decide_eq_true rfl⟩)
(.accept ⟨68, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.accept ⟨70, of_decide_eq_true rfl⟩)))
(.reject ⟨534, of_decide_eq_true rfl⟩))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨77, of_decide_eq_true rfl⟩)
(.accept ⟨79, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨88, of_decide_eq_true rfl⟩)
(.accept ⟨90, of_decide_eq_true rfl⟩)))
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.accept ⟨81, of_decide_eq_true rfl⟩)
(.accept ⟨92, of_decide_eq_true rfl⟩))))))
(.reject ⟨64, of_decide_eq_true rfl⟩))
(.reject ⟨1171, of_decide_eq_true rfl⟩))
(.reject ⟨1084, of_decide_eq_true rfl⟩)))
(.reject ⟨935, of_decide_eq_true rfl⟩)))
(.reject ⟨433, of_decide_eq_true rfl⟩))
(.reject ⟨220, of_decide_eq_true rfl⟩))))))
(.reject ⟨91, of_decide_eq_true rfl⟩))
(.reject ⟨86, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨56, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨88, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨89, of_decide_eq_true rfl⟩)
(.split ⟨270, of_decide_eq_true rfl⟩
(.reject ⟨133, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨273, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨210, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨761, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨33, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨32, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨34, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨35, of_decide_eq_true rfl⟩)
(.split ⟨212, of_decide_eq_true rfl⟩
(.reject ⟨762, of_decide_eq_true rfl⟩)
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨193, of_decide_eq_true rfl⟩
(.split ⟨251, of_decide_eq_true rfl⟩
(.reject ⟨941, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1100, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1101, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨1102, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.reject ⟨438, of_decide_eq_true rfl⟩)
(.split ⟨205, of_decide_eq_true rfl⟩
(.reject ⟨1103, of_decide_eq_true rfl⟩)
(.split ⟨247, of_decide_eq_true rfl⟩
(.reject ⟨1105, of_decide_eq_true rfl⟩)
(.split ⟨248, of_decide_eq_true rfl⟩
(.reject ⟨1106, of_decide_eq_true rfl⟩)
(.split ⟨253, of_decide_eq_true rfl⟩
(.reject ⟨1107, of_decide_eq_true rfl⟩)
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨134, of_decide_eq_true rfl⟩
(.split ⟨139, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨158, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨276, of_decide_eq_true rfl⟩)
(.accept ⟨308, of_decide_eq_true rfl⟩))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨279, of_decide_eq_true rfl⟩)
(.accept ⟨311, of_decide_eq_true rfl⟩))))
(.reject ⟨662, of_decide_eq_true rfl⟩))
(.reject ⟨693, of_decide_eq_true rfl⟩))
(.reject ⟨668, of_decide_eq_true rfl⟩))
(.reject ⟨643, of_decide_eq_true rfl⟩))
(.reject ⟨619, of_decide_eq_true rfl⟩))
(.reject ⟨1108, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨1099, of_decide_eq_true rfl⟩))
(.reject ⟨742, of_decide_eq_true rfl⟩)))
(.reject ⟨840, of_decide_eq_true rfl⟩))
(.reject ⟨938, of_decide_eq_true rfl⟩))))))))
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨193, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨282, of_decide_eq_true rfl⟩)
(.accept ⟨288, of_decide_eq_true rfl⟩))
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨314, of_decide_eq_true rfl⟩)
(.accept ⟨320, of_decide_eq_true rfl⟩)))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨285, of_decide_eq_true rfl⟩)
(.accept ⟨292, of_decide_eq_true rfl⟩))
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨317, of_decide_eq_true rfl⟩)
(.accept ⟨324, of_decide_eq_true rfl⟩)))))
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨840, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.accept ⟨296, of_decide_eq_true rfl⟩)
(.accept ⟨300, of_decide_eq_true rfl⟩))
(.reject ⟨841, of_decide_eq_true rfl⟩))))
(.reject ⟨940, of_decide_eq_true rfl⟩)))
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨932, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨933, of_decide_eq_true rfl⟩)
(.split ⟨193, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨762, of_decide_eq_true rfl⟩)
(.accept ⟨328, of_decide_eq_true rfl⟩))
(.reject ⟨935, of_decide_eq_true rfl⟩))
(.reject ⟨841, of_decide_eq_true rfl⟩))))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.reject ⟨135, of_decide_eq_true rfl⟩)))
(.reject ⟨404, of_decide_eq_true rfl⟩))
(.reject ⟨233, of_decide_eq_true rfl⟩))
(.reject ⟨139, of_decide_eq_true rfl⟩))
(.split ⟨193, of_decide_eq_true rfl⟩
(.reject ⟨485, of_decide_eq_true rfl⟩)
(.split ⟨210, of_decide_eq_true rfl⟩
(.reject ⟨486, of_decide_eq_true rfl⟩)
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨840, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨933, of_decide_eq_true rfl⟩)
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨762, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨332, of_decide_eq_true rfl⟩)
(.accept ⟨334, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.accept ⟨336, of_decide_eq_true rfl⟩)))
(.reject ⟨534, of_decide_eq_true rfl⟩))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨343, of_decide_eq_true rfl⟩)
(.accept ⟨345, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨354, of_decide_eq_true rfl⟩)
(.accept ⟨356, of_decide_eq_true rfl⟩)))
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.accept ⟨347, of_decide_eq_true rfl⟩)
(.accept ⟨358, of_decide_eq_true rfl⟩)))))))
(.reject ⟨935, of_decide_eq_true rfl⟩)))))))
(.reject ⟨64, of_decide_eq_true rfl⟩))
(.reject ⟨1171, of_decide_eq_true rfl⟩))
(.reject ⟨433, of_decide_eq_true rfl⟩))
(.reject ⟨217, of_decide_eq_true rfl⟩)))))))
(.reject ⟨160, of_decide_eq_true rfl⟩))
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨122, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨159, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨636, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨637, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨154, of_decide_eq_true rfl⟩
(.reject ⟨638, of_decide_eq_true rfl⟩)
(.split ⟨193, of_decide_eq_true rfl⟩
(.reject ⟨639, of_decide_eq_true rfl⟩)
(.split ⟨210, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨938, of_decide_eq_true rfl⟩)
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨273, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨270, of_decide_eq_true rfl⟩
(.accept ⟨36, of_decide_eq_true rfl⟩)
(.accept ⟨141, of_decide_eq_true rfl⟩))
(.reject ⟨91, of_decide_eq_true rfl⟩))
(.reject ⟨86, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨56, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨88, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨89, of_decide_eq_true rfl⟩)
(.split ⟨270, of_decide_eq_true rfl⟩
(.reject ⟨133, of_decide_eq_true rfl⟩)
(.accept ⟨302, of_decide_eq_true rfl⟩))))))
(.reject ⟨64, of_decide_eq_true rfl⟩))
(.reject ⟨1171, of_decide_eq_true rfl⟩))
(.reject ⟨940, of_decide_eq_true rfl⟩)))
(.reject ⟨486, of_decide_eq_true rfl⟩))
(.reject ⟨933, of_decide_eq_true rfl⟩))))))
(.reject ⟨433, of_decide_eq_true rfl⟩))
(.reject ⟨220, of_decide_eq_true rfl⟩)))
(.reject ⟨635, of_decide_eq_true rfl⟩))
(.reject ⟨404, of_decide_eq_true rfl⟩))
(.reject ⟨235, of_decide_eq_true rfl⟩))))
(.reject ⟨121, of_decide_eq_true rfl⟩))))
(.reject ⟨925, of_decide_eq_true rfl⟩))
(.reject ⟨535, of_decide_eq_true rfl⟩))
(.reject ⟨395, of_decide_eq_true rfl⟩))
(.reject ⟨282, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked252 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 7593596447786589293108707982841085976612955184349642606857527095245816186562265576 cert252 = true := by
  decide +kernel
/-- The coverage subtree at node 253; `checked253` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert253 : Certificate 276 598 1497 := (.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨172, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨138, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨273, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨193, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨270, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨134, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨209, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨764, of_decide_eq_true rfl⟩)
(.split ⟨210, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.accept ⟨98, of_decide_eq_true rfl⟩)
(.reject ⟨398, of_decide_eq_true rfl⟩))
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.accept ⟨102, of_decide_eq_true rfl⟩)
(.accept ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨940, of_decide_eq_true rfl⟩)))
(.reject ⟨932, of_decide_eq_true rfl⟩)))
(.reject ⟨929, of_decide_eq_true rfl⟩))
(.reject ⟨536, of_decide_eq_true rfl⟩))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.reject ⟨218, of_decide_eq_true rfl⟩))
(.reject ⟨151, of_decide_eq_true rfl⟩))
(.reject ⟨137, of_decide_eq_true rfl⟩)))
(.split ⟨210, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨1157, of_decide_eq_true rfl⟩)
(.split ⟨209, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨764, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨761, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨33, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨32, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨34, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨35, of_decide_eq_true rfl⟩)
(.split ⟨212, of_decide_eq_true rfl⟩
(.reject ⟨762, of_decide_eq_true rfl⟩)
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨251, of_decide_eq_true rfl⟩
(.reject ⟨941, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1100, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1101, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨1102, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.reject ⟨438, of_decide_eq_true rfl⟩)
(.split ⟨205, of_decide_eq_true rfl⟩
(.reject ⟨1103, of_decide_eq_true rfl⟩)
(.split ⟨247, of_decide_eq_true rfl⟩
(.reject ⟨1105, of_decide_eq_true rfl⟩)
(.split ⟨248, of_decide_eq_true rfl⟩
(.reject ⟨1106, of_decide_eq_true rfl⟩)
(.split ⟨253, of_decide_eq_true rfl⟩
(.reject ⟨1107, of_decide_eq_true rfl⟩)
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨134, of_decide_eq_true rfl⟩
(.split ⟨139, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨158, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.accept ⟨163, of_decide_eq_true rfl⟩)
(.accept ⟨169, of_decide_eq_true rfl⟩))
(.split ⟨47, of_decide_eq_true rfl⟩
(.accept ⟨188, of_decide_eq_true rfl⟩)
(.reject ⟨219, of_decide_eq_true rfl⟩)))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨166, of_decide_eq_true rfl⟩)
(.accept ⟨191, of_decide_eq_true rfl⟩))
(.reject ⟨218, of_decide_eq_true rfl⟩))))
(.reject ⟨662, of_decide_eq_true rfl⟩))
(.reject ⟨693, of_decide_eq_true rfl⟩))
(.reject ⟨668, of_decide_eq_true rfl⟩))
(.reject ⟨643, of_decide_eq_true rfl⟩))
(.reject ⟨619, of_decide_eq_true rfl⟩))
(.reject ⟨1108, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨1099, of_decide_eq_true rfl⟩))
(.reject ⟨742, of_decide_eq_true rfl⟩)))
(.reject ⟨938, of_decide_eq_true rfl⟩))))))))
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨173, of_decide_eq_true rfl⟩)
(.accept ⟨182, of_decide_eq_true rfl⟩))
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨194, of_decide_eq_true rfl⟩)
(.accept ⟨200, of_decide_eq_true rfl⟩)))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨176, of_decide_eq_true rfl⟩)
(.accept ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨197, of_decide_eq_true rfl⟩)
(.accept ⟨203, of_decide_eq_true rfl⟩)))))
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨179, of_decide_eq_true rfl⟩)
(.reject ⟨220, of_decide_eq_true rfl⟩))
(.reject ⟨219, of_decide_eq_true rfl⟩))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.reject ⟨218, of_decide_eq_true rfl⟩)))
(.reject ⟨940, of_decide_eq_true rfl⟩))))
(.reject ⟨537, of_decide_eq_true rfl⟩))
(.reject ⟨402, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨761, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨33, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨32, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨34, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨35, of_decide_eq_true rfl⟩)
(.split ⟨212, of_decide_eq_true rfl⟩
(.reject ⟨762, of_decide_eq_true rfl⟩)
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨251, of_decide_eq_true rfl⟩
(.reject ⟨941, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1100, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1101, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨1102, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.reject ⟨438, of_decide_eq_true rfl⟩)
(.split ⟨205, of_decide_eq_true rfl⟩
(.reject ⟨1103, of_decide_eq_true rfl⟩)
(.split ⟨247, of_decide_eq_true rfl⟩
(.reject ⟨1105, of_decide_eq_true rfl⟩)
(.split ⟨248, of_decide_eq_true rfl⟩
(.reject ⟨1106, of_decide_eq_true rfl⟩)
(.split ⟨253, of_decide_eq_true rfl⟩
(.reject ⟨1107, of_decide_eq_true rfl⟩)
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨134, of_decide_eq_true rfl⟩
(.split ⟨139, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨158, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.accept ⟨206, of_decide_eq_true rfl⟩)
(.accept ⟨212, of_decide_eq_true rfl⟩))
(.reject ⟨536, of_decide_eq_true rfl⟩))
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.accept ⟨240, of_decide_eq_true rfl⟩)
(.accept ⟨243, of_decide_eq_true rfl⟩))
(.reject ⟨219, of_decide_eq_true rfl⟩)))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨209, of_decide_eq_true rfl⟩)
(.accept ⟨246, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨535, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨536, of_decide_eq_true rfl⟩)
(.accept ⟨249, of_decide_eq_true rfl⟩))))
(.reject ⟨218, of_decide_eq_true rfl⟩))))
(.reject ⟨662, of_decide_eq_true rfl⟩))
(.reject ⟨693, of_decide_eq_true rfl⟩))
(.reject ⟨668, of_decide_eq_true rfl⟩))
(.reject ⟨643, of_decide_eq_true rfl⟩))
(.reject ⟨619, of_decide_eq_true rfl⟩))
(.reject ⟨1108, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨1099, of_decide_eq_true rfl⟩))
(.reject ⟨742, of_decide_eq_true rfl⟩)))
(.reject ⟨938, of_decide_eq_true rfl⟩))))))))
(.reject ⟨398, of_decide_eq_true rfl⟩))
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.accept ⟨216, of_decide_eq_true rfl⟩)
(.accept ⟨218, of_decide_eq_true rfl⟩))
(.split ⟨78, of_decide_eq_true rfl⟩
(.accept ⟨225, of_decide_eq_true rfl⟩)
(.accept ⟨227, of_decide_eq_true rfl⟩)))
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.accept ⟨231, of_decide_eq_true rfl⟩)
(.accept ⟨233, of_decide_eq_true rfl⟩))
(.reject ⟨220, of_decide_eq_true rfl⟩)))
(.reject ⟨536, of_decide_eq_true rfl⟩))
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨252, of_decide_eq_true rfl⟩)
(.accept ⟨264, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨535, of_decide_eq_true rfl⟩)
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨255, of_decide_eq_true rfl⟩)
(.accept ⟨267, of_decide_eq_true rfl⟩))))
(.reject ⟨393, of_decide_eq_true rfl⟩))
(.reject ⟨219, of_decide_eq_true rfl⟩)))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨222, of_decide_eq_true rfl⟩)
(.accept ⟨237, of_decide_eq_true rfl⟩))
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨258, of_decide_eq_true rfl⟩)
(.accept ⟨270, of_decide_eq_true rfl⟩)))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨535, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨536, of_decide_eq_true rfl⟩)
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨261, of_decide_eq_true rfl⟩)
(.accept ⟨273, of_decide_eq_true rfl⟩)))))
(.reject ⟨392, of_decide_eq_true rfl⟩))
(.reject ⟨218, of_decide_eq_true rfl⟩))))
(.reject ⟨940, of_decide_eq_true rfl⟩)))))
(.reject ⟨1084, of_decide_eq_true rfl⟩)))
(.reject ⟨233, of_decide_eq_true rfl⟩))
(.reject ⟨148, of_decide_eq_true rfl⟩))
(.reject ⟨138, of_decide_eq_true rfl⟩))
(.reject ⟨91, of_decide_eq_true rfl⟩))
(.reject ⟨86, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨56, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨88, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨89, of_decide_eq_true rfl⟩)
(.split ⟨270, of_decide_eq_true rfl⟩
(.reject ⟨133, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨209, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨764, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨210, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨761, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨33, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨32, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨34, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨35, of_decide_eq_true rfl⟩)
(.split ⟨212, of_decide_eq_true rfl⟩
(.reject ⟨762, of_decide_eq_true rfl⟩)
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨193, of_decide_eq_true rfl⟩
(.split ⟨251, of_decide_eq_true rfl⟩
(.reject ⟨941, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1100, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1101, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨1102, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.reject ⟨438, of_decide_eq_true rfl⟩)
(.split ⟨205, of_decide_eq_true rfl⟩
(.reject ⟨1103, of_decide_eq_true rfl⟩)
(.split ⟨247, of_decide_eq_true rfl⟩
(.reject ⟨1105, of_decide_eq_true rfl⟩)
(.split ⟨248, of_decide_eq_true rfl⟩
(.reject ⟨1106, of_decide_eq_true rfl⟩)
(.split ⟨253, of_decide_eq_true rfl⟩
(.reject ⟨1107, of_decide_eq_true rfl⟩)
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨134, of_decide_eq_true rfl⟩
(.split ⟨139, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨158, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨394, of_decide_eq_true rfl⟩)
(.accept ⟨418, of_decide_eq_true rfl⟩))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨397, of_decide_eq_true rfl⟩)
(.accept ⟨421, of_decide_eq_true rfl⟩))))
(.reject ⟨662, of_decide_eq_true rfl⟩))
(.reject ⟨693, of_decide_eq_true rfl⟩))
(.reject ⟨668, of_decide_eq_true rfl⟩))
(.reject ⟨643, of_decide_eq_true rfl⟩))
(.reject ⟨619, of_decide_eq_true rfl⟩))
(.reject ⟨1108, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨1099, of_decide_eq_true rfl⟩))
(.reject ⟨742, of_decide_eq_true rfl⟩)))
(.reject ⟨840, of_decide_eq_true rfl⟩))
(.reject ⟨938, of_decide_eq_true rfl⟩))))))))
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨193, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨400, of_decide_eq_true rfl⟩)
(.accept ⟨406, of_decide_eq_true rfl⟩))
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨424, of_decide_eq_true rfl⟩)
(.accept ⟨430, of_decide_eq_true rfl⟩)))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨403, of_decide_eq_true rfl⟩)
(.accept ⟨409, of_decide_eq_true rfl⟩))
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨427, of_decide_eq_true rfl⟩)
(.accept ⟨433, of_decide_eq_true rfl⟩)))))
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨840, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.accept ⟨412, of_decide_eq_true rfl⟩)
(.accept ⟨415, of_decide_eq_true rfl⟩))
(.reject ⟨841, of_decide_eq_true rfl⟩))))
(.reject ⟨940, of_decide_eq_true rfl⟩)))
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨932, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨933, of_decide_eq_true rfl⟩)
(.split ⟨193, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨762, of_decide_eq_true rfl⟩)
(.accept ⟨436, of_decide_eq_true rfl⟩))
(.reject ⟨935, of_decide_eq_true rfl⟩))
(.reject ⟨841, of_decide_eq_true rfl⟩))))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.reject ⟨135, of_decide_eq_true rfl⟩)))
(.reject ⟨233, of_decide_eq_true rfl⟩))
(.split ⟨193, of_decide_eq_true rfl⟩
(.reject ⟨485, of_decide_eq_true rfl⟩)
(.split ⟨210, of_decide_eq_true rfl⟩
(.reject ⟨486, of_decide_eq_true rfl⟩)
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨840, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨933, of_decide_eq_true rfl⟩)
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨762, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨439, of_decide_eq_true rfl⟩)
(.accept ⟨441, of_decide_eq_true rfl⟩))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨445, of_decide_eq_true rfl⟩)
(.accept ⟨447, of_decide_eq_true rfl⟩)))))
(.reject ⟨935, of_decide_eq_true rfl⟩))))))))
(.reject ⟨537, of_decide_eq_true rfl⟩))
(.reject ⟨402, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨761, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨33, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨32, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨34, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨35, of_decide_eq_true rfl⟩)
(.split ⟨212, of_decide_eq_true rfl⟩
(.reject ⟨762, of_decide_eq_true rfl⟩)
(.split ⟨210, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨193, of_decide_eq_true rfl⟩
(.split ⟨251, of_decide_eq_true rfl⟩
(.reject ⟨941, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1100, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1101, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨1102, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.reject ⟨438, of_decide_eq_true rfl⟩)
(.split ⟨205, of_decide_eq_true rfl⟩
(.reject ⟨1103, of_decide_eq_true rfl⟩)
(.split ⟨247, of_decide_eq_true rfl⟩
(.reject ⟨1105, of_decide_eq_true rfl⟩)
(.split ⟨248, of_decide_eq_true rfl⟩
(.reject ⟨1106, of_decide_eq_true rfl⟩)
(.split ⟨253, of_decide_eq_true rfl⟩
(.reject ⟨1107, of_decide_eq_true rfl⟩)
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨134, of_decide_eq_true rfl⟩
(.split ⟨139, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨158, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨472, of_decide_eq_true rfl⟩)
(.accept ⟨506, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨535, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨536, of_decide_eq_true rfl⟩)
(.accept ⟨509, of_decide_eq_true rfl⟩))))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨475, of_decide_eq_true rfl⟩)
(.accept ⟨512, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨535, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨536, of_decide_eq_true rfl⟩)
(.accept ⟨515, of_decide_eq_true rfl⟩))))))
(.reject ⟨662, of_decide_eq_true rfl⟩))
(.reject ⟨693, of_decide_eq_true rfl⟩))
(.reject ⟨668, of_decide_eq_true rfl⟩))
(.reject ⟨643, of_decide_eq_true rfl⟩))
(.reject ⟨619, of_decide_eq_true rfl⟩))
(.reject ⟨1108, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨1099, of_decide_eq_true rfl⟩))
(.reject ⟨742, of_decide_eq_true rfl⟩)))
(.reject ⟨840, of_decide_eq_true rfl⟩))
(.reject ⟨938, of_decide_eq_true rfl⟩))
(.reject ⟨486, of_decide_eq_true rfl⟩))
(.reject ⟨935, of_decide_eq_true rfl⟩))))))))
(.reject ⟨398, of_decide_eq_true rfl⟩))
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨210, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨193, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.accept ⟨478, of_decide_eq_true rfl⟩)
(.accept ⟨480, of_decide_eq_true rfl⟩))
(.split ⟨78, of_decide_eq_true rfl⟩
(.accept ⟨487, of_decide_eq_true rfl⟩)
(.accept ⟨489, of_decide_eq_true rfl⟩)))
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨840, of_decide_eq_true rfl⟩)
(.accept ⟨498, of_decide_eq_true rfl⟩))
(.reject ⟨400, of_decide_eq_true rfl⟩)))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨193, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨484, of_decide_eq_true rfl⟩)
(.accept ⟨494, of_decide_eq_true rfl⟩))
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨840, of_decide_eq_true rfl⟩)
(.accept ⟨502, of_decide_eq_true rfl⟩)))
(.reject ⟨392, of_decide_eq_true rfl⟩))))
(.reject ⟨536, of_decide_eq_true rfl⟩))
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨193, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨518, of_decide_eq_true rfl⟩)
(.accept ⟨530, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨535, of_decide_eq_true rfl⟩)
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨521, of_decide_eq_true rfl⟩)
(.accept ⟨534, of_decide_eq_true rfl⟩))))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨524, of_decide_eq_true rfl⟩)
(.accept ⟨538, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨535, of_decide_eq_true rfl⟩)
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨527, of_decide_eq_true rfl⟩)
(.accept ⟨542, of_decide_eq_true rfl⟩))))))
(.reject ⟨841, of_decide_eq_true rfl⟩))
(.reject ⟨393, of_decide_eq_true rfl⟩)))
(.reject ⟨486, of_decide_eq_true rfl⟩))
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨932, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨933, of_decide_eq_true rfl⟩)
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨193, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.accept ⟨546, of_decide_eq_true rfl⟩)
(.accept ⟨550, of_decide_eq_true rfl⟩))
(.reject ⟨841, of_decide_eq_true rfl⟩))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.reject ⟨135, of_decide_eq_true rfl⟩))
(.split ⟨193, of_decide_eq_true rfl⟩
(.reject ⟨485, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.accept ⟨554, of_decide_eq_true rfl⟩)
(.accept ⟨558, of_decide_eq_true rfl⟩))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.accept ⟨562, of_decide_eq_true rfl⟩)
(.accept ⟨566, of_decide_eq_true rfl⟩))))))
(.reject ⟨393, of_decide_eq_true rfl⟩)))))
(.reject ⟨940, of_decide_eq_true rfl⟩)))
(.reject ⟨237, of_decide_eq_true rfl⟩)))
(.reject ⟨217, of_decide_eq_true rfl⟩)))))))
(.reject ⟨64, of_decide_eq_true rfl⟩))
(.reject ⟨1171, of_decide_eq_true rfl⟩))
(.reject ⟨160, of_decide_eq_true rfl⟩))
(.reject ⟨631, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.reject ⟨403, of_decide_eq_true rfl⟩))
(.reject ⟨173, of_decide_eq_true rfl⟩)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked253 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270815696177270095873 7593596447786589293108707982841085976612955184349642606857527095236808987307524584 cert253 = true := by
  decide +kernel
/-- The coverage subtree at node 251; `checked251` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert251 : Certificate 276 598 1497 := .split ⟨53, of_decide_eq_true rfl⟩ cert252 cert253
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked251 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 7593596447786589293108707982841085976612955184349642606857527095236808987307524584 cert251 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 7593596447786589293108707982841085976612955184349642606857527095236808987307524584 95236706530502080530590261300771667918134480908897760594644275270815696177270095873 7593596447786589293108707982841085976612955184349642606857527095245816186562265576 ⟨53, of_decide_eq_true rfl⟩ cert252 cert253 (by decide +kernel) checked252 checked253
/-- The coverage subtree at node 254; `checked254` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert254 : Certificate 276 598 1497 := (.reject ⟨1133, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked254 : Certificate.checkMask projection candidates clauses 95236938114680555162981108442741685293950187448867091875772354185974704804274634753 7593364863608114660717860840871068600797248644380311325729448180068793161048244712 cert254 = true := by
  decide +kernel
/-- The coverage subtree at node 250; `checked250` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert250 : Certificate 276 598 1497 := .split ⟨257, of_decide_eq_true rfl⟩ cert251 cert254
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked250 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 7593364863608114660717860840871068600797248644380311325729448180068793161048244712 cert250 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 7593364863608114660717860840871068600797248644380311325729448180068793161048244712 95236938114680555162981108442741685293950187448867091875772354185974704804274634753 7593596447786589293108707982841085976612955184349642606857527095236808987307524584 ⟨257, of_decide_eq_true rfl⟩ cert251 cert254 (by decide +kernel) checked251 checked254
/-- The coverage subtree at node 255; `checked255` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert255 : Certificate 276 598 1497 := (.reject ⟨1001, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked255 : Certificate.checkMask projection candidates clauses 95236706530502943248883610121245097262617265537079316983265796569126084293543329793 7593364863607251942424512020397639256314464016198754937107926881749397845520269800 cert255 = true := by
  decide +kernel
/-- The coverage subtree at node 249; `checked249` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert249 : Certificate 276 598 1497 := .split ⟨229, of_decide_eq_true rfl⟩ cert250 cert255
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked249 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 7593364863607251942424512020397639256314464016198754937107926881749397845520269800 cert249 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 7593364863607251942424512020397639256314464016198754937107926881749397845520269800 95236706530502943248883610121245097262617265537079316983265796569126084293543329793 7593364863608114660717860840871068600797248644380311325729448180068793161048244712 ⟨229, of_decide_eq_true rfl⟩ cert250 cert255 (by decide +kernel) checked250 checked255
/-- The coverage subtree at node 256; `checked256` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert256 : Certificate 276 598 1497 := (.reject ⟨1112, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked256 : Certificate.checkMask projection candidates clauses 95236713767507657862852475273958230961128721738271802197179527736905689472585957377 7593357626601674610162298047211076213320223186824713334572674415650397350949667304 cert256 = true := by
  decide +kernel
/-- The coverage subtree at node 248; `checked248` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert248 : Certificate 276 598 1497 := .split ⟨252, of_decide_eq_true rfl⟩ cert249 cert256
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked248 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 7593357626601674610162298047211076213320223186824713334572674415650397350949667304 cert248 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 7593357626601674610162298047211076213320223186824713334572674415650397350949667304 95236713767507657862852475273958230961128721738271802197179527736905689472585957377 7593364863607251942424512020397639256314464016198754937107926881749397845520269800 ⟨252, of_decide_eq_true rfl⟩ cert249 cert256 (by decide +kernel) checked249 checked256
/-- The coverage subtree at node 257; `checked257` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert257 : Certificate 276 598 1497 := (.reject ⟨991, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked257 : Certificate.checkMask projection candidates clauses 95236706530502107490536928451411462585149567928528434231788697811379170081625604097 7593357626601647650215630896571281546305136167194039697428251875077916247339418088 cert257 = true := by
  decide +kernel
/-- The coverage subtree at node 247; `checked247` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert247 : Certificate 276 598 1497 := .split ⟨224, of_decide_eq_true rfl⟩ cert248 cert257
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked247 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 7593357626601647650215630896571281546305136167194039697428251875077916247339418088 cert247 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 7593357626601647650215630896571281546305136167194039697428251875077916247339418088 95236706530502107490536928451411462585149567928528434231788697811379170081625604097 7593357626601674610162298047211076213320223186824713334572674415650397350949667304 ⟨224, of_decide_eq_true rfl⟩ cert248 cert257 (by decide +kernel) checked248 checked257
/-- The coverage subtree at node 258; `checked258` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert258 : Certificate 276 598 1497 := (.reject ⟨989, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked258 : Certificate.checkMask projection candidates clauses 95236706530502094010563594876091565251642024418713097413216486541092929529820479489 7593357626601634170242297321251384212797592657378702878856040604791675695534293480 cert258 = true := by
  decide +kernel
/-- The coverage subtree at node 246; `checked246` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert246 : Certificate 276 598 1497 := .split ⟨223, of_decide_eq_true rfl⟩ cert247 cert258
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked246 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 7593357626601634170242297321251384212797592657378702878856040604791675695534293480 cert246 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 7593357626601634170242297321251384212797592657378702878856040604791675695534293480 95236706530502094010563594876091565251642024418713097413216486541092929529820479489 7593357626601647650215630896571281546305136167194039697428251875077916247339418088 ⟨223, of_decide_eq_true rfl⟩ cert247 cert258 (by decide +kernel) checked247 checked258
/-- The coverage subtree at node 259; `checked259` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert259 : Certificate 276 598 1497 := (.reject ⟨436, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked259 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594799017775717361512377745409 7593357626601634170242297321251384212797592657378702878701298099881003161171902952 cert259 = true := by
  decide +kernel
/-- The coverage subtree at node 245; `checked245` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert245 : Certificate 276 598 1497 := .split ⟨87, of_decide_eq_true rfl⟩ cert246 cert259
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked245 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 7593357626601634170242297321251384212797592657378702878701298099881003161171902952 cert245 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 7593357626601634170242297321251384212797592657378702878701298099881003161171902952 95236706530502080530590261300771667918134480908897760594799017775717361512377745409 7593357626601634170242297321251384212797592657378702878856040604791675695534293480 ⟨87, of_decide_eq_true rfl⟩ cert246 cert259 (by decide +kernel) checked246 checked259
/-- The coverage subtree at node 260; `checked260` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert260 : Certificate 276 598 1497 := (.reject ⟨391, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked260 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644426386534140806662193153 7593357626601634170242297321251384212797592657378702878701146984153551332525064680 cert260 = true := by
  decide +kernel
/-- The coverage subtree at node 244; `checked244` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert244 : Certificate 276 598 1497 := .split ⟨77, of_decide_eq_true rfl⟩ cert245 cert260
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked244 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 7593357626601634170242297321251384212797592657378702878701146984153551332525064680 cert244 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 7593357626601634170242297321251384212797592657378702878701146984153551332525064680 95236706530502080530590261300771667918134480908897760594644426386534140806662193153 7593357626601634170242297321251384212797592657378702878701298099881003161171902952 ⟨77, of_decide_eq_true rfl⟩ cert245 cert260 (by decide +kernel) checked245 checked260
/-- The coverage subtree at node 261; `checked261` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert261 : Certificate 276 598 1497 := (.reject ⟨28, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked261 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015355137 7593357626601634170242297321251384212797592657378702878701146984153551332525064424 cert261 = true := by
  decide +kernel
/-- The coverage subtree at node 243; `checked243` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert243 : Certificate 276 598 1497 := .split ⟨8, of_decide_eq_true rfl⟩ cert244 cert261
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked243 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 7593357626601634170242297321251384212797592657378702878701146984153551332525064424 cert243 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 7593357626601634170242297321251384212797592657378702878701146984153551332525064424 95236706530502080530590261300771667918134480908897760594644275270806688978015355137 7593357626601634170242297321251384212797592657378702878701146984153551332525064680 ⟨8, of_decide_eq_true rfl⟩ cert244 cert261 (by decide +kernel) checked244 checked261
/-- The coverage subtree at node 262; `checked262` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert262 : Certificate 276 598 1497 := (.reject ⟨804, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked262 : Certificate.checkMask projection candidates clauses 95236706530502080530591868238815926908410022870990101757246797473800471770850656257 7593357626601634170240690383207125222522050695286361716098624781159768539689763048 cert262 = true := by
  decide +kernel
/-- The coverage subtree at node 242; `checked242` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert242 : Certificate 276 598 1497 := .split ⟨200, of_decide_eq_true rfl⟩ cert243 cert262
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked242 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 7593357626601634170240690383207125222522050695286361716098624781159768539689763048 cert242 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 7593357626601634170240690383207125222522050695286361716098624781159768539689763048 95236706530502080530591868238815926908410022870990101757246797473800471770850656257 7593357626601634170242297321251384212797592657378702878701146984153551332525064424 ⟨200, of_decide_eq_true rfl⟩ cert243 cert262 (by decide +kernel) checked243 checked262
/-- The coverage subtree at node 263; `checked263` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert263 : Certificate 276 598 1497 := (.reject ⟨129, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked263 : Certificate.checkMask projection candidates clauses 95236706530502080530590262085409384841469576388371438495602577283601119536019668993 7593357626601634170240689598569408299186955215812683815140322768365337981685448936 cert263 = true := by
  decide +kernel
/-- The coverage subtree at node 241; `checked241` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert241 : Certificate 276 598 1497 := .split ⟨189, of_decide_eq_true rfl⟩ cert242 cert263
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked241 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 7593357626601634170240689598569408299186955215812683815140322768365337981685448936 cert241 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 7593357626601634170240689598569408299186955215812683815140322768365337981685448936 95236706530502080530590262085409384841469576388371438495602577283601119536019668993 7593357626601634170240690383207125222522050695286361716098624781159768539689763048 ⟨189, of_decide_eq_true rfl⟩ cert242 cert263 (by decide +kernel) checked242 checked263
/-- The coverage subtree at node 264; `checked264` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert264 : Certificate 276 598 1497 := (.reject ⟨751, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked264 : Certificate.checkMask projection candidates clauses 95236708339753474863655814794068308678883041116241270995278088387331439101658005505 7593355817350239837175136105272767538438395008469173414506509651840587858042798312 cert264 = true := by
  decide +kernel
/-- The coverage subtree at node 240; `checked240` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert240 : Certificate 276 598 1497 := .split ⟨250, of_decide_eq_true rfl⟩ cert241 cert264
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked240 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 7593355817350239837175136105272767538438395008469173414506509651840587858042798312 cert240 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 7593355817350239837175136105272767538438395008469173414506509651840587858042798312 95236708339753474863655814794068308678883041116241270995278088387331439101658005505 7593357626601634170240689598569408299186955215812683815140322768365337981685448936 ⟨250, of_decide_eq_true rfl⟩ cert241 cert264 (by decide +kernel) checked241 checked264
/-- The coverage subtree at node 265; `checked265` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert265 : Certificate 276 598 1497 := (.reject ⟨609, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked265 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806689252893261825 7593355817350239837175136105272767538438395008469173414506509651840587583164891368 cert265 = true := by
  decide +kernel
/-- The coverage subtree at node 239; `checked239` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert239 : Certificate 276 598 1497 := .split ⟨38, of_decide_eq_true rfl⟩ cert240 cert265
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked239 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 7593355817350239837175136105272767538438395008469173414506509651840587583164891368 cert239 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 7593355817350239837175136105272767538438395008469173414506509651840587583164891368 95236706530502080530590261300771667918134480908897760594644275270806689252893261825 7593355817350239837175136105272767538438395008469173414506509651840587858042798312 ⟨38, of_decide_eq_true rfl⟩ cert240 cert265 (by decide +kernel) checked240 checked265
/-- The coverage subtree at node 266; `checked266` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert266 : Certificate 276 598 1497 := (.reject ⟨430, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked266 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594682960897034357111605952513 7593355817350239837175136105272767538438395008469173414467824025612919449574293736 cert266 = true := by
  decide +kernel
/-- The coverage subtree at node 238; `checked238` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert238 : Certificate 276 598 1497 := .split ⟨85, of_decide_eq_true rfl⟩ cert239 cert266
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked238 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 7593355817350239837175136105272767538438395008469173414467824025612919449574293736 cert238 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 7593355817350239837175136105272767538438395008469173414467824025612919449574293736 95236706530502080530590261300771667918134480908897760594682960897034357111605952513 7593355817350239837175136105272767538438395008469173414506509651840587583164891368 ⟨85, of_decide_eq_true rfl⟩ cert239 cert266 (by decide +kernel) checked239 checked266
/-- The coverage subtree at node 267; `checked267` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert267 : Certificate 276 598 1497 := (.reject ⟨176, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked267 : Certificate.checkMask projection candidates clauses 95236706530529687515977423555921406941583589010707565030532956817027339074910552065 7593355817322632851787973850123028514989286906659368978579142479392269352679096552 cert267 = true := by
  decide +kernel
/-- The coverage subtree at node 237; `checked237` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert237 : Certificate 276 598 1497 := .split ⟨234, of_decide_eq_true rfl⟩ cert238 cert267
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked237 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 7593355817322632851787973850123028514989286906659368978579142479392269352679096552 cert237 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 7593355817322632851787973850123028514989286906659368978579142479392269352679096552 95236706530529687515977423555921406941583589010707565030532956817027339074910552065 7593355817350239837175136105272767538438395008469173414467824025612919449574293736 ⟨234, of_decide_eq_true rfl⟩ cert238 cert267 (by decide +kernel) checked238 checked267
/-- The coverage subtree at node 268; `checked268` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert268 : Certificate 276 598 1497 := (.reject ⟨175, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked268 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688982310322177 7593355817322632851787973850123028514989286906659368978579142479392269348384129256 cert268 = true := by
  decide +kernel
/-- The coverage subtree at node 236; `checked236` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert236 : Certificate 276 598 1497 := .split ⟨32, of_decide_eq_true rfl⟩ cert237 cert268
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked236 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 7593355817322632851787973850123028514989286906659368978579142479392269348384129256 cert236 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 7593355817322632851787973850123028514989286906659368978579142479392269348384129256 95236706530502080530590261300771667918134480908897760594644275270806688982310322177 7593355817322632851787973850123028514989286906659368978579142479392269352679096552 ⟨32, of_decide_eq_true rfl⟩ cert237 cert268 (by decide +kernel) checked237 checked268
/-- The coverage subtree at node 277; `checked277` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert277 : Certificate 276 598 1497 := (.reject ⟨1164, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked277 : Certificate.checkMask projection candidates clauses 102825256890758834713869409374301038647206382623945180599534167496349283842098200577 4805457065878668508825776593658196996102891935311347330055715136089951084593384 cert277 = true := by
  decide +kernel
/-- The coverage subtree at node 279; `checked279` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert279 : Certificate 276 598 1497 := (.reject ⟨1165, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked279 : Certificate.checkMask projection candidates clauses 102825256890758834713869409374301038647206382623945180599534167496385312639117164545 4805457065878668508825776593658196996102891935311347330093494031924111227338984 cert279 = true := by
  decide +kernel
/-- The coverage subtree at node 281; `checked281` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert281 : Certificate 276 598 1497 := (.reject ⟨347, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked281 : Certificate.checkMask projection candidates clauses 102825256890758834713869409374301038647206382623945180599534205275317175596278874113 4805457065878668508825776593658196996102891935311347639540724921406222790410472 cert281 = true := by
  decide +kernel
/-- The coverage subtree at node 283; `checked283` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert283 : Certificate 276 598 1497 := (.reject ⟨748, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked283 : Certificate.checkMask projection candidates clauses 102825256890758834713869409374301038647206382623945180599843690285138520665003655169 64091006755384560565694120918106405816977124084119316118257998112112676441276648 cert283 = true := by
  decide +kernel
/-- The coverage subtree at node 285; `checked285` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert285 : Certificate 276 598 1497 := (.reject ⟨1166, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked285 : Certificate.checkMask projection candidates clauses 102884542440448340605926277718625486856027256856093988568631892568150572187379302401 5268625422827933290520060533692948627515971873973909586213545436092806584189160 cert285 = true := by
  decide +kernel
/-- The coverage subtree at node 287; `checked287` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert287 : Certificate 276 598 1497 := (.reject ⟨1135, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked287 : Certificate.checkMask projection candidates clauses 102885005608805289870707972002565521607658669936032651130888050398486603839897862145 4805457286734551606123817791570384588967706413746834439508084865261929227206888 cert287 = true := by
  decide +kernel
/-- The coverage subtree at node 289; `checked289` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert289 : Certificate 276 598 1497 := (.reject ⟨1167, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked289 : Certificate.checkMask projection candidates clauses 102885005609026145753805270043763433795251534750511086617997502768251804615059439617 4805457065878668508825776593658196996102891935311347330055715100061428943536360 cert289 = true := by
  decide +kernel
/-- The coverage subtree at node 291; `checked291` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert291 : Certificate 276 598 1497 := (.reject ⟨1170, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked291 : Certificate.checkMask projection candidates clauses 102885005609026145753805270043763433795251534750511086617997502768251804889937346561 4812694071456000771039749780221239990343721309352949865308181199061648636231912 cert291 = true := by
  decide +kernel
/-- The coverage subtree at node 293; `checked293` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert293 : Certificate 276 598 1497 := (.reject ⟨1112, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked293 : Certificate.checkMask projection candidates clauses 102885012846031723086067484016949996838245775579885128220532755234350805384507949057 4807266317273001574379269890298957744663099278821747963868831624811277708280040 cert293 = true := by
  decide +kernel
/-- The coverage subtree at node 295; `checked295` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert295 : Certificate 276 598 1497 := (.reject ⟨185, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked295 : Certificate.checkMask projection candidates clauses 102885014655283117419133037510246637598994335787228638621166568350875555508150599681 4805457065892148482159351913555530503646401750648165902266985386301705870754024 cert295 = true := by
  decide +kernel
/-- The coverage subtree at node 297; `checked297` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert297 : Certificate 276 598 1497 := (.reject ⟨1094, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked297 : Certificate.checkMask projection candidates clauses 102885014655283130899106371085566534932501879297043975439738779621161796059955724289 4805457065878668508825776593658196996102891935473606606884928463452732075917544 cert297 = true := by
  decide +kernel
/-- The coverage subtree at node 299; `checked299` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert299 : Certificate 276 598 1497 := (.reject ⟨1096, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked299 : Certificate.checkMask projection candidates clauses 102885014655283130899106371085566534932501879297044137699015608834525187637966012417 4805457065878668508826561231375120331198371408989248288357727894491712069943528 cert299 = true := by
  decide +kernel
/-- The coverage subtree at node 301; `checked301` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert301 : Certificate 276 598 1497 := (.reject ⟨834, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked301 : Certificate.checkMask projection candidates clauses 102885014655283130899106371870204251855836974776517815599973910847319618195970326529 4809075568667334639932763186939718493223306622332148597681948149561401350930664 cert301 = true := by
  decide +kernel
/-- The coverage subtree at node 305; `checked305` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert305 : Certificate 276 598 1497 := (.reject ⟨1100, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked305 : Certificate.checkMask projection candidates clauses 102885018273785919565237478856797533377334095191204836401241537080369118443255627777 4805457065878668508825776593658196996102891935311357252918842496937420053922026 cert305 = true := by
  decide +kernel
/-- The coverage subtree at node 307; `checked307` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert307 : Certificate 276 598 1497 := (.reject ⟨1101, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked307 : Certificate.checkMask projection candidates clauses 102885018273785919565237478856797533377334095191204836401241537080369118443255627779 4805457065878668508825776593658196996102891935311357252918842496937420054053096 cert307 = true := by
  decide +kernel
/-- The coverage subtree at node 309; `checked309` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert309 : Certificate 276 598 1497 := (.reject ⟨1102, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked309 : Certificate.checkMask projection candidates clauses 102885018273785919565237478856797533377334095191204836401241537080369118443255758851 4805457065878668508825776593658196996102891935311357871888862139627557503484136 cert309 = true := by
  decide +kernel
/-- The coverage subtree at node 311; `checked311` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert311 : Certificate 276 598 1497 := (.reject ⟨438, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked311 : Certificate.checkMask projection candidates clauses 102885018273785919565237478856797533377334095191204836401860507100011808580705320963 4805457065878668508825776593658196996102891935311362204678999638458519650418920 cert311 = true := by
  decide +kernel
/-- The coverage subtree at node 313; `checked313` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert313 : Certificate 276 598 1497 := (.reject ⟨1103, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked313 : Certificate.checkMask projection candidates clauses 102885018273785919565237478856797533377334095191204836406812267257153329680301817859 4805457065878668560247794009945885813445678890228560533629338297986790783566056 cert313 = true := by
  decide +kernel
/-- The coverage subtree at node 315; `checked315` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert315 : Certificate 276 598 1497 := (.reject ⟨1105, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked315 : Certificate.checkMask projection candidates clauses 102885018273785919565288900874213821066151437978159753610092977752954379051031461891 4805683222302960142019963255738292089672917853250157332145482062531185509253352 cert315 = true := by
  decide +kernel
/-- The coverage subtree at node 317; `checked317` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert317 : Certificate 276 598 1497 := (.reject ⟨1106, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked317 : Certificate.checkMask projection candidates clauses 102885018499942343856922095060875901161245008004077692410172204392519972816486793219 4805909378727251775214149917818387183242943771188957411372121628124950964584680 cert317 = true := by
  decide +kernel
/-- The coverage subtree at node 319; `checked319` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert319 : Certificate 276 598 1497 := (.reject ⟨1107, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked319 : Certificate.checkMask projection candidates clauses 102885018952255192440188483434200061351432148055913570010330657671651160347397455875 4819931077033333033253722966784282984584550683394562323423774694938409195127016 cert319 = true := by
  decide +kernel
/-- The coverage subtree at node 321; `checked321` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert321 : Certificate 276 598 1497 := (.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨209, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨764, of_decide_eq_true rfl⟩)
(.split ⟨200, of_decide_eq_true rfl⟩
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨138, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨224, of_decide_eq_true rfl⟩
(.split ⟨273, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨210, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨193, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨761, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨33, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨32, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨34, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨35, of_decide_eq_true rfl⟩)
(.split ⟨212, of_decide_eq_true rfl⟩
(.reject ⟨762, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨270, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.accept ⟨2, of_decide_eq_true rfl⟩)
(.accept ⟨10, of_decide_eq_true rfl⟩))
(.split ⟨47, of_decide_eq_true rfl⟩
(.accept ⟨44, of_decide_eq_true rfl⟩)
(.reject ⟨219, of_decide_eq_true rfl⟩)))
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨1157, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.accept ⟨110, of_decide_eq_true rfl⟩)
(.accept ⟨118, of_decide_eq_true rfl⟩))
(.split ⟨47, of_decide_eq_true rfl⟩
(.accept ⟨147, of_decide_eq_true rfl⟩)
(.reject ⟨219, of_decide_eq_true rfl⟩)))))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨270, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨5, of_decide_eq_true rfl⟩)
(.accept ⟨47, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨1157, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨113, of_decide_eq_true rfl⟩)
(.accept ⟨150, of_decide_eq_true rfl⟩))))
(.reject ⟨218, of_decide_eq_true rfl⟩))))))))))
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨270, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.accept ⟨15, of_decide_eq_true rfl⟩)
(.accept ⟨21, of_decide_eq_true rfl⟩))
(.split ⟨47, of_decide_eq_true rfl⟩
(.accept ⟨50, of_decide_eq_true rfl⟩)
(.reject ⟨219, of_decide_eq_true rfl⟩)))
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨1157, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.accept ⟨123, of_decide_eq_true rfl⟩)
(.accept ⟨129, of_decide_eq_true rfl⟩))
(.split ⟨47, of_decide_eq_true rfl⟩
(.accept ⟨153, of_decide_eq_true rfl⟩)
(.reject ⟨219, of_decide_eq_true rfl⟩)))))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨270, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨18, of_decide_eq_true rfl⟩)
(.accept ⟨53, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨1157, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨126, of_decide_eq_true rfl⟩)
(.accept ⟨156, of_decide_eq_true rfl⟩))))
(.reject ⟨218, of_decide_eq_true rfl⟩))))
(.reject ⟨940, of_decide_eq_true rfl⟩)))
(.reject ⟨840, of_decide_eq_true rfl⟩))
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨938, of_decide_eq_true rfl⟩)
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨270, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨193, of_decide_eq_true rfl⟩
(.accept ⟨24, of_decide_eq_true rfl⟩)
(.accept ⟨32, of_decide_eq_true rfl⟩))
(.split ⟨193, of_decide_eq_true rfl⟩
(.accept ⟨56, of_decide_eq_true rfl⟩)
(.reject ⟨841, of_decide_eq_true rfl⟩)))
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨1157, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨193, of_decide_eq_true rfl⟩
(.accept ⟨132, of_decide_eq_true rfl⟩)
(.accept ⟨138, of_decide_eq_true rfl⟩))
(.split ⟨193, of_decide_eq_true rfl⟩
(.accept ⟨159, of_decide_eq_true rfl⟩)
(.reject ⟨841, of_decide_eq_true rfl⟩)))))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨270, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨193, of_decide_eq_true rfl⟩
(.accept ⟨28, of_decide_eq_true rfl⟩)
(.accept ⟨38, of_decide_eq_true rfl⟩))
(.split ⟨193, of_decide_eq_true rfl⟩
(.accept ⟨60, of_decide_eq_true rfl⟩)
(.reject ⟨841, of_decide_eq_true rfl⟩)))
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨1157, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨193, of_decide_eq_true rfl⟩
(.accept ⟨135, of_decide_eq_true rfl⟩)
(.accept ⟨143, of_decide_eq_true rfl⟩))
(.split ⟨193, of_decide_eq_true rfl⟩
(.accept ⟨162, of_decide_eq_true rfl⟩)
(.reject ⟨841, of_decide_eq_true rfl⟩)))))))
(.reject ⟨940, of_decide_eq_true rfl⟩)))
(.reject ⟨220, of_decide_eq_true rfl⟩)))
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨932, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨933, of_decide_eq_true rfl⟩)
(.split ⟨193, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨762, of_decide_eq_true rfl⟩)
(.split ⟨270, of_decide_eq_true rfl⟩
(.accept ⟨64, of_decide_eq_true rfl⟩)
(.reject ⟨1084, of_decide_eq_true rfl⟩)))
(.reject ⟨935, of_decide_eq_true rfl⟩))
(.reject ⟨841, of_decide_eq_true rfl⟩)))
(.reject ⟨220, of_decide_eq_true rfl⟩)))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.reject ⟨135, of_decide_eq_true rfl⟩)))
(.reject ⟨64, of_decide_eq_true rfl⟩))
(.reject ⟨1171, of_decide_eq_true rfl⟩))
(.reject ⟨991, of_decide_eq_true rfl⟩))
(.reject ⟨429, of_decide_eq_true rfl⟩))
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨433, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨273, of_decide_eq_true rfl⟩
(.reject ⟨747, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨761, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨33, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨32, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨34, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨35, of_decide_eq_true rfl⟩)
(.split ⟨212, of_decide_eq_true rfl⟩
(.reject ⟨762, of_decide_eq_true rfl⟩)
(.split ⟨193, of_decide_eq_true rfl⟩
(.split ⟨210, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨224, of_decide_eq_true rfl⟩
(.split ⟨270, of_decide_eq_true rfl⟩
(.accept ⟨11, of_decide_eq_true rfl⟩)
(.accept ⟨119, of_decide_eq_true rfl⟩))
(.reject ⟨991, of_decide_eq_true rfl⟩))
(.split ⟨224, of_decide_eq_true rfl⟩
(.reject ⟨186, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨428, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨63, of_decide_eq_true rfl⟩)
(.split ⟨270, of_decide_eq_true rfl⟩
(.accept ⟨12, of_decide_eq_true rfl⟩)
(.accept ⟨120, of_decide_eq_true rfl⟩))))))
(.reject ⟨932, of_decide_eq_true rfl⟩))
(.reject ⟨840, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨434, of_decide_eq_true rfl⟩))
(.reject ⟨220, of_decide_eq_true rfl⟩))
(.reject ⟨219, of_decide_eq_true rfl⟩))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.reject ⟨218, of_decide_eq_true rfl⟩))))
(.reject ⟨404, of_decide_eq_true rfl⟩))
(.reject ⟨233, of_decide_eq_true rfl⟩))
(.reject ⟨139, of_decide_eq_true rfl⟩))
(.split ⟨193, of_decide_eq_true rfl⟩
(.reject ⟨485, of_decide_eq_true rfl⟩)
(.split ⟨210, of_decide_eq_true rfl⟩
(.reject ⟨486, of_decide_eq_true rfl⟩)
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨840, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨933, of_decide_eq_true rfl⟩)
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨762, of_decide_eq_true rfl⟩)
(.split ⟨224, of_decide_eq_true rfl⟩
(.split ⟨270, of_decide_eq_true rfl⟩
(.split ⟨273, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨72, of_decide_eq_true rfl⟩)
(.accept ⟨73, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.accept ⟨74, of_decide_eq_true rfl⟩)))
(.reject ⟨534, of_decide_eq_true rfl⟩))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨83, of_decide_eq_true rfl⟩)
(.accept ⟨84, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨94, of_decide_eq_true rfl⟩)
(.accept ⟨95, of_decide_eq_true rfl⟩)))
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.accept ⟨85, of_decide_eq_true rfl⟩)
(.accept ⟨96, of_decide_eq_true rfl⟩))))))
(.reject ⟨64, of_decide_eq_true rfl⟩))
(.reject ⟨1171, of_decide_eq_true rfl⟩))
(.reject ⟨1084, of_decide_eq_true rfl⟩))
(.reject ⟨991, of_decide_eq_true rfl⟩)))
(.reject ⟨935, of_decide_eq_true rfl⟩)))
(.reject ⟨429, of_decide_eq_true rfl⟩))
(.reject ⟨433, of_decide_eq_true rfl⟩))
(.reject ⟨220, of_decide_eq_true rfl⟩))))))
(.reject ⟨94, of_decide_eq_true rfl⟩))
(.reject ⟨91, of_decide_eq_true rfl⟩))
(.reject ⟨86, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨56, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨88, of_decide_eq_true rfl⟩)
(.split ⟨270, of_decide_eq_true rfl⟩
(.reject ⟨133, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨224, of_decide_eq_true rfl⟩
(.split ⟨273, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨210, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨761, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨33, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨32, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨34, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨35, of_decide_eq_true rfl⟩)
(.split ⟨212, of_decide_eq_true rfl⟩
(.reject ⟨762, of_decide_eq_true rfl⟩)
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨193, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨278, of_decide_eq_true rfl⟩)
(.accept ⟨310, of_decide_eq_true rfl⟩))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨281, of_decide_eq_true rfl⟩)
(.accept ⟨313, of_decide_eq_true rfl⟩))))
(.reject ⟨840, of_decide_eq_true rfl⟩))
(.reject ⟨938, of_decide_eq_true rfl⟩))))))))
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨193, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨284, of_decide_eq_true rfl⟩)
(.accept ⟨290, of_decide_eq_true rfl⟩))
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨316, of_decide_eq_true rfl⟩)
(.accept ⟨322, of_decide_eq_true rfl⟩)))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨287, of_decide_eq_true rfl⟩)
(.accept ⟨294, of_decide_eq_true rfl⟩))
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨319, of_decide_eq_true rfl⟩)
(.accept ⟨326, of_decide_eq_true rfl⟩)))))
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨840, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.accept ⟨298, of_decide_eq_true rfl⟩)
(.accept ⟨304, of_decide_eq_true rfl⟩))
(.reject ⟨841, of_decide_eq_true rfl⟩))))
(.reject ⟨940, of_decide_eq_true rfl⟩)))
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨932, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨933, of_decide_eq_true rfl⟩)
(.split ⟨193, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨762, of_decide_eq_true rfl⟩)
(.accept ⟨330, of_decide_eq_true rfl⟩))
(.reject ⟨935, of_decide_eq_true rfl⟩))
(.reject ⟨841, of_decide_eq_true rfl⟩))))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.reject ⟨135, of_decide_eq_true rfl⟩)))
(.reject ⟨404, of_decide_eq_true rfl⟩))
(.reject ⟨233, of_decide_eq_true rfl⟩))
(.reject ⟨139, of_decide_eq_true rfl⟩))
(.split ⟨193, of_decide_eq_true rfl⟩
(.reject ⟨485, of_decide_eq_true rfl⟩)
(.split ⟨210, of_decide_eq_true rfl⟩
(.reject ⟨486, of_decide_eq_true rfl⟩)
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨840, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨933, of_decide_eq_true rfl⟩)
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨762, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨338, of_decide_eq_true rfl⟩)
(.accept ⟨339, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.accept ⟨340, of_decide_eq_true rfl⟩)))
(.reject ⟨534, of_decide_eq_true rfl⟩))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨349, of_decide_eq_true rfl⟩)
(.accept ⟨350, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨360, of_decide_eq_true rfl⟩)
(.accept ⟨361, of_decide_eq_true rfl⟩)))
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.accept ⟨351, of_decide_eq_true rfl⟩)
(.accept ⟨362, of_decide_eq_true rfl⟩)))))))
(.reject ⟨935, of_decide_eq_true rfl⟩)))))))
(.reject ⟨64, of_decide_eq_true rfl⟩))
(.reject ⟨1171, of_decide_eq_true rfl⟩))
(.reject ⟨991, of_decide_eq_true rfl⟩))
(.reject ⟨429, of_decide_eq_true rfl⟩))
(.reject ⟨433, of_decide_eq_true rfl⟩))
(.reject ⟨217, of_decide_eq_true rfl⟩))))))
(.reject ⟨160, of_decide_eq_true rfl⟩))
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨122, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨159, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨636, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨637, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨154, of_decide_eq_true rfl⟩
(.reject ⟨638, of_decide_eq_true rfl⟩)
(.split ⟨193, of_decide_eq_true rfl⟩
(.reject ⟨639, of_decide_eq_true rfl⟩)
(.split ⟨210, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨938, of_decide_eq_true rfl⟩)
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨224, of_decide_eq_true rfl⟩
(.split ⟨273, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨270, of_decide_eq_true rfl⟩
(.accept ⟨39, of_decide_eq_true rfl⟩)
(.accept ⟨144, of_decide_eq_true rfl⟩))
(.reject ⟨94, of_decide_eq_true rfl⟩))
(.reject ⟨91, of_decide_eq_true rfl⟩))
(.reject ⟨86, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨56, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨88, of_decide_eq_true rfl⟩)
(.split ⟨270, of_decide_eq_true rfl⟩
(.reject ⟨133, of_decide_eq_true rfl⟩)
(.accept ⟨305, of_decide_eq_true rfl⟩)))))
(.reject ⟨64, of_decide_eq_true rfl⟩))
(.reject ⟨1171, of_decide_eq_true rfl⟩))
(.reject ⟨991, of_decide_eq_true rfl⟩))
(.reject ⟨940, of_decide_eq_true rfl⟩)))
(.reject ⟨486, of_decide_eq_true rfl⟩))
(.reject ⟨933, of_decide_eq_true rfl⟩))))))
(.reject ⟨429, of_decide_eq_true rfl⟩))
(.reject ⟨433, of_decide_eq_true rfl⟩))
(.reject ⟨220, of_decide_eq_true rfl⟩)))
(.reject ⟨635, of_decide_eq_true rfl⟩))
(.reject ⟨404, of_decide_eq_true rfl⟩))
(.reject ⟨235, of_decide_eq_true rfl⟩))))
(.reject ⟨121, of_decide_eq_true rfl⟩)))
(.reject ⟨436, of_decide_eq_true rfl⟩))
(.reject ⟨391, of_decide_eq_true rfl⟩))
(.reject ⟨28, of_decide_eq_true rfl⟩))
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨130, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨891, of_decide_eq_true rfl⟩)
(.split ⟨198, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨938, of_decide_eq_true rfl⟩)
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨224, of_decide_eq_true rfl⟩
(.split ⟨229, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨1070, of_decide_eq_true rfl⟩)
(.split ⟨273, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨270, of_decide_eq_true rfl⟩
(.split ⟨138, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨210, of_decide_eq_true rfl⟩
(.split ⟨193, of_decide_eq_true rfl⟩
(.accept ⟨25, of_decide_eq_true rfl⟩)
(.accept ⟨33, of_decide_eq_true rfl⟩))
(.reject ⟨933, of_decide_eq_true rfl⟩))
(.split ⟨193, of_decide_eq_true rfl⟩
(.split ⟨210, of_decide_eq_true rfl⟩
(.accept ⟨57, of_decide_eq_true rfl⟩)
(.accept ⟨65, of_decide_eq_true rfl⟩))
(.reject ⟨841, of_decide_eq_true rfl⟩)))
(.reject ⟨391, of_decide_eq_true rfl⟩))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.reject ⟨23, of_decide_eq_true rfl⟩))
(.split ⟨210, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨193, of_decide_eq_true rfl⟩
(.accept ⟨29, of_decide_eq_true rfl⟩)
(.accept ⟨40, of_decide_eq_true rfl⟩))
(.split ⟨193, of_decide_eq_true rfl⟩
(.accept ⟨61, of_decide_eq_true rfl⟩)
(.reject ⟨841, of_decide_eq_true rfl⟩))))
(.reject ⟨135, of_decide_eq_true rfl⟩)))
(.reject ⟨404, of_decide_eq_true rfl⟩))
(.reject ⟨233, of_decide_eq_true rfl⟩))
(.reject ⟨139, of_decide_eq_true rfl⟩))
(.split ⟨193, of_decide_eq_true rfl⟩
(.reject ⟨485, of_decide_eq_true rfl⟩)
(.split ⟨210, of_decide_eq_true rfl⟩
(.reject ⟨486, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨933, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨75, of_decide_eq_true rfl⟩)
(.reject ⟨236, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.accept ⟨76, of_decide_eq_true rfl⟩)))
(.reject ⟨534, of_decide_eq_true rfl⟩))
(.reject ⟨391, of_decide_eq_true rfl⟩))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.reject ⟨23, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨86, of_decide_eq_true rfl⟩)
(.reject ⟨236, of_decide_eq_true rfl⟩))
(.reject ⟨140, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.accept ⟨87, of_decide_eq_true rfl⟩)
(.accept ⟨97, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨160, of_decide_eq_true rfl⟩))
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨122, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨637, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨154, of_decide_eq_true rfl⟩
(.reject ⟨638, of_decide_eq_true rfl⟩)
(.split ⟨193, of_decide_eq_true rfl⟩
(.reject ⟨639, of_decide_eq_true rfl⟩)
(.split ⟨210, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.accept ⟨41, of_decide_eq_true rfl⟩)
(.reject ⟨486, of_decide_eq_true rfl⟩))
(.reject ⟨933, of_decide_eq_true rfl⟩))))))
(.reject ⟨635, of_decide_eq_true rfl⟩))
(.reject ⟨404, of_decide_eq_true rfl⟩))
(.reject ⟨235, of_decide_eq_true rfl⟩)))
(.reject ⟨121, of_decide_eq_true rfl⟩)))
(.reject ⟨901, of_decide_eq_true rfl⟩))
(.reject ⟨94, of_decide_eq_true rfl⟩))
(.reject ⟨91, of_decide_eq_true rfl⟩))
(.reject ⟨86, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨56, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨88, of_decide_eq_true rfl⟩)
(.split ⟨270, of_decide_eq_true rfl⟩
(.reject ⟨133, of_decide_eq_true rfl⟩)
(.split ⟨138, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨210, of_decide_eq_true rfl⟩
(.split ⟨193, of_decide_eq_true rfl⟩
(.accept ⟨291, of_decide_eq_true rfl⟩)
(.accept ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨933, of_decide_eq_true rfl⟩))
(.split ⟨193, of_decide_eq_true rfl⟩
(.split ⟨210, of_decide_eq_true rfl⟩
(.accept ⟨323, of_decide_eq_true rfl⟩)
(.accept ⟨331, of_decide_eq_true rfl⟩))
(.reject ⟨841, of_decide_eq_true rfl⟩)))
(.reject ⟨391, of_decide_eq_true rfl⟩))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.reject ⟨23, of_decide_eq_true rfl⟩))
(.split ⟨210, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨193, of_decide_eq_true rfl⟩
(.accept ⟨295, of_decide_eq_true rfl⟩)
(.accept ⟨306, of_decide_eq_true rfl⟩))
(.split ⟨193, of_decide_eq_true rfl⟩
(.accept ⟨327, of_decide_eq_true rfl⟩)
(.reject ⟨841, of_decide_eq_true rfl⟩))))
(.reject ⟨135, of_decide_eq_true rfl⟩)))
(.reject ⟨404, of_decide_eq_true rfl⟩))
(.reject ⟨233, of_decide_eq_true rfl⟩))
(.reject ⟨139, of_decide_eq_true rfl⟩))
(.split ⟨193, of_decide_eq_true rfl⟩
(.reject ⟨485, of_decide_eq_true rfl⟩)
(.split ⟨210, of_decide_eq_true rfl⟩
(.reject ⟨486, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨933, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨341, of_decide_eq_true rfl⟩)
(.reject ⟨236, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.accept ⟨342, of_decide_eq_true rfl⟩)))
(.reject ⟨534, of_decide_eq_true rfl⟩))
(.reject ⟨391, of_decide_eq_true rfl⟩))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.reject ⟨23, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨352, of_decide_eq_true rfl⟩)
(.reject ⟨236, of_decide_eq_true rfl⟩))
(.reject ⟨140, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.accept ⟨353, of_decide_eq_true rfl⟩)
(.accept ⟨363, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨160, of_decide_eq_true rfl⟩))
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨122, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨637, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨154, of_decide_eq_true rfl⟩
(.reject ⟨638, of_decide_eq_true rfl⟩)
(.split ⟨193, of_decide_eq_true rfl⟩
(.reject ⟨639, of_decide_eq_true rfl⟩)
(.split ⟨210, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.accept ⟨307, of_decide_eq_true rfl⟩)
(.reject ⟨486, of_decide_eq_true rfl⟩))
(.reject ⟨933, of_decide_eq_true rfl⟩))))))
(.reject ⟨635, of_decide_eq_true rfl⟩))
(.reject ⟨404, of_decide_eq_true rfl⟩))
(.reject ⟨235, of_decide_eq_true rfl⟩)))
(.reject ⟨121, of_decide_eq_true rfl⟩)))))))
(.reject ⟨64, of_decide_eq_true rfl⟩))
(.reject ⟨1171, of_decide_eq_true rfl⟩)))
(.reject ⟨1000, of_decide_eq_true rfl⟩))
(.reject ⟨991, of_decide_eq_true rfl⟩))
(.reject ⟨940, of_decide_eq_true rfl⟩)))
(.reject ⟨899, of_decide_eq_true rfl⟩)))
(.reject ⟨9, of_decide_eq_true rfl⟩))
(.reject ⟨81, of_decide_eq_true rfl⟩))
(.reject ⟨549, of_decide_eq_true rfl⟩))
(.reject ⟨429, of_decide_eq_true rfl⟩))
(.reject ⟨433, of_decide_eq_true rfl⟩))
(.reject ⟨220, of_decide_eq_true rfl⟩)))))
(.reject ⟨925, of_decide_eq_true rfl⟩))
(.reject ⟨535, of_decide_eq_true rfl⟩))
(.reject ⟨395, of_decide_eq_true rfl⟩))
(.reject ⟨282, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked321 : Certificate.checkMask projection candidates clauses 102885033426266347104712911380573187437420629714661653215401162603849161336538660867 4805457065878668508825776593658196996102891935311357252918842505944619308663016 cert321 = true := by
  decide +kernel
/-- The coverage subtree at node 322; `checked322` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert322 : Certificate 276 598 1497 := (.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨172, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨138, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨200, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨193, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨270, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨134, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨209, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨764, of_decide_eq_true rfl⟩)
(.split ⟨210, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨224, of_decide_eq_true rfl⟩
(.split ⟨273, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.accept ⟨100, of_decide_eq_true rfl⟩)
(.reject ⟨398, of_decide_eq_true rfl⟩))
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.accept ⟨106, of_decide_eq_true rfl⟩)
(.accept ⟨107, of_decide_eq_true rfl⟩))
(.reject ⟨940, of_decide_eq_true rfl⟩)))
(.reject ⟨64, of_decide_eq_true rfl⟩))
(.reject ⟨1171, of_decide_eq_true rfl⟩))
(.reject ⟨991, of_decide_eq_true rfl⟩))
(.reject ⟨173, of_decide_eq_true rfl⟩))
(.split ⟨224, of_decide_eq_true rfl⟩
(.reject ⟨186, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨428, of_decide_eq_true rfl⟩)
(.split ⟨273, of_decide_eq_true rfl⟩
(.reject ⟨64, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.reject ⟨429, of_decide_eq_true rfl⟩)
(.split ⟨212, of_decide_eq_true rfl⟩
(.reject ⟨431, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.accept ⟨101, of_decide_eq_true rfl⟩)
(.reject ⟨398, of_decide_eq_true rfl⟩))
(.reject ⟨434, of_decide_eq_true rfl⟩))))))))
(.reject ⟨932, of_decide_eq_true rfl⟩)))
(.reject ⟨929, of_decide_eq_true rfl⟩))
(.reject ⟨536, of_decide_eq_true rfl⟩))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.reject ⟨218, of_decide_eq_true rfl⟩))
(.reject ⟨151, of_decide_eq_true rfl⟩))
(.reject ⟨137, of_decide_eq_true rfl⟩)))
(.split ⟨210, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨1157, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨224, of_decide_eq_true rfl⟩
(.split ⟨273, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨209, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨764, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨761, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨33, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨32, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨34, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨35, of_decide_eq_true rfl⟩)
(.split ⟨212, of_decide_eq_true rfl⟩
(.reject ⟨762, of_decide_eq_true rfl⟩)
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.accept ⟨165, of_decide_eq_true rfl⟩)
(.accept ⟨171, of_decide_eq_true rfl⟩))
(.split ⟨47, of_decide_eq_true rfl⟩
(.accept ⟨190, of_decide_eq_true rfl⟩)
(.reject ⟨219, of_decide_eq_true rfl⟩)))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨168, of_decide_eq_true rfl⟩)
(.accept ⟨193, of_decide_eq_true rfl⟩))
(.reject ⟨218, of_decide_eq_true rfl⟩))))
(.reject ⟨938, of_decide_eq_true rfl⟩))))))))
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨175, of_decide_eq_true rfl⟩)
(.accept ⟨184, of_decide_eq_true rfl⟩))
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨196, of_decide_eq_true rfl⟩)
(.accept ⟨202, of_decide_eq_true rfl⟩)))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨178, of_decide_eq_true rfl⟩)
(.accept ⟨187, of_decide_eq_true rfl⟩))
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨199, of_decide_eq_true rfl⟩)
(.accept ⟨205, of_decide_eq_true rfl⟩)))))
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨181, of_decide_eq_true rfl⟩)
(.reject ⟨220, of_decide_eq_true rfl⟩))
(.reject ⟨219, of_decide_eq_true rfl⟩))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.reject ⟨218, of_decide_eq_true rfl⟩)))
(.reject ⟨940, of_decide_eq_true rfl⟩))))
(.reject ⟨537, of_decide_eq_true rfl⟩))
(.reject ⟨402, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨761, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨33, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨32, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨34, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨35, of_decide_eq_true rfl⟩)
(.split ⟨212, of_decide_eq_true rfl⟩
(.reject ⟨762, of_decide_eq_true rfl⟩)
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.accept ⟨208, of_decide_eq_true rfl⟩)
(.accept ⟨214, of_decide_eq_true rfl⟩))
(.reject ⟨536, of_decide_eq_true rfl⟩))
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.accept ⟨242, of_decide_eq_true rfl⟩)
(.accept ⟨245, of_decide_eq_true rfl⟩))
(.reject ⟨219, of_decide_eq_true rfl⟩)))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨211, of_decide_eq_true rfl⟩)
(.accept ⟨248, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨535, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨536, of_decide_eq_true rfl⟩)
(.accept ⟨251, of_decide_eq_true rfl⟩))))
(.reject ⟨218, of_decide_eq_true rfl⟩))))
(.reject ⟨938, of_decide_eq_true rfl⟩))))))))
(.reject ⟨398, of_decide_eq_true rfl⟩))
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.accept ⟨220, of_decide_eq_true rfl⟩)
(.accept ⟨221, of_decide_eq_true rfl⟩))
(.split ⟨78, of_decide_eq_true rfl⟩
(.accept ⟨229, of_decide_eq_true rfl⟩)
(.accept ⟨230, of_decide_eq_true rfl⟩)))
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.accept ⟨235, of_decide_eq_true rfl⟩)
(.accept ⟨236, of_decide_eq_true rfl⟩))
(.reject ⟨220, of_decide_eq_true rfl⟩)))
(.reject ⟨536, of_decide_eq_true rfl⟩))
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨254, of_decide_eq_true rfl⟩)
(.accept ⟨266, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨535, of_decide_eq_true rfl⟩)
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨257, of_decide_eq_true rfl⟩)
(.accept ⟨269, of_decide_eq_true rfl⟩))))
(.reject ⟨393, of_decide_eq_true rfl⟩))
(.reject ⟨219, of_decide_eq_true rfl⟩)))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨224, of_decide_eq_true rfl⟩)
(.accept ⟨239, of_decide_eq_true rfl⟩))
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨260, of_decide_eq_true rfl⟩)
(.accept ⟨272, of_decide_eq_true rfl⟩)))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨535, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨536, of_decide_eq_true rfl⟩)
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨263, of_decide_eq_true rfl⟩)
(.accept ⟨275, of_decide_eq_true rfl⟩)))))
(.reject ⟨392, of_decide_eq_true rfl⟩))
(.reject ⟨218, of_decide_eq_true rfl⟩))))
(.reject ⟨940, of_decide_eq_true rfl⟩))))
(.reject ⟨64, of_decide_eq_true rfl⟩))
(.reject ⟨1171, of_decide_eq_true rfl⟩))
(.reject ⟨991, of_decide_eq_true rfl⟩))
(.reject ⟨429, of_decide_eq_true rfl⟩))
(.split ⟨85, of_decide_eq_true rfl⟩
(.reject ⟨173, of_decide_eq_true rfl⟩)
(.split ⟨224, of_decide_eq_true rfl⟩
(.reject ⟨186, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨428, of_decide_eq_true rfl⟩)
(.split ⟨273, of_decide_eq_true rfl⟩
(.reject ⟨64, of_decide_eq_true rfl⟩)
(.split ⟨212, of_decide_eq_true rfl⟩
(.reject ⟨431, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨433, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨761, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨33, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨32, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨34, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨35, of_decide_eq_true rfl⟩)
(.split ⟨209, of_decide_eq_true rfl⟩
(.accept ⟨172, of_decide_eq_true rfl⟩)
(.accept ⟨215, of_decide_eq_true rfl⟩)))))))
(.reject ⟨536, of_decide_eq_true rfl⟩))
(.reject ⟨398, of_decide_eq_true rfl⟩))
(.reject ⟨434, of_decide_eq_true rfl⟩))
(.reject ⟨220, of_decide_eq_true rfl⟩))
(.reject ⟨219, of_decide_eq_true rfl⟩))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.reject ⟨218, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨1084, of_decide_eq_true rfl⟩)))
(.reject ⟨233, of_decide_eq_true rfl⟩))
(.reject ⟨148, of_decide_eq_true rfl⟩))
(.reject ⟨138, of_decide_eq_true rfl⟩))
(.reject ⟨94, of_decide_eq_true rfl⟩))
(.reject ⟨91, of_decide_eq_true rfl⟩))
(.reject ⟨86, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨56, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨88, of_decide_eq_true rfl⟩)
(.split ⟨270, of_decide_eq_true rfl⟩
(.reject ⟨133, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨224, of_decide_eq_true rfl⟩
(.split ⟨273, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨209, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨764, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨210, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨761, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨33, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨32, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨34, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨35, of_decide_eq_true rfl⟩)
(.split ⟨212, of_decide_eq_true rfl⟩
(.reject ⟨762, of_decide_eq_true rfl⟩)
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨193, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨396, of_decide_eq_true rfl⟩)
(.accept ⟨420, of_decide_eq_true rfl⟩))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨399, of_decide_eq_true rfl⟩)
(.accept ⟨423, of_decide_eq_true rfl⟩))))
(.reject ⟨840, of_decide_eq_true rfl⟩))
(.reject ⟨938, of_decide_eq_true rfl⟩))))))))
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨193, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨402, of_decide_eq_true rfl⟩)
(.accept ⟨408, of_decide_eq_true rfl⟩))
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨426, of_decide_eq_true rfl⟩)
(.accept ⟨432, of_decide_eq_true rfl⟩)))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨405, of_decide_eq_true rfl⟩)
(.accept ⟨411, of_decide_eq_true rfl⟩))
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨429, of_decide_eq_true rfl⟩)
(.accept ⟨435, of_decide_eq_true rfl⟩)))))
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨840, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.accept ⟨414, of_decide_eq_true rfl⟩)
(.accept ⟨417, of_decide_eq_true rfl⟩))
(.reject ⟨841, of_decide_eq_true rfl⟩))))
(.reject ⟨940, of_decide_eq_true rfl⟩)))
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨932, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨933, of_decide_eq_true rfl⟩)
(.split ⟨193, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨762, of_decide_eq_true rfl⟩)
(.accept ⟨438, of_decide_eq_true rfl⟩))
(.reject ⟨935, of_decide_eq_true rfl⟩))
(.reject ⟨841, of_decide_eq_true rfl⟩))))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.reject ⟨135, of_decide_eq_true rfl⟩)))
(.reject ⟨233, of_decide_eq_true rfl⟩))
(.split ⟨193, of_decide_eq_true rfl⟩
(.reject ⟨485, of_decide_eq_true rfl⟩)
(.split ⟨210, of_decide_eq_true rfl⟩
(.reject ⟨486, of_decide_eq_true rfl⟩)
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨840, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨933, of_decide_eq_true rfl⟩)
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨762, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨443, of_decide_eq_true rfl⟩)
(.accept ⟨444, of_decide_eq_true rfl⟩))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨449, of_decide_eq_true rfl⟩)
(.accept ⟨450, of_decide_eq_true rfl⟩)))))
(.reject ⟨935, of_decide_eq_true rfl⟩))))))))
(.reject ⟨537, of_decide_eq_true rfl⟩))
(.reject ⟨402, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨761, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨33, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨32, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨34, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨35, of_decide_eq_true rfl⟩)
(.split ⟨212, of_decide_eq_true rfl⟩
(.reject ⟨762, of_decide_eq_true rfl⟩)
(.split ⟨210, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨193, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨474, of_decide_eq_true rfl⟩)
(.accept ⟨508, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨535, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨536, of_decide_eq_true rfl⟩)
(.accept ⟨511, of_decide_eq_true rfl⟩))))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨477, of_decide_eq_true rfl⟩)
(.accept ⟨514, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨535, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨536, of_decide_eq_true rfl⟩)
(.accept ⟨517, of_decide_eq_true rfl⟩))))))
(.reject ⟨840, of_decide_eq_true rfl⟩))
(.reject ⟨938, of_decide_eq_true rfl⟩))
(.reject ⟨486, of_decide_eq_true rfl⟩))
(.reject ⟨935, of_decide_eq_true rfl⟩))))))))
(.reject ⟨398, of_decide_eq_true rfl⟩))
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨210, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨193, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.accept ⟨482, of_decide_eq_true rfl⟩)
(.accept ⟨483, of_decide_eq_true rfl⟩))
(.split ⟨78, of_decide_eq_true rfl⟩
(.accept ⟨491, of_decide_eq_true rfl⟩)
(.accept ⟨492, of_decide_eq_true rfl⟩)))
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨840, of_decide_eq_true rfl⟩)
(.accept ⟨500, of_decide_eq_true rfl⟩))
(.reject ⟨400, of_decide_eq_true rfl⟩)))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨193, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨486, of_decide_eq_true rfl⟩)
(.accept ⟨496, of_decide_eq_true rfl⟩))
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨840, of_decide_eq_true rfl⟩)
(.accept ⟨504, of_decide_eq_true rfl⟩)))
(.reject ⟨392, of_decide_eq_true rfl⟩))))
(.reject ⟨536, of_decide_eq_true rfl⟩))
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨193, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨520, of_decide_eq_true rfl⟩)
(.accept ⟨532, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨535, of_decide_eq_true rfl⟩)
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨523, of_decide_eq_true rfl⟩)
(.accept ⟨536, of_decide_eq_true rfl⟩))))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨526, of_decide_eq_true rfl⟩)
(.accept ⟨540, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨535, of_decide_eq_true rfl⟩)
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨529, of_decide_eq_true rfl⟩)
(.accept ⟨544, of_decide_eq_true rfl⟩))))))
(.reject ⟨841, of_decide_eq_true rfl⟩))
(.reject ⟨393, of_decide_eq_true rfl⟩)))
(.reject ⟨486, of_decide_eq_true rfl⟩))
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨932, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨933, of_decide_eq_true rfl⟩)
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨193, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.accept ⟨548, of_decide_eq_true rfl⟩)
(.accept ⟨552, of_decide_eq_true rfl⟩))
(.reject ⟨841, of_decide_eq_true rfl⟩))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.reject ⟨135, of_decide_eq_true rfl⟩))
(.split ⟨193, of_decide_eq_true rfl⟩
(.reject ⟨485, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.accept ⟨556, of_decide_eq_true rfl⟩)
(.accept ⟨560, of_decide_eq_true rfl⟩))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.accept ⟨564, of_decide_eq_true rfl⟩)
(.accept ⟨568, of_decide_eq_true rfl⟩))))))
(.reject ⟨393, of_decide_eq_true rfl⟩)))))
(.reject ⟨940, of_decide_eq_true rfl⟩)))
(.reject ⟨237, of_decide_eq_true rfl⟩)))
(.reject ⟨64, of_decide_eq_true rfl⟩))
(.reject ⟨1171, of_decide_eq_true rfl⟩))
(.reject ⟨991, of_decide_eq_true rfl⟩))
(.reject ⟨429, of_decide_eq_true rfl⟩))
(.reject ⟨433, of_decide_eq_true rfl⟩))
(.reject ⟨217, of_decide_eq_true rfl⟩))))))
(.reject ⟨436, of_decide_eq_true rfl⟩))
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨130, of_decide_eq_true rfl⟩)
(.split ⟨270, of_decide_eq_true rfl⟩
(.reject ⟨151, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨209, of_decide_eq_true rfl⟩
(.reject ⟨882, of_decide_eq_true rfl⟩)
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨891, of_decide_eq_true rfl⟩)
(.split ⟨198, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨901, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨56, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨88, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨938, of_decide_eq_true rfl⟩)
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨224, of_decide_eq_true rfl⟩
(.split ⟨229, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨1070, of_decide_eq_true rfl⟩)
(.split ⟨273, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨210, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨193, of_decide_eq_true rfl⟩
(.accept ⟨493, of_decide_eq_true rfl⟩)
(.accept ⟨501, of_decide_eq_true rfl⟩))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨193, of_decide_eq_true rfl⟩
(.accept ⟨497, of_decide_eq_true rfl⟩)
(.accept ⟨505, of_decide_eq_true rfl⟩))))
(.reject ⟨933, of_decide_eq_true rfl⟩))
(.reject ⟨536, of_decide_eq_true rfl⟩))
(.split ⟨193, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨210, of_decide_eq_true rfl⟩
(.accept ⟨533, of_decide_eq_true rfl⟩)
(.accept ⟨549, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨535, of_decide_eq_true rfl⟩)
(.split ⟨210, of_decide_eq_true rfl⟩
(.accept ⟨537, of_decide_eq_true rfl⟩)
(.accept ⟨553, of_decide_eq_true rfl⟩))))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨210, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.accept ⟨541, of_decide_eq_true rfl⟩)
(.accept ⟨545, of_decide_eq_true rfl⟩)))
(.reject ⟨135, of_decide_eq_true rfl⟩)))
(.reject ⟨841, of_decide_eq_true rfl⟩)))
(.split ⟨193, of_decide_eq_true rfl⟩
(.reject ⟨485, of_decide_eq_true rfl⟩)
(.split ⟨210, of_decide_eq_true rfl⟩
(.reject ⟨486, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨933, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.accept ⟨557, of_decide_eq_true rfl⟩)
(.accept ⟨561, of_decide_eq_true rfl⟩))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.accept ⟨565, of_decide_eq_true rfl⟩)
(.accept ⟨569, of_decide_eq_true rfl⟩))))))))
(.reject ⟨64, of_decide_eq_true rfl⟩))
(.reject ⟨1171, of_decide_eq_true rfl⟩)))
(.reject ⟨1000, of_decide_eq_true rfl⟩))
(.reject ⟨991, of_decide_eq_true rfl⟩))
(.reject ⟨940, of_decide_eq_true rfl⟩))))))
(.reject ⟨899, of_decide_eq_true rfl⟩))))
(.reject ⟨9, of_decide_eq_true rfl⟩))
(.reject ⟨81, of_decide_eq_true rfl⟩))
(.reject ⟨549, of_decide_eq_true rfl⟩))
(.reject ⟨429, of_decide_eq_true rfl⟩))
(.reject ⟨433, of_decide_eq_true rfl⟩))
(.reject ⟨401, of_decide_eq_true rfl⟩))
(.reject ⟨236, of_decide_eq_true rfl⟩))
(.reject ⟨220, of_decide_eq_true rfl⟩)))))
(.reject ⟨160, of_decide_eq_true rfl⟩))
(.reject ⟨631, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.reject ⟨403, of_decide_eq_true rfl⟩))
(.reject ⟨391, of_decide_eq_true rfl⟩)))
(.reject ⟨22, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked322 : Certificate.checkMask projection candidates clauses 102885033426266347104712911380573187437420629714661653215401162603858168535793401859 4805457065878668508825776593658196996102891935311357252918842496937420053922024 cert322 = true := by
  decide +kernel
/-- The coverage subtree at node 320; `checked320` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert320 : Certificate 276 598 1497 := .split ⟨53, of_decide_eq_true rfl⟩ cert321 cert322
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked320 : Certificate.checkMask projection candidates clauses 102885033426266347104712911380573187437420629714661653215401162603849161336538660867 4805457065878668508825776593658196996102891935311357252918842496937420053922024 cert320 = true := by
  exact Certificate.checkMask_split projection candidates clauses 102885033426266347104712911380573187437420629714661653215401162603849161336538660867 4805457065878668508825776593658196996102891935311357252918842496937420053922024 102885033426266347104712911380573187437420629714661653215401162603858168535793401859 4805457065878668508825776593658196996102891935311357252918842505944619308663016 ⟨53, of_decide_eq_true rfl⟩ cert321 cert322 (by decide +kernel) checked321 checked322
/-- The coverage subtree at node 318; `checked318` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert318 : Certificate 276 598 1497 := .split ⟨253, of_decide_eq_true rfl⟩ cert319 cert320
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked318 : Certificate.checkMask projection candidates clauses 102885018952255192440188483434200061351432148055913570010330657671651160347397455875 4805457065878668508825776593658196996102891935311357252918842496937420053922024 cert318 = true := by
  exact Certificate.checkMask_split projection candidates clauses 102885018952255192440188483434200061351432148055913570010330657671651160347397455875 4805457065878668508825776593658196996102891935311357252918842496937420053922024 102885033426266347104712911380573187437420629714661653215401162603849161336538660867 4819931077033333033253722966784282984584550683394562323423774694938409195127016 ⟨253, of_decide_eq_true rfl⟩ cert319 cert320 (by decide +kernel) checked319 checked320
/-- The coverage subtree at node 316; `checked316` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert316 : Certificate 276 598 1497 := .split ⟨248, of_decide_eq_true rfl⟩ cert317 cert318
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked316 : Certificate.checkMask projection candidates clauses 102885018499942343856922095060875901161245008004077692410172204392519972816486793219 4805457065878668508825776593658196996102891935311357252918842496937420053922024 cert316 = true := by
  exact Certificate.checkMask_split projection candidates clauses 102885018499942343856922095060875901161245008004077692410172204392519972816486793219 4805457065878668508825776593658196996102891935311357252918842496937420053922024 102885018952255192440188483434200061351432148055913570010330657671651160347397455875 4805909378727251775214149917818387183242943771188957411372121628124950964584680 ⟨248, of_decide_eq_true rfl⟩ cert317 cert318 (by decide +kernel) checked317 checked318
/-- The coverage subtree at node 314; `checked314` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert314 : Certificate 276 598 1497 := .split ⟨247, of_decide_eq_true rfl⟩ cert315 cert316
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked314 : Certificate.checkMask projection candidates clauses 102885018273785919565288900874213821066151437978159753610092977752954379051031461891 4805457065878668508825776593658196996102891935311357252918842496937420053922024 cert314 = true := by
  exact Certificate.checkMask_split projection candidates clauses 102885018273785919565288900874213821066151437978159753610092977752954379051031461891 4805457065878668508825776593658196996102891935311357252918842496937420053922024 102885018499942343856922095060875901161245008004077692410172204392519972816486793219 4805683222302960142019963255738292089672917853250157332145482062531185509253352 ⟨247, of_decide_eq_true rfl⟩ cert315 cert316 (by decide +kernel) checked315 checked316
/-- The coverage subtree at node 312; `checked312` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert312 : Certificate 276 598 1497 := .split ⟨205, of_decide_eq_true rfl⟩ cert313 cert314
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked312 : Certificate.checkMask projection candidates clauses 102885018273785919565237478856797533377334095191204836406812267257153329680301817859 4805457065878668508825776593658196996102891935311357252918842496937420053922024 cert312 = true := by
  exact Certificate.checkMask_split projection candidates clauses 102885018273785919565237478856797533377334095191204836406812267257153329680301817859 4805457065878668508825776593658196996102891935311357252918842496937420053922024 102885018273785919565288900874213821066151437978159753610092977752954379051031461891 4805457065878668560247794009945885813445678890228560533629338297986790783566056 ⟨205, of_decide_eq_true rfl⟩ cert313 cert314 (by decide +kernel) checked313 checked314
/-- The coverage subtree at node 310; `checked310` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert310 : Certificate 276 598 1497 := .split ⟨92, of_decide_eq_true rfl⟩ cert311 cert312
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked310 : Certificate.checkMask projection candidates clauses 102885018273785919565237478856797533377334095191204836401860507100011808580705320963 4805457065878668508825776593658196996102891935311357252918842496937420053922024 cert310 = true := by
  exact Certificate.checkMask_split projection candidates clauses 102885018273785919565237478856797533377334095191204836401860507100011808580705320963 4805457065878668508825776593658196996102891935311357252918842496937420053922024 102885018273785919565237478856797533377334095191204836406812267257153329680301817859 4805457065878668508825776593658196996102891935311362204678999638458519650418920 ⟨92, of_decide_eq_true rfl⟩ cert311 cert312 (by decide +kernel) checked311 checked312
/-- The coverage subtree at node 308; `checked308` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert308 : Certificate 276 598 1497 := .split ⟨89, of_decide_eq_true rfl⟩ cert309 cert310
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked308 : Certificate.checkMask projection candidates clauses 102885018273785919565237478856797533377334095191204836401241537080369118443255758851 4805457065878668508825776593658196996102891935311357252918842496937420053922024 cert308 = true := by
  exact Certificate.checkMask_split projection candidates clauses 102885018273785919565237478856797533377334095191204836401241537080369118443255758851 4805457065878668508825776593658196996102891935311357252918842496937420053922024 102885018273785919565237478856797533377334095191204836401860507100011808580705320963 4805457065878668508825776593658196996102891935311357871888862139627557503484136 ⟨89, of_decide_eq_true rfl⟩ cert309 cert310 (by decide +kernel) checked309 checked310
/-- The coverage subtree at node 306; `checked306` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert306 : Certificate 276 598 1497 := .split ⟨17, of_decide_eq_true rfl⟩ cert307 cert308
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked306 : Certificate.checkMask projection candidates clauses 102885018273785919565237478856797533377334095191204836401241537080369118443255627779 4805457065878668508825776593658196996102891935311357252918842496937420053922024 cert306 = true := by
  exact Certificate.checkMask_split projection candidates clauses 102885018273785919565237478856797533377334095191204836401241537080369118443255627779 4805457065878668508825776593658196996102891935311357252918842496937420053922024 102885018273785919565237478856797533377334095191204836401241537080369118443255758851 4805457065878668508825776593658196996102891935311357252918842496937420054053096 ⟨17, of_decide_eq_true rfl⟩ cert307 cert308 (by decide +kernel) checked307 checked308
/-- The coverage subtree at node 304; `checked304` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert304 : Certificate 276 598 1497 := .split ⟨1, of_decide_eq_true rfl⟩ cert305 cert306
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked304 : Certificate.checkMask projection candidates clauses 102885018273785919565237478856797533377334095191204836401241537080369118443255627777 4805457065878668508825776593658196996102891935311357252918842496937420053922024 cert304 = true := by
  exact Certificate.checkMask_split projection candidates clauses 102885018273785919565237478856797533377334095191204836401241537080369118443255627777 4805457065878668508825776593658196996102891935311357252918842496937420053922024 102885018273785919565237478856797533377334095191204836401241537080369118443255627779 4805457065878668508825776593658196996102891935311357252918842496937420053922026 ⟨1, of_decide_eq_true rfl⟩ cert305 cert306 (by decide +kernel) checked305 checked306
/-- The coverage subtree at node 323; `checked323` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert323 : Certificate 276 598 1497 := (.reject ⟨1099, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked323 : Certificate.checkMask projection candidates clauses 102885018273785919565237478856797533377334095191204836411145057394652160642448621569 4805457065878668508825776593658196996102891935311347349398528213895220860928232 cert323 = true := by
  decide +kernel
/-- The coverage subtree at node 303; `checked303` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert303 : Certificate 276 598 1497 := .split ⟨93, of_decide_eq_true rfl⟩ cert304 cert323
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked303 : Certificate.checkMask projection candidates clauses 102885018273785919565237478856797533377334095191204836401241537080369118443255627777 4805457065878668508825776593658196996102891935311347349398528213895220860928232 cert303 = true := by
  exact Certificate.checkMask_split projection candidates clauses 102885018273785919565237478856797533377334095191204836401241537080369118443255627777 4805457065878668508825776593658196996102891935311347349398528213895220860928232 102885018273785919565237478856797533377334095191204836411145057394652160642448621569 4805457065878668508825776593658196996102891935311357252918842496937420053922024 ⟨93, of_decide_eq_true rfl⟩ cert304 cert323 (by decide +kernel) checked304 checked323
/-- The coverage subtree at node 324; `checked324` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert324 : Certificate 276 598 1497 := (.reject ⟨742, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked324 : Certificate.checkMask projection candidates clauses 102885018273785919565237478856797533377334095191204836401260879893482952510050926593 4805457065878668508825776593658196996102891935311347330055715100061154065629416 cert324 = true := by
  decide +kernel
/-- The coverage subtree at node 302; `checked302` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert302 : Certificate 276 598 1497 := .split ⟨84, of_decide_eq_true rfl⟩ cert303 cert324
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked302 : Certificate.checkMask projection candidates clauses 102885018273785919565237478856797533377334095191204836401241537080369118443255627777 4805457065878668508825776593658196996102891935311347330055715100061154065629416 cert302 = true := by
  exact Certificate.checkMask_split projection candidates clauses 102885018273785919565237478856797533377334095191204836401241537080369118443255627777 4805457065878668508825776593658196996102891935311347330055715100061154065629416 102885018273785919565237478856797533377334095191204836401260879893482952510050926593 4805457065878668508825776593658196996102891935311347349398528213895220860928232 ⟨84, of_decide_eq_true rfl⟩ cert303 cert324 (by decide +kernel) checked303 checked324
/-- The coverage subtree at node 300; `checked300` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert300 : Certificate 276 598 1497 := .split ⟨251, of_decide_eq_true rfl⟩ cert301 cert302
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked300 : Certificate.checkMask projection candidates clauses 102885014655283130899106371870204251855836974776517815599973910847319618195970326529 4805457065878668508825776593658196996102891935311347330055715100061154065629416 cert300 = true := by
  exact Certificate.checkMask_split projection candidates clauses 102885014655283130899106371870204251855836974776517815599973910847319618195970326529 4805457065878668508825776593658196996102891935311347330055715100061154065629416 102885018273785919565237478856797533377334095191204836401241537080369118443255627777 4809075568667334639932763186939718493223306622332148597681948149561401350930664 ⟨251, of_decide_eq_true rfl⟩ cert301 cert302 (by decide +kernel) checked301 checked302
/-- The coverage subtree at node 298; `checked298` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert298 : Certificate 276 598 1497 := .split ⟨189, of_decide_eq_true rfl⟩ cert299 cert300
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked298 : Certificate.checkMask projection candidates clauses 102885014655283130899106371085566534932501879297044137699015608834525187637966012417 4805457065878668508825776593658196996102891935311347330055715100061154065629416 cert298 = true := by
  exact Certificate.checkMask_split projection candidates clauses 102885014655283130899106371085566534932501879297044137699015608834525187637966012417 4805457065878668508825776593658196996102891935311347330055715100061154065629416 102885014655283130899106371870204251855836974776517815599973910847319618195970326529 4805457065878668508826561231375120331198371408989248288357727894491712069943528 ⟨189, of_decide_eq_true rfl⟩ cert299 cert300 (by decide +kernel) checked299 checked300
/-- The coverage subtree at node 296; `checked296` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert296 : Certificate 276 598 1497 := .split ⟨107, of_decide_eq_true rfl⟩ cert297 cert298
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked296 : Certificate.checkMask projection candidates clauses 102885014655283130899106371085566534932501879297043975439738779621161796059955724289 4805457065878668508825776593658196996102891935311347330055715100061154065629416 cert296 = true := by
  exact Certificate.checkMask_split projection candidates clauses 102885014655283130899106371085566534932501879297043975439738779621161796059955724289 4805457065878668508825776593658196996102891935311347330055715100061154065629416 102885014655283130899106371085566534932501879297044137699015608834525187637966012417 4805457065878668508825776593658196996102891935473606606884928463452732075917544 ⟨107, of_decide_eq_true rfl⟩ cert297 cert298 (by decide +kernel) checked297 checked298
/-- The coverage subtree at node 294; `checked294` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert294 : Certificate 276 598 1497 := .split ⟨223, of_decide_eq_true rfl⟩ cert295 cert296
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked294 : Certificate.checkMask projection candidates clauses 102885014655283117419133037510246637598994335787228638621166568350875555508150599681 4805457065878668508825776593658196996102891935311347330055715100061154065629416 cert294 = true := by
  exact Certificate.checkMask_split projection candidates clauses 102885014655283117419133037510246637598994335787228638621166568350875555508150599681 4805457065878668508825776593658196996102891935311347330055715100061154065629416 102885014655283130899106371085566534932501879297043975439738779621161796059955724289 4805457065892148482159351913555530503646401750648165902266985386301705870754024 ⟨223, of_decide_eq_true rfl⟩ cert295 cert296 (by decide +kernel) checked295 checked296
/-- The coverage subtree at node 292; `checked292` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert292 : Certificate 276 598 1497 := .split ⟨250, of_decide_eq_true rfl⟩ cert293 cert294
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked292 : Certificate.checkMask projection candidates clauses 102885012846031723086067484016949996838245775579885128220532755234350805384507949057 4805457065878668508825776593658196996102891935311347330055715100061154065629416 cert292 = true := by
  exact Certificate.checkMask_split projection candidates clauses 102885012846031723086067484016949996838245775579885128220532755234350805384507949057 4805457065878668508825776593658196996102891935311347330055715100061154065629416 102885014655283117419133037510246637598994335787228638621166568350875555508150599681 4807266317273001574379269890298957744663099278821747963868831624811277708280040 ⟨250, of_decide_eq_true rfl⟩ cert293 cert294 (by decide +kernel) checked293 checked294
/-- The coverage subtree at node 290; `checked290` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert290 : Certificate 276 598 1497 := .split ⟨252, of_decide_eq_true rfl⟩ cert291 cert292
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked290 : Certificate.checkMask projection candidates clauses 102885005609026145753805270043763433795251534750511086617997502768251804889937346561 4805457065878668508825776593658196996102891935311347330055715100061154065629416 cert290 = true := by
  exact Certificate.checkMask_split projection candidates clauses 102885005609026145753805270043763433795251534750511086617997502768251804889937346561 4805457065878668508825776593658196996102891935311347330055715100061154065629416 102885012846031723086067484016949996838245775579885128220532755234350805384507949057 4812694071456000771039749780221239990343721309352949865308181199061648636231912 ⟨252, of_decide_eq_true rfl⟩ cert291 cert292 (by decide +kernel) checked291 checked292
/-- The coverage subtree at node 288; `checked288` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert288 : Certificate 276 598 1497 := .split ⟨38, of_decide_eq_true rfl⟩ cert289 cert290
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked288 : Certificate.checkMask projection candidates clauses 102885005609026145753805270043763433795251534750511086617997502768251804615059439617 4805457065878668508825776593658196996102891935311347330055715100061154065629416 cert288 = true := by
  exact Certificate.checkMask_split projection candidates clauses 102885005609026145753805270043763433795251534750511086617997502768251804615059439617 4805457065878668508825776593658196996102891935311347330055715100061154065629416 102885005609026145753805270043763433795251534750511086617997502768251804889937346561 4805457065878668508825776593658196996102891935311347330055715100061428943536360 ⟨38, of_decide_eq_true rfl⟩ cert289 cert290 (by decide +kernel) checked289 checked290
/-- The coverage subtree at node 286; `checked286` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert286 : Certificate 276 598 1497 := .split ⟨237, of_decide_eq_true rfl⟩ cert287 cert288
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked286 : Certificate.checkMask projection candidates clauses 102885005608805289870707972002565521607658669936032651130888050398486603839897862145 4805457065878668508825776593658196996102891935311347330055715100061154065629416 cert286 = true := by
  exact Certificate.checkMask_split projection candidates clauses 102885005608805289870707972002565521607658669936032651130888050398486603839897862145 4805457065878668508825776593658196996102891935311347330055715100061154065629416 102885005609026145753805270043763433795251534750511086617997502768251804615059439617 4805457286734551606123817791570384588967706413746834439508084865261929227206888 ⟨237, of_decide_eq_true rfl⟩ cert287 cert288 (by decide +kernel) checked287 checked288
/-- The coverage subtree at node 284; `checked284` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert284 : Certificate 276 598 1497 := .split ⟨258, of_decide_eq_true rfl⟩ cert285 cert286
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked284 : Certificate.checkMask projection candidates clauses 102884542440448340605926277718625486856027256856093988568631892568150572187379302401 4805457065878668508825776593658196996102891935311347330055715100061154065629416 cert284 = true := by
  exact Certificate.checkMask_split projection candidates clauses 102884542440448340605926277718625486856027256856093988568631892568150572187379302401 4805457065878668508825776593658196996102891935311347330055715100061154065629416 102885005608805289870707972002565521607658669936032651130888050398486603839897862145 5268625422827933290520060533692948627515971873973909586213545436092806584189160 ⟨258, of_decide_eq_true rfl⟩ cert285 cert286 (by decide +kernel) checked285 checked286
/-- The coverage subtree at node 282; `checked282` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert282 : Certificate 276 598 1497 := .split ⟨265, of_decide_eq_true rfl⟩ cert283 cert284
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked282 : Certificate.checkMask projection candidates clauses 102825256890758834713869409374301038647206382623945180599843690285138520665003655169 4805457065878668508825776593658196996102891935311347330055715100061154065629416 cert282 = true := by
  exact Certificate.checkMask_split projection candidates clauses 102825256890758834713869409374301038647206382623945180599843690285138520665003655169 4805457065878668508825776593658196996102891935311347330055715100061154065629416 102884542440448340605926277718625486856027256856093988568631892568150572187379302401 64091006755384560565694120918106405816977124084119316118257998112112676441276648 ⟨265, of_decide_eq_true rfl⟩ cert283 cert284 (by decide +kernel) checked283 checked284
/-- The coverage subtree at node 280; `checked280` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert280 : Certificate 276 598 1497 := .split ⟨88, of_decide_eq_true rfl⟩ cert281 cert282
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked280 : Certificate.checkMask projection candidates clauses 102825256890758834713869409374301038647206382623945180599534205275317175596278874113 4805457065878668508825776593658196996102891935311347330055715100061154065629416 cert280 = true := by
  exact Certificate.checkMask_split projection candidates clauses 102825256890758834713869409374301038647206382623945180599534205275317175596278874113 4805457065878668508825776593658196996102891935311347330055715100061154065629416 102825256890758834713869409374301038647206382623945180599843690285138520665003655169 4805457065878668508825776593658196996102891935311347639540724921406222790410472 ⟨88, of_decide_eq_true rfl⟩ cert281 cert282 (by decide +kernel) checked281 checked282
/-- The coverage subtree at node 278; `checked278` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert278 : Certificate 276 598 1497 := .split ⟨75, of_decide_eq_true rfl⟩ cert279 cert280
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked278 : Certificate.checkMask projection candidates clauses 102825256890758834713869409374301038647206382623945180599534167496385312639117164545 4805457065878668508825776593658196996102891935311347330055715100061154065629416 cert278 = true := by
  exact Certificate.checkMask_split projection candidates clauses 102825256890758834713869409374301038647206382623945180599534167496385312639117164545 4805457065878668508825776593658196996102891935311347330055715100061154065629416 102825256890758834713869409374301038647206382623945180599534205275317175596278874113 4805457065878668508825776593658196996102891935311347330093494031924111227338984 ⟨75, of_decide_eq_true rfl⟩ cert279 cert280 (by decide +kernel) checked279 checked280
/-- The coverage subtree at node 276; `checked276` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert276 : Certificate 276 598 1497 := .split ⟨55, of_decide_eq_true rfl⟩ cert277 cert278
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked276 : Certificate.checkMask projection candidates clauses 102825256890758834713869409374301038647206382623945180599534167496349283842098200577 4805457065878668508825776593658196996102891935311347330055715100061154065629416 cert276 = true := by
  exact Certificate.checkMask_split projection candidates clauses 102825256890758834713869409374301038647206382623945180599534167496349283842098200577 4805457065878668508825776593658196996102891935311347330055715100061154065629416 102825256890758834713869409374301038647206382623945180599534167496385312639117164545 4805457065878668508825776593658196996102891935311347330055715136089951084593384 ⟨55, of_decide_eq_true rfl⟩ cert277 cert278 (by decide +kernel) checked277 checked278
/-- The coverage subtree at node 325; `checked325` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert325 : Certificate 276 598 1497 := (.reject ⟨662, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked325 : Certificate.checkMask projection candidates clauses 102825256890758834713869409374301038647211957810244813255319551425917445932474695681 4805457065878668508825776593658196990527705635678691544671785531899063689134312 cert325 = true := by
  decide +kernel
/-- The coverage subtree at node 275; `checked275` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert275 : Certificate 276 598 1497 := .split ⟨142, of_decide_eq_true rfl⟩ cert276 cert325
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked275 : Certificate.checkMask projection candidates clauses 102825256890758834713869409374301038647206382623945180599534167496349283842098200577 4805457065878668508825776593658196990527705635678691544671785531899063689134312 cert275 = true := by
  exact Certificate.checkMask_split projection candidates clauses 102825256890758834713869409374301038647206382623945180599534167496349283842098200577 4805457065878668508825776593658196990527705635678691544671785531899063689134312 102825256890758834713869409374301038647211957810244813255319551425917445932474695681 4805457065878668508825776593658196996102891935311347330055715100061154065629416 ⟨142, of_decide_eq_true rfl⟩ cert276 cert325 (by decide +kernel) checked276 checked325
/-- The coverage subtree at node 326; `checked326` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert326 : Certificate 276 598 1497 := (.reject ⟨693, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked326 : Certificate.checkMask projection candidates clauses 102825256890758834713869409374301039012581791956670910150455375675420038756081336321 4805457065878668508825776593657831615118372909949140623463606461144149705998568 cert326 = true := by
  decide +kernel
/-- The coverage subtree at node 274; `checked274` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert274 : Certificate 276 598 1497 := .split ⟨158, of_decide_eq_true rfl⟩ cert275 cert326
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked274 : Certificate.checkMask projection candidates clauses 102825256890758834713869409374301038647206382623945180599534167496349283842098200577 4805457065878668508825776593657831615118372909949140623463606461144149705998568 cert274 = true := by
  exact Certificate.checkMask_split projection candidates clauses 102825256890758834713869409374301038647206382623945180599534167496349283842098200577 4805457065878668508825776593657831615118372909949140623463606461144149705998568 102825256890758834713869409374301039012581791956670910150455375675420038756081336321 4805457065878668508825776593658196990527705635678691544671785531899063689134312 ⟨158, of_decide_eq_true rfl⟩ cert275 cert326 (by decide +kernel) checked275 checked326
/-- The coverage subtree at node 327; `checked327` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert327 : Certificate 276 598 1497 := (.reject ⟨668, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked327 : Certificate.checkMask projection candidates clauses 102825256890758834713869409374301038647228683369143711222675703214621932203604180993 4805457065878668508825776593657831592817627711418517481927888188495788200018152 cert327 = true := by
  decide +kernel
/-- The coverage subtree at node 273; `checked273` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert273 : Certificate 276 598 1497 := .split ⟨144, of_decide_eq_true rfl⟩ cert274 cert327
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked273 : Certificate.checkMask projection candidates clauses 102825256890758834713869409374301038647206382623945180599534167496349283842098200577 4805457065878668508825776593657831592817627711418517481927888188495788200018152 cert273 = true := by
  exact Certificate.checkMask_split projection candidates clauses 102825256890758834713869409374301038647206382623945180599534167496349283842098200577 4805457065878668508825776593657831592817627711418517481927888188495788200018152 102825256890758834713869409374301038647228683369143711222675703214621932203604180993 4805457065878668508825776593657831615118372909949140623463606461144149705998568 ⟨144, of_decide_eq_true rfl⟩ cert274 cert327 (by decide +kernel) checked274 checked327
/-- The coverage subtree at node 328; `checked328` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert328 : Certificate 276 598 1497 := (.reject ⟨643, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked328 : Certificate.checkMask projection candidates clauses 102825256890758834713869409374301038647207079522232634681507340487545304103395262465 4805457065878668508825776593657831592120729423964435508754896992475526902956264 cert328 = true := by
  decide +kernel
/-- The coverage subtree at node 272; `checked272` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert272 : Certificate 276 598 1497 := .split ⟨139, of_decide_eq_true rfl⟩ cert273 cert328
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked272 : Certificate.checkMask projection candidates clauses 102825256890758834713869409374301038647206382623945180599534167496349283842098200577 4805457065878668508825776593657831592120729423964435508754896992475526902956264 cert272 = true := by
  exact Certificate.checkMask_split projection candidates clauses 102825256890758834713869409374301038647206382623945180599534167496349283842098200577 4805457065878668508825776593657831592120729423964435508754896992475526902956264 102825256890758834713869409374301038647207079522232634681507340487545304103395262465 4805457065878668508825776593657831592817627711418517481927888188495788200018152 ⟨139, of_decide_eq_true rfl⟩ cert273 cert328 (by decide +kernel) checked273 checked328
/-- The coverage subtree at node 329; `checked329` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert329 : Certificate 276 598 1497 := (.reject ⟨619, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked329 : Certificate.checkMask projection candidates clauses 102825256890758834713869409374301038647206404402016663539595829152324159475263733761 4805457065878668508825776593657831592098951352481495447093241017599893737423080 cert329 = true := by
  decide +kernel
/-- The coverage subtree at node 271; `checked271` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert271 : Certificate 276 598 1497 := .split ⟨134, of_decide_eq_true rfl⟩ cert272 cert329
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked271 : Certificate.checkMask projection candidates clauses 102825256890758834713869409374301038647206382623945180599534167496349283842098200577 4805457065878668508825776593657831592098951352481495447093241017599893737423080 cert271 = true := by
  exact Certificate.checkMask_split projection candidates clauses 102825256890758834713869409374301038647206382623945180599534167496349283842098200577 4805457065878668508825776593657831592098951352481495447093241017599893737423080 102825256890758834713869409374301038647206404402016663539595829152324159475263733761 4805457065878668508825776593657831592120729423964435508754896992475526902956264 ⟨134, of_decide_eq_true rfl⟩ cert272 cert329 (by decide +kernel) checked272 checked329
/-- The coverage subtree at node 330; `checked330` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert330 : Certificate 276 598 1497 := (.reject ⟨687, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked330 : Certificate.checkMask projection candidates clauses 102825256890758834713869409374301038692878308790535896793399318518733128206346092545 4805457065878668508825776593657785920172784761765301581942218633755529489531112 cert330 = true := by
  decide +kernel
/-- The coverage subtree at node 270; `checked270` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert270 : Certificate 276 598 1497 := .split ⟨155, of_decide_eq_true rfl⟩ cert271 cert330
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked270 : Certificate.checkMask projection candidates clauses 102825256890758834713869409374301038647206382623945180599534167496349283842098200577 4805457065878668508825776593657785920172784761765301581942218633755529489531112 cert270 = true := by
  exact Certificate.checkMask_split projection candidates clauses 102825256890758834713869409374301038647206382623945180599534167496349283842098200577 4805457065878668508825776593657785920172784761765301581942218633755529489531112 102825256890758834713869409374301038692878308790535896793399318518733128206346092545 4805457065878668508825776593657831592098951352481495447093241017599893737423080 ⟨155, of_decide_eq_true rfl⟩ cert271 cert330 (by decide +kernel) checked271 checked330
/-- The coverage subtree at node 331; `checked331` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert331 : Certificate 276 598 1497 := (.reject ⟨657, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked331 : Certificate.checkMask projection candidates clauses 102825256890758834713869409374301038647209170217094996927426859461133364887286448129 4805457065878668508825776593657785917385191611948973689250253849674484301283560 cert331 = true := by
  decide +kernel
/-- The coverage subtree at node 269; `checked269` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert269 : Certificate 276 598 1497 := .split ⟨141, of_decide_eq_true rfl⟩ cert270 cert331
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked269 : Certificate.checkMask projection candidates clauses 102825256890758834713869409374301038647206382623945180599534167496349283842098200577 4805457065878668508825776593657785917385191611948973689250253849674484301283560 cert269 = true := by
  exact Certificate.checkMask_split projection candidates clauses 102825256890758834713869409374301038647206382623945180599534167496349283842098200577 4805457065878668508825776593657785917385191611948973689250253849674484301283560 102825256890758834713869409374301038647209170217094996927426859461133364887286448129 4805457065878668508825776593657785920172784761765301581942218633755529489531112 ⟨141, of_decide_eq_true rfl⟩ cert270 cert331 (by decide +kernel) checked270 checked331
/-- The coverage subtree at node 235; `checked235` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert235 : Certificate 276 598 1497 := .split ⟨272, of_decide_eq_true rfl⟩ cert236 cert269
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked235 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4805457065878668508825776593657785917385191611948973689250253849674484301283560 cert235 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4805457065878668508825776593657785917385191611948973689250253849674484301283560 102825256890758834713869409374301038647206382623945180599534167496349283842098200577 7593355817322632851787973850123028514989286906659368978579142479392269348384129256 ⟨272, of_decide_eq_true rfl⟩ cert236 cert269 (by decide +kernel) checked236 checked269
/-- The coverage subtree at node 332; `checked332` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert332 : Certificate 276 598 1497 := (.reject ⟨967, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked332 : Certificate.checkMask projection candidates clauses 95236706530502082215586927997686655084822923847624677696965801679592469046990995457 4805457065876983512159079678670619228942252885031871367723845063894415325642984 cert332 = true := by
  decide +kernel
/-- The coverage subtree at node 234; `checked234` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert234 : Certificate 276 598 1497 := .split ⟨220, of_decide_eq_true rfl⟩ cert235 cert332
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked234 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4805457065876983512159079678670619228942252885031871367723845063894415325642984 cert234 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4805457065876983512159079678670619228942252885031871367723845063894415325642984 95236706530502082215586927997686655084822923847624677696965801679592469046990995457 4805457065878668508825776593657785917385191611948973689250253849674484301283560 ⟨220, of_decide_eq_true rfl⟩ cert235 cert332 (by decide +kernel) checked235 checked332
/-- The coverage subtree at node 333; `checked333` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert333 : Certificate 276 598 1497 := (.reject ⟨11, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked333 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354913 4805457065876983512159079678670619228942252885031871367723845063894415325642952 cert333 = true := by
  decide +kernel
/-- The coverage subtree at node 233; `checked233` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert233 : Certificate 276 598 1497 := .split ⟨5, of_decide_eq_true rfl⟩ cert234 cert333
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked233 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4805457065876983512159079678670619228942252885031871367723845063894415325642952 cert233 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4805457065876983512159079678670619228942252885031871367723845063894415325642952 95236706530502080530590261300771667918134480908897760594644275270806688978015354913 4805457065876983512159079678670619228942252885031871367723845063894415325642984 ⟨5, of_decide_eq_true rfl⟩ cert234 cert333 (by decide +kernel) checked234 checked333
/-- The coverage subtree at node 334; `checked334` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert334 : Certificate 276 598 1497 := (.reject ⟨962, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked334 : Certificate.checkMask projection candidates clauses 95236706530502080741214844637886041313970536276238625232434466071904911486637309953 4805457065876772887575742564297223392886885544167233577533043965671906703687880 cert334 = true := by
  decide +kernel
/-- The coverage subtree at node 232; `checked232` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert232 : Certificate 276 598 1497 := .split ⟨217, of_decide_eq_true rfl⟩ cert233 cert334
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked232 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4805457065876772887575742564297223392886885544167233577533043965671906703687880 cert232 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4805457065876772887575742564297223392886885544167233577533043965671906703687880 95236706530502080741214844637886041313970536276238625232434466071904911486637309953 4805457065876983512159079678670619228942252885031871367723845063894415325642952 ⟨217, of_decide_eq_true rfl⟩ cert233 cert334 (by decide +kernel) checked233 checked334
/-- The coverage subtree at node 335; `checked335` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert335 : Certificate 276 598 1497 := (.reject ⟨916, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked335 : Certificate.checkMask projection candidates clauses 95236706530502080530693105335604243295769166482807595001205696262408787719474642945 4805457065876772784731707731721845758201311634332827016112052363573165244399816 cert335 = true := by
  decide +kernel
/-- The coverage subtree at node 231; `checked231` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert231 : Certificate 276 598 1497 := .split ⟨206, of_decide_eq_true rfl⟩ cert232 cert335
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked231 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4805457065876772784731707731721845758201311634332827016112052363573165244399816 cert231 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4805457065876772784731707731721845758201311634332827016112052363573165244399816 95236706530502080530693105335604243295769166482807595001205696262408787719474642945 4805457065876772887575742564297223392886885544167233577533043965671906703687880 ⟨206, of_decide_eq_true rfl⟩ cert232 cert335 (by decide +kernel) checked232 checked335
/-- The coverage subtree at node 336; `checked336` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert336 : Certificate 276 598 1497 := (.reject ⟨301, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked336 : Certificate.checkMask projection candidates clauses 95236706530502080951839427975000414709806591643579489870224656873003133995259265025 4805457065876351535565033502975054086090576952603551435730450167128148000489672 cert336 = true := by
  decide +kernel
/-- The coverage subtree at node 230; `checked230` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert230 : Certificate 276 598 1497 := .split ⟨218, of_decide_eq_true rfl⟩ cert231 cert336
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked230 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4805457065876351535565033502975054086090576952603551435730450167128148000489672 cert230 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4805457065876351535565033502975054086090576952603551435730450167128148000489672 95236706530502080951839427975000414709806591643579489870224656873003133995259265025 4805457065876772784731707731721845758201311634332827016112052363573165244399816 ⟨218, of_decide_eq_true rfl⟩ cert231 cert336 (by decide +kernel) checked231 checked336
/-- The coverage subtree at node 337; `checked337` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert337 : Certificate 276 598 1497 := (.reject ⟨12, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked337 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354945 4805457065876351535565033502975054086090576952603551435730450167128148000489608 cert337 = true := by
  decide +kernel
/-- The coverage subtree at node 229; `checked229` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert229 : Certificate 276 598 1497 := .split ⟨6, of_decide_eq_true rfl⟩ cert230 cert337
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked229 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4805457065876351535565033502975054086090576952603551435730450167128148000489608 cert229 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4805457065876351535565033502975054086090576952603551435730450167128148000489608 95236706530502080530590261300771667918134480908897760594644275270806688978015354945 4805457065876351535565033502975054086090576952603551435730450167128148000489672 ⟨6, of_decide_eq_true rfl⟩ cert230 cert337 (by decide +kernel) checked230 checked337
/-- The coverage subtree at node 338; `checked338` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert338 : Certificate 276 598 1497 := (.reject ⟨272, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked338 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275271383149730318778369 4805457065876351535565033502975054086090576952603551435730449590667395697066120 cert338 = true := by
  decide +kernel
/-- The coverage subtree at node 228; `checked228` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert228 : Certificate 276 598 1497 := .split ⟨59, of_decide_eq_true rfl⟩ cert229 cert338
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked228 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4805457065876351535565033502975054086090576952603551435730449590667395697066120 cert228 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4805457065876351535565033502975054086090576952603551435730449590667395697066120 95236706530502080530590261300771667918134480908897760594644275271383149730318778369 4805457065876351535565033502975054086090576952603551435730450167128148000489608 ⟨59, of_decide_eq_true rfl⟩ cert229 cert338 (by decide +kernel) checked229 checked338
/-- The coverage subtree at node 339; `checked339` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert339 : Certificate 276 598 1497 := (.reject ⟨239, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked339 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270811192577642725377 4805457065876351535565033502975054086090576952603551435730449586163796069695624 cert339 = true := by
  decide +kernel
/-- The coverage subtree at node 227; `checked227` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert227 : Certificate 276 598 1497 := .split ⟨52, of_decide_eq_true rfl⟩ cert228 cert339
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked227 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4805457065876351535565033502975054086090576952603551435730449586163796069695624 cert227 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4805457065876351535565033502975054086090576952603551435730449586163796069695624 95236706530502080530590261300771667918134480908897760594644275270811192577642725377 4805457065876351535565033502975054086090576952603551435730449590667395697066120 ⟨52, of_decide_eq_true rfl⟩ cert228 cert339 (by decide +kernel) checked228 checked339
/-- The coverage subtree at node 340; `checked340` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert340 : Certificate 276 598 1497 := (.reject ⟨276, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked340 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275271959610482622201857 4805457065876351535565033502975054086090576952603551435730448433242291462848648 cert340 = true := by
  decide +kernel
/-- The coverage subtree at node 226; `checked226` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert226 : Certificate 276 598 1497 := .split ⟨60, of_decide_eq_true rfl⟩ cert227 cert340
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked226 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4805457065876351535565033502975054086090576952603551435730448433242291462848648 cert226 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4805457065876351535565033502975054086090576952603551435730448433242291462848648 95236706530502080530590261300771667918134480908897760594644275271959610482622201857 4805457065876351535565033502975054086090576952603551435730449586163796069695624 ⟨60, of_decide_eq_true rfl⟩ cert227 cert340 (by decide +kernel) checked227 checked340
/-- The coverage subtree at node 341; `checked341` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert341 : Certificate 276 598 1497 := (.reject ⟨856, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked341 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908980837344380832512863176919282876417 4805457065876351535565033502975054086090576869526801699173206376754350195327112 cert341 = true := by
  decide +kernel
/-- The coverage subtree at node 225; `checked225` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert225 : Certificate 276 598 1497 := .split ⟨116, of_decide_eq_true rfl⟩ cert226 cert341
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked225 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4805457065876351535565033502975054086090576869526801699173206376754350195327112 cert225 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4805457065876351535565033502975054086090576869526801699173206376754350195327112 95236706530502080530590261300771667918134480908980837344380832512863176919282876417 4805457065876351535565033502975054086090576952603551435730448433242291462848648 ⟨116, of_decide_eq_true rfl⟩ cert226 cert341 (by decide +kernel) checked226 checked341
/-- The coverage subtree at node 342; `checked342` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert342 : Certificate 276 598 1497 := (.reject ⟨820, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked342 : Certificate.checkMask projection candidates clauses 95236706530502080530590261325291596571988702642631313029049222208706514932952989697 4805457065876351535565008983046400231868843135974367294226268476928395257692296 cert342 = true := by
  decide +kernel
/-- The coverage subtree at node 224; `checked224` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert224 : Certificate 276 598 1497 := .split ⟨184, of_decide_eq_true rfl⟩ cert225 cert342
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked224 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4805457065876351535565008983046400231868843135974367294226268476928395257692296 cert224 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4805457065876351535565008983046400231868843135974367294226268476928395257692296 95236706530502080530590261325291596571988702642631313029049222208706514932952989697 4805457065876351535565033502975054086090576869526801699173206376754350195327112 ⟨184, of_decide_eq_true rfl⟩ cert225 cert342 (by decide +kernel) checked225 checked342
/-- The coverage subtree at node 343; `checked343` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert343 : Certificate 276 598 1497 := (.reject ⟨721, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked343 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771854990344059264471290666302862955033204937380855809 4805457065876351535565008982859328022290487562444295635638584250412435892191368 cert343 = true := by
  decide +kernel
/-- The coverage subtree at node 223; `checked223` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert223 : Certificate 276 598 1497 := .split ⟨167, of_decide_eq_true rfl⟩ cert224 cert343
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked223 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4805457065876351535565008982859328022290487562444295635638584250412435892191368 cert223 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4805457065876351535565008982859328022290487562444295635638584250412435892191368 95236706530502080530590261300771854990344059264471290666302862955033204937380855809 4805457065876351535565008983046400231868843135974367294226268476928395257692296 ⟨167, of_decide_eq_true rfl⟩ cert224 cert343 (by decide +kernel) checked224 checked343
/-- The coverage subtree at node 344; `checked344` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert344 : Certificate 276 598 1497 := (.reject ⟨689, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked344 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771668009478333242079192982374577315574377706511138817 4805457065876351535565008982859236678438154381011907905336539482723707396407432 cert344 = true := by
  decide +kernel
/-- The coverage subtree at node 222; `checked222` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert222 : Certificate 276 598 1497 := .split ⟨156, of_decide_eq_true rfl⟩ cert223 cert344
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked222 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4805457065876351535565008982859236678438154381011907905336539482723707396407432 cert222 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4805457065876351535565008982859236678438154381011907905336539482723707396407432 95236706530502080530590261300771668009478333242079192982374577315574377706511138817 4805457065876351535565008982859328022290487562444295635638584250412435892191368 ⟨156, of_decide_eq_true rfl⟩ cert223 cert344 (by decide +kernel) checked223 checked344
/-- The coverage subtree at node 345; `checked345` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert345 : Certificate 276 598 1497 := (.reject ⟨685, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked345 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667929552462450545439643110563026402650069077327873 4805457065876351535565008982859225260456612733332859439048783886762616334434440 cert345 = true := by
  decide +kernel
/-- The coverage subtree at node 221; `checked221` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert221 : Certificate 276 598 1497 := .split ⟨153, of_decide_eq_true rfl⟩ cert222 cert345
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked221 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4805457065876351535565008982859225260456612733332859439048783886762616334434440 cert221 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4805457065876351535565008982859225260456612733332859439048783886762616334434440 95236706530502080530590261300771667929552462450545439643110563026402650069077327873 4805457065876351535565008982859236678438154381011907905336539482723707396407432 ⟨153, of_decide_eq_true rfl⟩ cert222 cert345 (by decide +kernel) checked222 checked345
/-- The coverage subtree at node 346; `checked346` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert346 : Certificate 276 598 1497 := (.reject ⟨683, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked346 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667923843471679721600118877419148604669523546341377 4805457065876351535565008982859219551465841909493335205904906088782070803447944 cert346 = true := by
  decide +kernel
/-- The coverage subtree at node 220; `checked220` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert220 : Certificate 276 598 1497 := .split ⟨152, of_decide_eq_true rfl⟩ cert221 cert346
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked220 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4805457065876351535565008982859219551465841909493335205904906088782070803447944 cert220 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4805457065876351535565008982859219551465841909493335205904906088782070803447944 95236706530502080530590261300771667923843471679721600118877419148604669523546341377 4805457065876351535565008982859225260456612733332859439048783886762616334434440 ⟨152, of_decide_eq_true rfl⟩ cert221 cert346 (by decide +kernel) checked221 checked346
/-- The coverage subtree at node 347; `checked347` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert347 : Certificate 276 598 1497 := (.reject ⟨675, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked347 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918491292832074250564908846763169062762111041537 4805457065876351535565008982859219194653918733003364941333413726408286707761288 cert347 = true := by
  decide +kernel
/-- The coverage subtree at node 219; `checked219` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert219 : Certificate 276 598 1497 := .split ⟨148, of_decide_eq_true rfl⟩ cert220 cert347
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked219 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4805457065876351535565008982859219194653918733003364941333413726408286707761288 cert219 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4805457065876351535565008982859219194653918733003364941333413726408286707761288 95236706530502080530590261300771667918491292832074250564908846763169062762111041537 4805457065876351535565008982859219551465841909493335205904906088782070803447944 ⟨148, of_decide_eq_true rfl⟩ cert220 cert347 (by decide +kernel) checked220 checked347
/-- The coverage subtree at node 348; `checked348` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert348 : Certificate 276 598 1497 := (.reject ⟨681, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked348 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667920988976294309680356760847209705679250780848129 4805457065876351535565008982859216340158533321083602824761474827418013942268040 cert348 = true := by
  decide +kernel
/-- The coverage subtree at node 218; `checked218` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert218 : Certificate 276 598 1497 := .split ⟨151, of_decide_eq_true rfl⟩ cert219 cert348
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked218 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4805457065876351535565008982859216340158533321083602824761474827418013942268040 cert218 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4805457065876351535565008982859216340158533321083602824761474827418013942268040 95236706530502080530590261300771667920988976294309680356760847209705679250780848129 4805457065876351535565008982859219194653918733003364941333413726408286707761288 ⟨151, of_decide_eq_true rfl⟩ cert219 cert348 (by decide +kernel) checked219 checked348
/-- The coverage subtree at node 349; `checked349` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert349 : Certificate 276 598 1497 := (.reject ⟨671, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked349 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918223683889691883087210418143897282424039276545 4805457065876351535565008982859216250955552526961110258618601736824567918346376 cert349 = true := by
  decide +kernel
/-- The coverage subtree at node 217; `checked217` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert217 : Certificate 276 598 1497 := .split ⟨146, of_decide_eq_true rfl⟩ cert218 cert349
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked217 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4805457065876351535565008982859216250955552526961110258618601736824567918346376 cert217 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4805457065876351535565008982859216250955552526961110258618601736824567918346376 95236706530502080530590261300771667918223683889691883087210418143897282424039276545 4805457065876351535565008982859216340158533321083602824761474827418013942268040 ⟨146, of_decide_eq_true rfl⟩ cert218 cert349 (by decide +kernel) checked218 checked349
/-- The coverage subtree at node 350; `checked350` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert350 : Certificate 276 598 1497 := (.reject ⟨670, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked350 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918179082399294821840927346707351985701027315713 4805457065876351535565008982859216206354062129899863975547165191527844906385544 cert350 = true := by
  decide +kernel
/-- The coverage subtree at node 216; `checked216` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert216 : Certificate 276 598 1497 := .split ⟨145, of_decide_eq_true rfl⟩ cert217 cert350
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked216 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4805457065876351535565008982859216206354062129899863975547165191527844906385544 cert216 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4805457065876351535565008982859216206354062129899863975547165191527844906385544 95236706530502080530590261300771667918179082399294821840927346707351985701027315713 4805457065876351535565008982859216250955552526961110258618601736824567918346376 ⟨145, of_decide_eq_true rfl⟩ cert217 cert350 (by decide +kernel) checked217 checked350
/-- The coverage subtree at node 351; `checked351` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert351 : Certificate 276 598 1497 := (.reject ⟨678, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked351 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667919561728601603720475702561240256184114398101505 4805457065876351535565008982859214779106369423939982917261195742032708523638920 cert351 = true := by
  decide +kernel
/-- The coverage subtree at node 215; `checked215` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert215 : Certificate 276 598 1497 := .split ⟨150, of_decide_eq_true rfl⟩ cert216 cert351
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked215 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4805457065876351535565008982859214779106369423939982917261195742032708523638920 cert215 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4805457065876351535565008982859214779106369423939982917261195742032708523638920 95236706530502080530590261300771667919561728601603720475702561240256184114398101505 4805457065876351535565008982859216206354062129899863975547165191527844906385544 ⟨150, of_decide_eq_true rfl⟩ cert216 cert351 (by decide +kernel) checked216 checked351
/-- The coverage subtree at node 352; `checked352` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert352 : Certificate 276 598 1497 := (.reject ⟨493, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked352 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897765665246676183724294964828176385 4805457065876351535565008982859214779106369423934912314860282824426721710817416 cert352 = true := by
  decide +kernel
/-- The coverage subtree at node 214; `checked214` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert214 : Certificate 276 598 1497 := .split ⟨102, of_decide_eq_true rfl⟩ cert215 cert352
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked214 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4805457065876351535565008982859214779106369423934912314860282824426721710817416 cert214 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4805457065876351535565008982859214779106369423934912314860282824426721710817416 95236706530502080530590261300771667918134480908897765665246676183724294964828176385 4805457065876351535565008982859214779106369423939982917261195742032708523638920 ⟨102, of_decide_eq_true rfl⟩ cert215 cert352 (by decide +kernel) checked215 checked352
/-- The coverage subtree at node 353; `checked353` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert353 : Certificate 276 598 1497 := (.reject ⟨344, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked353 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644284715539654717305782273 4805457065876351535565008982859214779106369423934912314850838091460982420390024 cert353 = true := by
  decide +kernel
/-- The coverage subtree at node 213; `checked213` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert213 : Certificate 276 598 1497 := .split ⟨73, of_decide_eq_true rfl⟩ cert214 cert353
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked213 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4805457065876351535565008982859214779106369423934912314850838091460982420390024 cert213 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4805457065876351535565008982859214779106369423934912314850838091460982420390024 95236706530502080530590261300771667918134480908897760594644284715539654717305782273 4805457065876351535565008982859214779106369423934912314860282824426721710817416 ⟨73, of_decide_eq_true rfl⟩ cert214 cert353 (by decide +kernel) checked214 checked353
/-- The coverage subtree at node 354; `checked354` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert354 : Certificate 276 598 1497 := (.reject ⟨298, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked354 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897770735849077096641900951640997889 4805457065876351535565008982859214779106369423924771110049012256249008794747016 cert354 = true := by
  decide +kernel
/-- The coverage subtree at node 212; `checked212` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert212 : Certificate 276 598 1497 := .split ⟨103, of_decide_eq_true rfl⟩ cert213 cert354
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked212 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4805457065876351535565008982859214779106369423924771110049012256249008794747016 cert212 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4805457065876351535565008982859214779106369423924771110049012256249008794747016 95236706530502080530590261300771667918134480908897770735849077096641900951640997889 4805457065876351535565008982859214779106369423934912314850838091460982420390024 ⟨103, of_decide_eq_true rfl⟩ cert213 cert354 (by decide +kernel) checked213 checked354
/-- The coverage subtree at node 355; `checked355` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert355 : Certificate 276 598 1497 := (.reject ⟨98, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked355 : Certificate.checkMask projection candidates clauses 95236706530502080530590261349811525225842924376364865463454169146606340887890624513 4805457065876351535564959943001907070662901956819902300155136456597098919477384 cert355 = true := by
  decide +kernel
/-- The coverage subtree at node 211; `checked211` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert211 : Certificate 276 598 1497 := .split ⟨185, of_decide_eq_true rfl⟩ cert212 cert355
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked211 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4805457065876351535564959943001907070662901956819902300155136456597098919477384 cert211 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4805457065876351535564959943001907070662901956819902300155136456597098919477384 95236706530502080530590261349811525225842924376364865463454169146606340887890624513 4805457065876351535565008982859214779106369423924771110049012256249008794747016 ⟨185, of_decide_eq_true rfl⟩ cert212 cert355 (by decide +kernel) checked212 checked355
/-- The coverage subtree at node 356; `checked356` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert356 : Certificate 276 598 1497 := (.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨47, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨56, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨88, of_decide_eq_true rfl⟩)
(.split ⟨270, of_decide_eq_true rfl⟩
(.reject ⟨133, of_decide_eq_true rfl⟩)
(.split ⟨200, of_decide_eq_true rfl⟩
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨474, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨33, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨32, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨34, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨35, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨475, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨477, of_decide_eq_true rfl⟩)
(.split ⟨193, of_decide_eq_true rfl⟩
(.reject ⟨485, of_decide_eq_true rfl⟩)
(.split ⟨210, of_decide_eq_true rfl⟩
(.reject ⟨486, of_decide_eq_true rfl⟩)
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨840, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨933, of_decide_eq_true rfl⟩)
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨762, of_decide_eq_true rfl⟩)
(.split ⟨224, of_decide_eq_true rfl⟩
(.split ⟨273, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨89, of_decide_eq_true rfl⟩)
(.split ⟨234, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨250, of_decide_eq_true rfl⟩
(.split ⟨189, of_decide_eq_true rfl⟩
(.split ⟨223, of_decide_eq_true rfl⟩
(.split ⟨252, of_decide_eq_true rfl⟩
(.split ⟨229, of_decide_eq_true rfl⟩
(.split ⟨257, of_decide_eq_true rfl⟩
(.split ⟨138, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨185, of_decide_eq_true rfl⟩
(.split ⟨184, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨218, of_decide_eq_true rfl⟩
(.split ⟨217, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨220, of_decide_eq_true rfl⟩
(.split ⟨209, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨764, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨364, of_decide_eq_true rfl⟩)
(.accept ⟨366, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.accept ⟨368, of_decide_eq_true rfl⟩)))
(.reject ⟨534, of_decide_eq_true rfl⟩))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨373, of_decide_eq_true rfl⟩)
(.accept ⟨375, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨382, of_decide_eq_true rfl⟩)
(.accept ⟨384, of_decide_eq_true rfl⟩)))
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.accept ⟨377, of_decide_eq_true rfl⟩)
(.accept ⟨386, of_decide_eq_true rfl⟩))))))
(.reject ⟨282, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨172, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨451, of_decide_eq_true rfl⟩)
(.accept ⟨453, of_decide_eq_true rfl⟩))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨457, of_decide_eq_true rfl⟩)
(.accept ⟨459, of_decide_eq_true rfl⟩))))
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.reject ⟨403, of_decide_eq_true rfl⟩)))))
(.reject ⟨537, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.reject ⟨925, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨172, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.accept ⟨570, of_decide_eq_true rfl⟩)
(.accept ⟨573, of_decide_eq_true rfl⟩))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.accept ⟨576, of_decide_eq_true rfl⟩)
(.accept ⟨579, of_decide_eq_true rfl⟩))))
(.reject ⟨531, of_decide_eq_true rfl⟩))))
(.reject ⟨404, of_decide_eq_true rfl⟩))
(.reject ⟨237, of_decide_eq_true rfl⟩)))
(.reject ⟨967, of_decide_eq_true rfl⟩))
(.reject ⟨11, of_decide_eq_true rfl⟩))
(.reject ⟨962, of_decide_eq_true rfl⟩))
(.reject ⟨301, of_decide_eq_true rfl⟩))
(.reject ⟨12, of_decide_eq_true rfl⟩))
(.reject ⟨272, of_decide_eq_true rfl⟩))
(.reject ⟨239, of_decide_eq_true rfl⟩))
(.reject ⟨276, of_decide_eq_true rfl⟩))
(.reject ⟨856, of_decide_eq_true rfl⟩))
(.reject ⟨820, of_decide_eq_true rfl⟩))
(.split ⟨184, of_decide_eq_true rfl⟩
(.reject ⟨182, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨629, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.reject ⟨526, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨172, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨527, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨534, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨231, of_decide_eq_true rfl⟩
(.reject ⟨613, of_decide_eq_true rfl⟩)
(.split ⟨209, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨218, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨764, of_decide_eq_true rfl⟩)
(.split ⟨217, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨220, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨463, of_decide_eq_true rfl⟩)
(.accept ⟨465, of_decide_eq_true rfl⟩))
(.reject ⟨967, of_decide_eq_true rfl⟩))
(.reject ⟨11, of_decide_eq_true rfl⟩))
(.reject ⟨962, of_decide_eq_true rfl⟩)))
(.reject ⟨301, of_decide_eq_true rfl⟩))
(.reject ⟨12, of_decide_eq_true rfl⟩))
(.reject ⟨272, of_decide_eq_true rfl⟩))
(.reject ⟨239, of_decide_eq_true rfl⟩))
(.reject ⟨277, of_decide_eq_true rfl⟩))
(.reject ⟨537, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.accept ⟨582, of_decide_eq_true rfl⟩)
(.accept ⟨585, of_decide_eq_true rfl⟩))
(.reject ⟨237, of_decide_eq_true rfl⟩))))))))
(.reject ⟨403, of_decide_eq_true rfl⟩)))))))
(.reject ⟨160, of_decide_eq_true rfl⟩))
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨120, of_decide_eq_true rfl⟩)
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨122, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨159, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨534, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨154, of_decide_eq_true rfl⟩
(.reject ⟨638, of_decide_eq_true rfl⟩)
(.split ⟨209, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨218, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨764, of_decide_eq_true rfl⟩)
(.split ⟨217, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨220, of_decide_eq_true rfl⟩
(.split ⟨185, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.accept ⟨388, of_decide_eq_true rfl⟩)
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.split ⟨184, of_decide_eq_true rfl⟩
(.reject ⟨182, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨629, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.reject ⟨526, of_decide_eq_true rfl⟩)
(.accept ⟨467, of_decide_eq_true rfl⟩)))))
(.reject ⟨967, of_decide_eq_true rfl⟩))
(.reject ⟨11, of_decide_eq_true rfl⟩))
(.reject ⟨962, of_decide_eq_true rfl⟩)))
(.reject ⟨301, of_decide_eq_true rfl⟩))
(.reject ⟨12, of_decide_eq_true rfl⟩))
(.reject ⟨272, of_decide_eq_true rfl⟩))
(.reject ⟨239, of_decide_eq_true rfl⟩))
(.reject ⟨277, of_decide_eq_true rfl⟩))
(.reject ⟨537, of_decide_eq_true rfl⟩))
(.split ⟨118, of_decide_eq_true rfl⟩
(.reject ⟨642, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨535, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.reject ⟨282, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨172, of_decide_eq_true rfl⟩)
(.split ⟨185, of_decide_eq_true rfl⟩
(.reject ⟨531, of_decide_eq_true rfl⟩)
(.accept ⟨587, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨404, of_decide_eq_true rfl⟩))
(.reject ⟨235, of_decide_eq_true rfl⟩))))))
(.reject ⟨1133, of_decide_eq_true rfl⟩))
(.reject ⟨1001, of_decide_eq_true rfl⟩))
(.reject ⟨1112, of_decide_eq_true rfl⟩))
(.reject ⟨989, of_decide_eq_true rfl⟩))
(.reject ⟨129, of_decide_eq_true rfl⟩))
(.reject ⟨751, of_decide_eq_true rfl⟩))
(.reject ⟨609, of_decide_eq_true rfl⟩))
(.reject ⟨176, of_decide_eq_true rfl⟩)))
(.reject ⟨175, of_decide_eq_true rfl⟩))
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨481, of_decide_eq_true rfl⟩)
(.split ⟨141, of_decide_eq_true rfl⟩
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨134, of_decide_eq_true rfl⟩
(.split ⟨139, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨158, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.reject ⟨1164, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨1165, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.reject ⟨347, of_decide_eq_true rfl⟩)
(.split ⟨265, of_decide_eq_true rfl⟩
(.reject ⟨748, of_decide_eq_true rfl⟩)
(.split ⟨258, of_decide_eq_true rfl⟩
(.reject ⟨1166, of_decide_eq_true rfl⟩)
(.split ⟨237, of_decide_eq_true rfl⟩
(.reject ⟨1135, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨1167, of_decide_eq_true rfl⟩)
(.split ⟨252, of_decide_eq_true rfl⟩
(.reject ⟨1170, of_decide_eq_true rfl⟩)
(.split ⟨250, of_decide_eq_true rfl⟩
(.reject ⟨1112, of_decide_eq_true rfl⟩)
(.split ⟨223, of_decide_eq_true rfl⟩
(.reject ⟨185, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.reject ⟨1094, of_decide_eq_true rfl⟩)
(.split ⟨189, of_decide_eq_true rfl⟩
(.reject ⟨1096, of_decide_eq_true rfl⟩)
(.split ⟨251, of_decide_eq_true rfl⟩
(.reject ⟨834, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1100, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1101, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨1102, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.reject ⟨438, of_decide_eq_true rfl⟩)
(.split ⟨205, of_decide_eq_true rfl⟩
(.reject ⟨1103, of_decide_eq_true rfl⟩)
(.split ⟨247, of_decide_eq_true rfl⟩
(.reject ⟨1105, of_decide_eq_true rfl⟩)
(.split ⟨248, of_decide_eq_true rfl⟩
(.reject ⟨1106, of_decide_eq_true rfl⟩)
(.split ⟨253, of_decide_eq_true rfl⟩
(.reject ⟨1107, of_decide_eq_true rfl⟩)
(.split ⟨138, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨185, of_decide_eq_true rfl⟩
(.split ⟨184, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨218, of_decide_eq_true rfl⟩
(.split ⟨217, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨220, of_decide_eq_true rfl⟩
(.split ⟨209, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨764, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨370, of_decide_eq_true rfl⟩)
(.accept ⟨371, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.accept ⟨372, of_decide_eq_true rfl⟩)))
(.reject ⟨534, of_decide_eq_true rfl⟩))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨379, of_decide_eq_true rfl⟩)
(.accept ⟨380, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨390, of_decide_eq_true rfl⟩)
(.accept ⟨391, of_decide_eq_true rfl⟩)))
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.accept ⟨381, of_decide_eq_true rfl⟩)
(.accept ⟨392, of_decide_eq_true rfl⟩))))))
(.reject ⟨282, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨172, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨455, of_decide_eq_true rfl⟩)
(.accept ⟨456, of_decide_eq_true rfl⟩))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨461, of_decide_eq_true rfl⟩)
(.accept ⟨462, of_decide_eq_true rfl⟩))))
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.reject ⟨403, of_decide_eq_true rfl⟩)))))
(.reject ⟨537, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.reject ⟨925, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨172, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.accept ⟨572, of_decide_eq_true rfl⟩)
(.accept ⟨575, of_decide_eq_true rfl⟩))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.accept ⟨578, of_decide_eq_true rfl⟩)
(.accept ⟨581, of_decide_eq_true rfl⟩))))
(.reject ⟨531, of_decide_eq_true rfl⟩))))
(.reject ⟨404, of_decide_eq_true rfl⟩))
(.reject ⟨237, of_decide_eq_true rfl⟩)))
(.reject ⟨967, of_decide_eq_true rfl⟩))
(.reject ⟨11, of_decide_eq_true rfl⟩))
(.reject ⟨962, of_decide_eq_true rfl⟩))
(.reject ⟨301, of_decide_eq_true rfl⟩))
(.reject ⟨12, of_decide_eq_true rfl⟩))
(.reject ⟨272, of_decide_eq_true rfl⟩))
(.reject ⟨239, of_decide_eq_true rfl⟩))
(.reject ⟨276, of_decide_eq_true rfl⟩))
(.reject ⟨856, of_decide_eq_true rfl⟩))
(.reject ⟨820, of_decide_eq_true rfl⟩))
(.split ⟨184, of_decide_eq_true rfl⟩
(.reject ⟨182, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨629, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.reject ⟨526, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨172, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨527, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨534, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨231, of_decide_eq_true rfl⟩
(.reject ⟨613, of_decide_eq_true rfl⟩)
(.split ⟨209, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨218, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨764, of_decide_eq_true rfl⟩)
(.split ⟨217, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨220, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨469, of_decide_eq_true rfl⟩)
(.accept ⟨470, of_decide_eq_true rfl⟩))
(.reject ⟨967, of_decide_eq_true rfl⟩))
(.reject ⟨11, of_decide_eq_true rfl⟩))
(.reject ⟨962, of_decide_eq_true rfl⟩)))
(.reject ⟨301, of_decide_eq_true rfl⟩))
(.reject ⟨12, of_decide_eq_true rfl⟩))
(.reject ⟨272, of_decide_eq_true rfl⟩))
(.reject ⟨239, of_decide_eq_true rfl⟩))
(.reject ⟨277, of_decide_eq_true rfl⟩))
(.reject ⟨537, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.accept ⟨584, of_decide_eq_true rfl⟩)
(.accept ⟨588, of_decide_eq_true rfl⟩))
(.reject ⟨237, of_decide_eq_true rfl⟩))))))))
(.reject ⟨403, of_decide_eq_true rfl⟩)))))))
(.reject ⟨160, of_decide_eq_true rfl⟩))
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨120, of_decide_eq_true rfl⟩)
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨122, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨534, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨154, of_decide_eq_true rfl⟩
(.reject ⟨638, of_decide_eq_true rfl⟩)
(.split ⟨209, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨218, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨764, of_decide_eq_true rfl⟩)
(.split ⟨217, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨220, of_decide_eq_true rfl⟩
(.split ⟨185, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.accept ⟨393, of_decide_eq_true rfl⟩)
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.split ⟨184, of_decide_eq_true rfl⟩
(.reject ⟨182, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨629, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.reject ⟨526, of_decide_eq_true rfl⟩)
(.accept ⟨471, of_decide_eq_true rfl⟩)))))
(.reject ⟨967, of_decide_eq_true rfl⟩))
(.reject ⟨11, of_decide_eq_true rfl⟩))
(.reject ⟨962, of_decide_eq_true rfl⟩)))
(.reject ⟨301, of_decide_eq_true rfl⟩))
(.reject ⟨12, of_decide_eq_true rfl⟩))
(.reject ⟨272, of_decide_eq_true rfl⟩))
(.reject ⟨239, of_decide_eq_true rfl⟩))
(.reject ⟨277, of_decide_eq_true rfl⟩))
(.reject ⟨537, of_decide_eq_true rfl⟩))
(.split ⟨118, of_decide_eq_true rfl⟩
(.reject ⟨642, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨535, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.reject ⟨282, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨172, of_decide_eq_true rfl⟩)
(.split ⟨185, of_decide_eq_true rfl⟩
(.reject ⟨531, of_decide_eq_true rfl⟩)
(.accept ⟨589, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨404, of_decide_eq_true rfl⟩))
(.reject ⟨235, of_decide_eq_true rfl⟩)))))))))))))
(.reject ⟨1099, of_decide_eq_true rfl⟩))
(.reject ⟨742, of_decide_eq_true rfl⟩)))))))))))))))
(.reject ⟨662, of_decide_eq_true rfl⟩))
(.reject ⟨693, of_decide_eq_true rfl⟩))
(.reject ⟨668, of_decide_eq_true rfl⟩))
(.reject ⟨643, of_decide_eq_true rfl⟩))
(.reject ⟨619, of_decide_eq_true rfl⟩))
(.reject ⟨687, of_decide_eq_true rfl⟩))
(.reject ⟨657, of_decide_eq_true rfl⟩))))
(.reject ⟨64, of_decide_eq_true rfl⟩))
(.reject ⟨1171, of_decide_eq_true rfl⟩))
(.reject ⟨991, of_decide_eq_true rfl⟩)))
(.reject ⟨935, of_decide_eq_true rfl⟩)))))))
(.reject ⟨476, of_decide_eq_true rfl⟩))))))))
(.reject ⟨436, of_decide_eq_true rfl⟩))
(.reject ⟨429, of_decide_eq_true rfl⟩))
(.reject ⟨433, of_decide_eq_true rfl⟩))
(.reject ⟨394, of_decide_eq_true rfl⟩))
(.reject ⟨391, of_decide_eq_true rfl⟩))
(.reject ⟨217, of_decide_eq_true rfl⟩))
(.reject ⟨28, of_decide_eq_true rfl⟩))
(.reject ⟨149, of_decide_eq_true rfl⟩))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked356 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760673872437785071026571559305217 4805457065876351535564959943001907070662901956819823071992622192259505375527048 cert356 = true := by
  decide +kernel
/-- The coverage subtree at node 210; `checked210` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert210 : Certificate 276 598 1497 := .split ⟨96, of_decide_eq_true rfl⟩ cert211 cert356
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked210 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4805457065876351535564959943001907070662901956819823071992622192259505375527048 cert210 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4805457065876351535564959943001907070662901956819823071992622192259505375527048 95236706530502080530590261300771667918134480908897760673872437785071026571559305217 4805457065876351535564959943001907070662901956819902300155136456597098919477384 ⟨96, of_decide_eq_true rfl⟩ cert211 cert356 (by decide +kernel) checked211 checked356
/-- The coverage subtree at node 357; `checked357` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert357 : Certificate 276 598 1497 := (.reject ⟨1130, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked357 : Certificate.checkMask projection candidates clauses 95236822322591317846785684871756676606042334178882426235208314728390696891144994817 4689664976639035340141388957993219162809631972154182507953164608251592245887112 cert357 = true := by
  decide +kernel
/-- The coverage subtree at node 209; `checked209` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert209 : Certificate 276 598 1497 := .split ⟨256, of_decide_eq_true rfl⟩ cert210 cert357
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked209 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4689664976639035340141388957993219162809631972154182507953164608251592245887112 cert209 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4689664976639035340141388957993219162809631972154182507953164608251592245887112 95236822322591317846785684871756676606042334178882426235208314728390696891144994817 4805457065876351535564959943001907070662901956819823071992622192259505375527048 ⟨256, of_decide_eq_true rfl⟩ cert210 cert357 (by decide +kernel) checked210 checked357
/-- The coverage subtree at node 358; `checked358` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert358 : Certificate 276 598 1497 := (.reject ⟨1091, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked358 : Certificate.checkMask projection candidates clauses 95236706558771633567044410574104427930021177162137502944654178600752388198697271297 4689636707085998885992115625233207276113378732411832498049834662552371563970696 cert358 = true := by
  decide +kernel
/-- The coverage subtree at node 208; `checked208` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert208 : Certificate 276 598 1497 := .split ⟨244, of_decide_eq_true rfl⟩ cert209 cert358
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked208 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4689636707085998885992115625233207276113378732411832498049834662552371563970696 cert208 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4689636707085998885992115625233207276113378732411832498049834662552371563970696 95236706558771633567044410574104427930021177162137502944654178600752388198697271297 4689664976639035340141388957993219162809631972154182507953164608251592245887112 ⟨244, of_decide_eq_true rfl⟩ cert209 cert358 (by decide +kernel) checked209 checked358
/-- The coverage subtree at node 359; `checked359` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert359 : Certificate 276 598 1497 := (.reject ⟨1088, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked359 : Certificate.checkMask projection candidates clauses 95236706587041186603498559847437187941907873415377245294664081930698087419379187713 4689580167979925977693568959713183502720872252927132478243174771153930200137864 cert359 = true := by
  decide +kernel
/-- The coverage subtree at node 207; `checked207` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert207 : Certificate 276 598 1497 := .split ⟨245, of_decide_eq_true rfl⟩ cert208 cert359
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked207 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4689580167979925977693568959713183502720872252927132478243174771153930200137864 cert207 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4689580167979925977693568959713183502720872252927132478243174771153930200137864 95236706587041186603498559847437187941907873415377245294664081930698087419379187713 4689636707085998885992115625233207276113378732411832498049834662552371563970696 ⟨245, of_decide_eq_true rfl⟩ cert208 cert359 (by decide +kernel) checked208 checked359
/-- The coverage subtree at node 360; `checked360` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert360 : Certificate 276 598 1497 := (.reject ⟨923, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked360 : Certificate.checkMask projection candidates clauses 95236706530502080531001637440101969428673223204537098220889959237215083943852507137 4689580167979925566317429629411672963978576613589506232559208362758964362985608 cert360 = true := by
  decide +kernel
/-- The coverage subtree at node 206; `checked206` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert206 : Certificate 276 598 1497 := .split ⟨208, of_decide_eq_true rfl⟩ cert207 cert360
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked206 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4689580167979925566317429629411672963978576613589506232559208362758964362985608 cert206 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4689580167979925566317429629411672963978576613589506232559208362758964362985608 95236706530502080531001637440101969428673223204537098220889959237215083943852507137 4689580167979925977693568959713183502720872252927132478243174771153930200137864 ⟨208, of_decide_eq_true rfl⟩ cert207 cert360 (by decide +kernel) checked207 checked360
/-- The coverage subtree at node 361; `checked361` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert361 : Certificate 276 598 1497 := (.reject ⟨869, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked361 : Certificate.checkMask projection candidates clauses 95236706530502080530603116805125739840338816605636489895464452894756951320697765889 4689580167979925553461925275339750759642879874860205412381584412496621680574600 cert361 = true := by
  decide +kernel
/-- The coverage subtree at node 205; `checked205` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert205 : Certificate 276 598 1497 := .split ⟨203, of_decide_eq_true rfl⟩ cert206 cert361
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked205 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4689580167979925553461925275339750759642879874860205412381584412496621680574600 cert205 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4689580167979925553461925275339750759642879874860205412381584412496621680574600 95236706530502080530603116805125739840338816605636489895464452894756951320697765889 4689580167979925566317429629411672963978576613589506232559208362758964362985608 ⟨203, of_decide_eq_true rfl⟩ cert206 cert361 (by decide +kernel) checked206 checked361
/-- The coverage subtree at node 362; `checked362` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert362 : Certificate 276 598 1497 := (.reject ⟨867, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked362 : Certificate.checkMask projection candidates clauses 95236706530502080635902552969328854616052508592568192913539370671355800232326332417 4689580167979820241170256718153052841615196204427886517286183863385367369597064 cert362 = true := by
  decide +kernel
/-- The coverage subtree at node 204; `checked204` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert204 : Certificate 276 598 1497 := .split ⟨216, of_decide_eq_true rfl⟩ cert205 cert362
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked204 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4689580167979820241170256718153052841615196204427886517286183863385367369597064 cert204 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4689580167979820241170256718153052841615196204427886517286183863385367369597064 95236706530502080635902552969328854616052508592568192913539370671355800232326332417 4689580167979925553461925275339750759642879874860205412381584412496621680574600 ⟨216, of_decide_eq_true rfl⟩ cert205 cert362 (by decide +kernel) checked205 checked362
/-- The coverage subtree at node 363; `checked363` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert363 : Certificate 276 598 1497 := (.reject ⟨833, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked363 : Certificate.checkMask projection candidates clauses 95236706530502080530590261693090526379802028648634599545123426277203904257017511937 4689580167979820241169864399294591174067456467588936038135177466170088367440008 cert363 = true := by
  decide +kernel
/-- The coverage subtree at node 203; `checked203` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert203 : Certificate 276 598 1497 := .split ⟨188, of_decide_eq_true rfl⟩ cert204 cert363
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked203 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4689580167979820241169864399294591174067456467588936038135177466170088367440008 cert203 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4689580167979820241169864399294591174067456467588936038135177466170088367440008 95236706530502080530590261693090526379802028648634599545123426277203904257017511937 4689580167979820241170256718153052841615196204427886517286183863385367369597064 ⟨188, of_decide_eq_true rfl⟩ cert204 cert363 (by decide +kernel) checked204 checked363
/-- The coverage subtree at node 364; `checked364` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert364 : Certificate 276 598 1497 := (.reject ⟨826, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked364 : Certificate.checkMask projection candidates clauses 95236706530502080530590261398851382533551367843831970332264063022405992797765894145 4689580167979820241169766319579975757180521533379198418347425866866268616900744 cert364 = true := by
  decide +kernel
/-- The coverage subtree at node 202; `checked202` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert202 : Certificate 276 598 1497 := .split ⟨186, of_decide_eq_true rfl⟩ cert203 cert364
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked202 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4689580167979820241169766319579975757180521533379198418347425866866268616900744 cert202 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4689580167979820241169766319579975757180521533379198418347425866866268616900744 95236706530502080530590261398851382533551367843831970332264063022405992797765894145 4689580167979820241169864399294591174067456467588936038135177466170088367440008 ⟨186, of_decide_eq_true rfl⟩ cert203 cert364 (by decide +kernel) checked203 checked364
/-- The coverage subtree at node 365; `checked365` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert365 : Certificate 276 598 1497 := (.reject ⟨415, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked365 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594646693122445918236364767233 4689580167979820241169766319579975757180521533379198415929574227637010267488392 cert365 = true := by
  decide +kernel
/-- The coverage subtree at node 201; `checked201` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert201 : Certificate 276 598 1497 := .split ⟨81, of_decide_eq_true rfl⟩ cert202 cert365
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked201 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4689580167979820241169766319579975757180521533379198415929574227637010267488392 cert201 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4689580167979820241169766319579975757180521533379198415929574227637010267488392 95236706530502080530590261300771667918134480908897760594646693122445918236364767233 4689580167979820241169766319579975757180521533379198418347425866866268616900744 ⟨81, of_decide_eq_true rfl⟩ cert202 cert365 (by decide +kernel) checked202 checked365
/-- The coverage subtree at node 366; `checked366` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert366 : Certificate 276 598 1497 := (.reject ⟨405, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked366 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594645484196626303607190061057 4689580167979820241169766319579975757180521533379198414720648408022381092782216 cert366 = true := by
  decide +kernel
/-- The coverage subtree at node 200; `checked200` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert200 : Certificate 276 598 1497 := .split ⟨80, of_decide_eq_true rfl⟩ cert201 cert366
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked200 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4689580167979820241169766319579975757180521533379198414720648408022381092782216 cert200 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4689580167979820241169766319579975757180521533379198414720648408022381092782216 95236706530502080530590261300771667918134480908897760594645484196626303607190061057 4689580167979820241169766319579975757180521533379198415929574227637010267488392 ⟨80, of_decide_eq_true rfl⟩ cert201 cert366 (by decide +kernel) checked201 checked366
/-- The coverage subtree at node 367; `checked367` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert367 : Certificate 276 598 1497 := (.reject ⟨325, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked367 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644277631989930412837961729 4689580167979820241169766319579975757180521533379198414718287224780946270175368 cert367 = true := by
  decide +kernel
/-- The coverage subtree at node 199; `checked199` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert199 : Certificate 276 598 1497 := .split ⟨71, of_decide_eq_true rfl⟩ cert200 cert367
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked199 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4689580167979820241169766319579975757180521533379198414718287224780946270175368 cert199 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4689580167979820241169766319579975757180521533379198414718287224780946270175368 95236706530502080530590261300771667918134480908897760594644277631989930412837961729 4689580167979820241169766319579975757180521533379198414720648408022381092782216 ⟨71, of_decide_eq_true rfl⟩ cert200 cert367 (by decide +kernel) checked200 checked367
/-- The coverage subtree at node 368; `checked368` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert368 : Certificate 276 598 1497 := (.reject ⟨165, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked368 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806693376061865985 4689580167979820241169766319579975757180521533379198414718287224776548223664264 cert368 = true := by
  decide +kernel
/-- The coverage subtree at node 198; `checked198` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert198 : Certificate 276 598 1497 := .split ⟨42, of_decide_eq_true rfl⟩ cert199 cert368
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked198 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4689580167979820241169766319579975757180521533379198414718287224776548223664264 cert198 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4689580167979820241169766319579975757180521533379198414718287224776548223664264 95236706530502080530590261300771667918134480908897760594644275270806693376061865985 4689580167979820241169766319579975757180521533379198414718287224780946270175368 ⟨42, of_decide_eq_true rfl⟩ cert199 cert368 (by decide +kernel) checked199 checked368
/-- The coverage subtree at node 369; `checked369` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert369 : Certificate 276 598 1497 := (.reject ⟨97, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked369 : Certificate.checkMask projection candidates clauses 95236706530612508472138910321370624011930913316136978338199001455689289365596143617 4689580057551878692520745720623881960748114294161454859992102342176160642875528 cert369 = true := by
  decide +kernel
/-- The coverage subtree at node 197; `checked197` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert197 : Certificate 276 598 1497 := .split ⟨236, of_decide_eq_true rfl⟩ cert198 cert369
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked197 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4689580057551878692520745720623881960748114294161454859992102342176160642875528 cert197 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4689580057551878692520745720623881960748114294161454859992102342176160642875528 95236706530612508472138910321370624011930913316136978338199001455689289365596143617 4689580167979820241169766319579975757180521533379198414718287224776548223664264 ⟨236, of_decide_eq_true rfl⟩ cert198 cert369 (by decide +kernel) checked198 checked369
/-- The coverage subtree at node 370; `checked370` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert370 : Certificate 276 598 1497 := (.split ⟨78, of_decide_eq_true rfl⟩
(.reject ⟨124, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨125, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.reject ⟨395, of_decide_eq_true rfl⟩)
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨172, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨398, of_decide_eq_true rfl⟩)
(.split ⟨200, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨233, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨138, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨56, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨88, of_decide_eq_true rfl⟩)
(.split ⟨270, of_decide_eq_true rfl⟩
(.reject ⟨133, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨209, of_decide_eq_true rfl⟩
(.reject ⟨402, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨193, of_decide_eq_true rfl⟩
(.reject ⟨485, of_decide_eq_true rfl⟩)
(.split ⟨210, of_decide_eq_true rfl⟩
(.reject ⟨486, of_decide_eq_true rfl⟩)
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨708, of_decide_eq_true rfl⟩)
(.split ⟨96, of_decide_eq_true rfl⟩
(.reject ⟨344, of_decide_eq_true rfl⟩)
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨345, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨474, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨33, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨32, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨34, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨35, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨477, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨710, of_decide_eq_true rfl⟩)
(.split ⟨185, of_decide_eq_true rfl⟩
(.reject ⟨531, of_decide_eq_true rfl⟩)
(.split ⟨184, of_decide_eq_true rfl⟩
(.reject ⟨182, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨534, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨629, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨527, of_decide_eq_true rfl⟩)
(.split ⟨231, of_decide_eq_true rfl⟩
(.reject ⟨613, of_decide_eq_true rfl⟩)
(.split ⟨150, of_decide_eq_true rfl⟩
(.reject ⟨711, of_decide_eq_true rfl⟩)
(.split ⟨156, of_decide_eq_true rfl⟩
(.reject ⟨680, of_decide_eq_true rfl⟩)
(.split ⟨188, of_decide_eq_true rfl⟩
(.reject ⟨714, of_decide_eq_true rfl⟩)
(.split ⟨216, of_decide_eq_true rfl⟩
(.reject ⟨716, of_decide_eq_true rfl⟩)
(.split ⟨203, of_decide_eq_true rfl⟩
(.reject ⟨246, of_decide_eq_true rfl⟩)
(.split ⟨236, of_decide_eq_true rfl⟩
(.reject ⟨717, of_decide_eq_true rfl⟩)
(.split ⟨42, of_decide_eq_true rfl⟩
(.reject ⟨720, of_decide_eq_true rfl⟩)
(.split ⟨186, of_decide_eq_true rfl⟩
(.reject ⟨183, of_decide_eq_true rfl⟩)
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨840, of_decide_eq_true rfl⟩)
(.split ⟨167, of_decide_eq_true rfl⟩
(.reject ⟨851, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.reject ⟨903, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨272, of_decide_eq_true rfl⟩)
(.split ⟨217, of_decide_eq_true rfl⟩
(.reject ⟨273, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.reject ⟨277, of_decide_eq_true rfl⟩)
(.split ⟨218, of_decide_eq_true rfl⟩
(.reject ⟨278, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨536, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.reject ⟨849, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.reject ⟨850, of_decide_eq_true rfl⟩)
(.split ⟨5, of_decide_eq_true rfl⟩
(.reject ⟨854, of_decide_eq_true rfl⟩)
(.split ⟨220, of_decide_eq_true rfl⟩
(.reject ⟨855, of_decide_eq_true rfl⟩)
(.split ⟨239, of_decide_eq_true rfl⟩
(.reject ⟨917, of_decide_eq_true rfl⟩)
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨224, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨1016, of_decide_eq_true rfl⟩)
(.split ⟨208, of_decide_eq_true rfl⟩
(.reject ⟨1018, of_decide_eq_true rfl⟩)
(.split ⟨273, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨89, of_decide_eq_true rfl⟩)
(.split ⟨234, of_decide_eq_true rfl⟩
(.split ⟨38, of_decide_eq_true rfl⟩
(.split ⟨250, of_decide_eq_true rfl⟩
(.split ⟨189, of_decide_eq_true rfl⟩
(.split ⟨223, of_decide_eq_true rfl⟩
(.split ⟨252, of_decide_eq_true rfl⟩
(.split ⟨229, of_decide_eq_true rfl⟩
(.split ⟨257, of_decide_eq_true rfl⟩
(.split ⟨256, of_decide_eq_true rfl⟩
(.split ⟨138, of_decide_eq_true rfl⟩
(.accept ⟨590, of_decide_eq_true rfl⟩)
(.accept ⟨592, of_decide_eq_true rfl⟩))
(.reject ⟨1131, of_decide_eq_true rfl⟩))
(.reject ⟨1133, of_decide_eq_true rfl⟩))
(.reject ⟨1001, of_decide_eq_true rfl⟩))
(.reject ⟨1112, of_decide_eq_true rfl⟩))
(.reject ⟨989, of_decide_eq_true rfl⟩))
(.reject ⟨129, of_decide_eq_true rfl⟩))
(.reject ⟨751, of_decide_eq_true rfl⟩))
(.reject ⟨609, of_decide_eq_true rfl⟩))
(.reject ⟨176, of_decide_eq_true rfl⟩)))
(.reject ⟨175, of_decide_eq_true rfl⟩))
(.split ⟨138, of_decide_eq_true rfl⟩
(.reject ⟨147, of_decide_eq_true rfl⟩)
(.accept ⟨594, of_decide_eq_true rfl⟩)))
(.reject ⟨64, of_decide_eq_true rfl⟩))
(.reject ⟨1171, of_decide_eq_true rfl⟩))))
(.reject ⟨991, of_decide_eq_true rfl⟩))
(.reject ⟨935, of_decide_eq_true rfl⟩))))))))))))))))))))))))))))))))))))))))))
(.reject ⟨436, of_decide_eq_true rfl⟩))
(.reject ⟨429, of_decide_eq_true rfl⟩))
(.reject ⟨433, of_decide_eq_true rfl⟩)))
(.reject ⟨217, of_decide_eq_true rfl⟩))))))))
(.reject ⟨401, of_decide_eq_true rfl⟩)))
(.reject ⟨391, of_decide_eq_true rfl⟩)))
(.reject ⟨22, of_decide_eq_true rfl⟩)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked370 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771761454239270086684525630473569112919946957698105345 4689580057551878692520745720530345855958936507396419030698260228918180960125064 cert370 = true := by
  decide +kernel
/-- The coverage subtree at node 196; `checked196` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert196 : Certificate 276 598 1497 := .split ⟨166, of_decide_eq_true rfl⟩ cert197 cert370
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked196 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4689580057551878692520745720530345855958936507396419030698260228918180960125064 cert196 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 4689580057551878692520745720530345855958936507396419030698260228918180960125064 95236706530502080530590261300771761454239270086684525630473569112919946957698105345 4689580057551878692520745720623881960748114294161454859992102342176160642875528 ⟨166, of_decide_eq_true rfl⟩ cert197 cert370 (by decide +kernel) checked197 checked370
/-- The coverage subtree at node 371; `checked371` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert371 : Certificate 276 598 1497 := (.reject ⟨1141, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked371 : Certificate.checkMask projection candidates clauses 95240411877357674648843815572291945931185785548407061092693537913494942198163832833 984233201957760438966474200252332804654296998095920981435617540664960811647112 cert371 = true := by
  decide +kernel
/-- The coverage subtree at node 195; `checked195` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert195 : Certificate 276 598 1497 := .split ⟨261, of_decide_eq_true rfl⟩ cert196 cert371
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked195 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 984233201957760438966474200252332804654296998095920981435617540664960811647112 cert195 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 984233201957760438966474200252332804654296998095920981435617540664960811647112 95240411877357674648843815572291945931185785548407061092693537913494942198163832833 4689580057551878692520745720530345855958936507396419030698260228918180960125064 ⟨261, of_decide_eq_true rfl⟩ cert196 cert371 (by decide +kernel) checked196 checked371
/-- The coverage subtree at node 372; `checked372` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert372 : Certificate 276 598 1497 := (.reject ⟨743, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked372 : Certificate.checkMask projection candidates clauses 95237632867215979060153649868651737421397307068775085719156590931478752283052474369 57896488059230875577906320182829541828137120770796469119956868601655774527624 cert372 = true := by
  decide +kernel
/-- The coverage subtree at node 194; `checked194` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert194 : Certificate 276 598 1497 := .split ⟨259, of_decide_eq_true rfl⟩ cert195 cert372
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked194 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 57896488059230875577906320182829541828137120770796469119956868601655774527624 cert194 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 57896488059230875577906320182829541828137120770796469119956868601655774527624 95237632867215979060153649868651737421397307068775085719156590931478752283052474369 984233201957760438966474200252332804654296998095920981435617540664960811647112 ⟨259, of_decide_eq_true rfl⟩ cert195 cert372 (by decide +kernel) checked195 checked372
/-- The coverage subtree at node 373; `checked373` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert373 : Certificate 276 598 1497 := (.reject ⟨969, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked373 : Certificate.checkMask projection candidates clauses 95236706530502083900583594694601642251511366786351594799287328088378249115966636033 57896488055860882244512490208496164942259666936591826067139297041517823246472 cert373 = true := by
  decide +kernel
/-- The coverage subtree at node 193; `checked193` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert193 : Certificate 276 598 1497 := .split ⟨221, of_decide_eq_true rfl⟩ cert194 cert373
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked193 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 57896488055860882244512490208496164942259666936591826067139297041517823246472 cert193 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 57896488055860882244512490208496164942259666936591826067139297041517823246472 95236706530502083900583594694601642251511366786351594799287328088378249115966636033 57896488059230875577906320182829541828137120770796469119956868601655774527624 ⟨221, of_decide_eq_true rfl⟩ cert194 cert373 (by decide +kernel) checked194 checked373
/-- The coverage subtree at node 374; `checked374` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert374 : Certificate 276 598 1497 := (.reject ⟨842, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked374 : Certificate.checkMask projection candidates clauses 95236706530502080530590286409178609464857536252055453425309939680228466834153406465 57896488055860882219404083266949441886916509243761160402729875263661685194888 cert374 = true := by
  decide +kernel
/-- The coverage subtree at node 192; `checked192` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert192 : Certificate 276 598 1497 := .split ⟨194, of_decide_eq_true rfl⟩ cert193 cert374
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked192 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 57896488055860882219404083266949441886916509243761160402729875263661685194888 cert192 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 57896488055860882219404083266949441886916509243761160402729875263661685194888 95236706530502080530590286409178609464857536252055453425309939680228466834153406465 57896488055860882244512490208496164942259666936591826067139297041517823246472 ⟨194, of_decide_eq_true rfl⟩ cert193 cert374 (by decide +kernel) checked193 checked374
/-- The coverage subtree at node 375; `checked375` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert375 : Certificate 276 598 1497 := (.reject ⟨423, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked375 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594649110974085147494714179585 57896488055860882219404083266949441886916509243761155567026596805144986370184 cert375 = true := by
  decide +kernel
/-- The coverage subtree at node 191; `checked191` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert191 : Certificate 276 598 1497 := .split ⟨82, of_decide_eq_true rfl⟩ cert192 cert375
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked191 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 57896488055860882219404083266949441886916509243761155567026596805144986370184 cert191 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 57896488055860882219404083266949441886916509243761155567026596805144986370184 95236706530502080530590261300771667918134480908897760594649110974085147494714179585 57896488055860882219404083266949441886916509243761160402729875263661685194888 ⟨82, of_decide_eq_true rfl⟩ cert192 cert375 (by decide +kernel) checked192 checked375
/-- The coverage subtree at node 376; `checked376` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert376 : Certificate 276 598 1497 := (.reject ⟨43, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked376 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015387649 57896488055860882219404083266949441886916509243761155567026596805144986337416 cert376 = true := by
  decide +kernel
/-- The coverage subtree at node 190; `checked190` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert190 : Certificate 276 598 1497 := .split ⟨15, of_decide_eq_true rfl⟩ cert191 cert376
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked190 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 57896488055860882219404083266949441886916509243761155567026596805144986337416 cert190 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 57896488055860882219404083266949441886916509243761155567026596805144986337416 95236706530502080530590261300771667918134480908897760594644275270806688978015387649 57896488055860882219404083266949441886916509243761155567026596805144986370184 ⟨15, of_decide_eq_true rfl⟩ cert191 cert376 (by decide +kernel) checked191 checked376
/-- The coverage subtree at node 377; `checked377` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert377 : Certificate 276 598 1497 := (.reject ⟨810, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked377 : Certificate.checkMask projection candidates clauses 95236706530502080530590261313031632245061591775764536811846748739756601955484172289 57896488055860882219391823302622514776049642467543953093557646892167517520008 cert377 = true := by
  decide +kernel
/-- The coverage subtree at node 189; `checked189` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert189 : Certificate 276 598 1497 := .split ⟨183, of_decide_eq_true rfl⟩ cert190 cert377
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked189 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 57896488055860882219391823302622514776049642467543953093557646892167517520008 cert189 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 57896488055860882219391823302622514776049642467543953093557646892167517520008 95236706530502080530590261313031632245061591775764536811846748739756601955484172289 57896488055860882219404083266949441886916509243761155567026596805144986337416 ⟨183, of_decide_eq_true rfl⟩ cert190 cert377 (by decide +kernel) checked190 checked377
/-- The coverage subtree at node 378; `checked378` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert378 : Certificate 276 598 1497 := (.reject ⟨307, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked378 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644276451398309695426658305 57896488055860882219391823302622514776049642467543953092377055271450106216584 cert378 = true := by
  decide +kernel
/-- The coverage subtree at node 188; `checked188` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert188 : Certificate 276 598 1497 := .split ⟨70, of_decide_eq_true rfl⟩ cert189 cert378
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked188 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 57896488055860882219391823302622514776049642467543953092377055271450106216584 cert188 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 57896488055860882219391823302622514776049642467543953092377055271450106216584 95236706530502080530590261300771667918134480908897760594644276451398309695426658305 57896488055860882219391823302622514776049642467543953093557646892167517520008 ⟨70, of_decide_eq_true rfl⟩ cert189 cert378 (by decide +kernel) checked189 checked378
/-- The coverage subtree at node 379; `checked379` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert379 : Certificate 276 598 1497 := (.reject ⟨502, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked379 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908898085113197933697533472134035931137 57896488055860882219391823302622514776049642143025399433950328488294085640328 cert379 = true := by
  decide +kernel
/-- The coverage subtree at node 187; `checked187` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert187 : Certificate 276 598 1497 := .split ⟨108, of_decide_eq_true rfl⟩ cert188 cert379
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked187 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 57896488055860882219391823302622514776049642143025399433950328488294085640328 cert187 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 57896488055860882219391823302622514776049642143025399433950328488294085640328 95236706530502080530590261300771667918134480908898085113197933697533472134035931137 57896488055860882219391823302622514776049642467543953092377055271450106216584 ⟨108, of_decide_eq_true rfl⟩ cert188 cert379 (by decide +kernel) checked188 checked379
/-- The coverage subtree at node 380; `checked380` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert380 : Certificate 276 598 1497 := (.reject ⟨483, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked380 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760753100600299335364165103255553 57896488055860882219391823302622514776049642142866943108921799813106997739656 cert380 = true := by
  decide +kernel
/-- The coverage subtree at node 186; `checked186` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert186 : Certificate 276 598 1497 := .split ⟨97, of_decide_eq_true rfl⟩ cert187 cert380
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked186 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 57896488055860882219391823302622514776049642142866943108921799813106997739656 cert186 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 57896488055860882219391823302622514776049642142866943108921799813106997739656 95236706530502080530590261300771667918134480908897760753100600299335364165103255553 57896488055860882219391823302622514776049642143025399433950328488294085640328 ⟨97, of_decide_eq_true rfl⟩ cert187 cert380 (by decide +kernel) checked187 checked380
/-- The coverage subtree at node 381; `checked381` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert381 : Certificate 276 598 1497 := (.reject ⟨224, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked381 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270807251927968776193 57896488055860882219391823302622514776049642142866943108921799250157044318344 cert381 = true := by
  decide +kernel
/-- The coverage subtree at node 185; `checked185` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert185 : Certificate 276 598 1497 := .split ⟨49, of_decide_eq_true rfl⟩ cert186 cert381
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked185 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 57896488055860882219391823302622514776049642142866943108921799250157044318344 cert185 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 57896488055860882219391823302622514776049642142866943108921799250157044318344 95236706530502080530590261300771667918134480908897760594644275270807251927968776193 57896488055860882219391823302622514776049642142866943108921799813106997739656 ⟨49, of_decide_eq_true rfl⟩ cert186 cert381 (by decide +kernel) checked186 checked381
/-- The coverage subtree at node 382; `checked382` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert382 : Certificate 276 598 1497 := (.reject ⟨222, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked382 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806970452992065537 57896488055860882219391823302622514776049642142866943108921798968682067607688 cert382 = true := by
  decide +kernel
/-- The coverage subtree at node 184; `checked184` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert184 : Certificate 276 598 1497 := .split ⟨48, of_decide_eq_true rfl⟩ cert185 cert382
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked184 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 57896488055860882219391823302622514776049642142866943108921798968682067607688 cert184 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 57896488055860882219391823302622514776049642142866943108921798968682067607688 95236706530502080530590261300771667918134480908897760594644275270806970452992065537 57896488055860882219391823302622514776049642142866943108921799250157044318344 ⟨48, of_decide_eq_true rfl⟩ cert185 cert382 (by decide +kernel) checked185 checked382
/-- The coverage subtree at node 383; `checked383` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert383 : Certificate 276 598 1497 := (.reject ⟨1, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked383 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354889 57896488055860882219391823302622514776049642142866943108921798968682067607680 cert383 = true := by
  decide +kernel
/-- The coverage subtree at node 183; `checked183` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert183 : Certificate 276 598 1497 := .split ⟨3, of_decide_eq_true rfl⟩ cert184 cert383
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked183 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 57896488055860882219391823302622514776049642142866943108921798968682067607680 cert183 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 57896488055860882219391823302622514776049642142866943108921798968682067607680 95236706530502080530590261300771667918134480908897760594644275270806688978015354889 57896488055860882219391823302622514776049642142866943108921798968682067607688 ⟨3, of_decide_eq_true rfl⟩ cert184 cert383 (by decide +kernel) checked184 checked383
/-- The coverage subtree at node 387; `checked387` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert387 : Certificate 276 598 1497 := (.reject ⟨180, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked387 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806759346759532545 57896488055860883826329867561612790318011734484029545631124792962581135442304 cert387 = true := by
  decide +kernel
/-- The coverage subtree at node 389; `checked389` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert389 : Certificate 276 598 1497 := (.reject ⟨198, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked389 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270807040821736243201 57896488055860883826329963342584094436065381880718742525448768852301295206784 cert389 = true := by
  decide +kernel
/-- The coverage subtree at node 449; `checked449` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert449 : Certificate 276 598 1497 := (.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨209, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨764, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨210, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨761, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨33, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨32, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨34, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨35, of_decide_eq_true rfl⟩)
(.split ⟨212, of_decide_eq_true rfl⟩
(.reject ⟨762, of_decide_eq_true rfl⟩)
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨193, of_decide_eq_true rfl⟩
(.split ⟨251, of_decide_eq_true rfl⟩
(.reject ⟨941, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1100, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1101, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨1102, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.reject ⟨438, of_decide_eq_true rfl⟩)
(.split ⟨205, of_decide_eq_true rfl⟩
(.reject ⟨1103, of_decide_eq_true rfl⟩)
(.split ⟨247, of_decide_eq_true rfl⟩
(.reject ⟨1105, of_decide_eq_true rfl⟩)
(.split ⟨248, of_decide_eq_true rfl⟩
(.reject ⟨1106, of_decide_eq_true rfl⟩)
(.split ⟨194, of_decide_eq_true rfl⟩
(.split ⟨253, of_decide_eq_true rfl⟩
(.reject ⟨1107, of_decide_eq_true rfl⟩)
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨134, of_decide_eq_true rfl⟩
(.split ⟨139, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨158, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨183, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨82, of_decide_eq_true rfl⟩
(.split ⟨221, of_decide_eq_true rfl⟩
(.split ⟨259, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨273, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨270, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.accept ⟨1, of_decide_eq_true rfl⟩)
(.accept ⟨7, of_decide_eq_true rfl⟩))
(.split ⟨47, of_decide_eq_true rfl⟩
(.accept ⟨43, of_decide_eq_true rfl⟩)
(.reject ⟨219, of_decide_eq_true rfl⟩)))
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨1157, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.accept ⟨109, of_decide_eq_true rfl⟩)
(.accept ⟨115, of_decide_eq_true rfl⟩))
(.split ⟨47, of_decide_eq_true rfl⟩
(.accept ⟨146, of_decide_eq_true rfl⟩)
(.reject ⟨219, of_decide_eq_true rfl⟩)))))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨270, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨4, of_decide_eq_true rfl⟩)
(.accept ⟨46, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨1157, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨112, of_decide_eq_true rfl⟩)
(.accept ⟨149, of_decide_eq_true rfl⟩))))
(.reject ⟨218, of_decide_eq_true rfl⟩))))
(.reject ⟨64, of_decide_eq_true rfl⟩))
(.reject ⟨1171, of_decide_eq_true rfl⟩))
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨433, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨273, of_decide_eq_true rfl⟩
(.reject ⟨747, of_decide_eq_true rfl⟩)
(.split ⟨270, of_decide_eq_true rfl⟩
(.accept ⟨9, of_decide_eq_true rfl⟩)
(.accept ⟨117, of_decide_eq_true rfl⟩)))
(.reject ⟨219, of_decide_eq_true rfl⟩))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.reject ⟨218, of_decide_eq_true rfl⟩))))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨973, of_decide_eq_true rfl⟩))
(.reject ⟨423, of_decide_eq_true rfl⟩))
(.reject ⟨43, of_decide_eq_true rfl⟩))
(.reject ⟨1109, of_decide_eq_true rfl⟩))
(.reject ⟨662, of_decide_eq_true rfl⟩))
(.reject ⟨693, of_decide_eq_true rfl⟩))
(.reject ⟨668, of_decide_eq_true rfl⟩))
(.reject ⟨643, of_decide_eq_true rfl⟩))
(.reject ⟨619, of_decide_eq_true rfl⟩))
(.reject ⟨1108, of_decide_eq_true rfl⟩)))
(.reject ⟨844, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨224, of_decide_eq_true rfl⟩))
(.reject ⟨2, of_decide_eq_true rfl⟩))
(.reject ⟨1099, of_decide_eq_true rfl⟩))
(.reject ⟨742, of_decide_eq_true rfl⟩)))
(.reject ⟨840, of_decide_eq_true rfl⟩))
(.reject ⟨938, of_decide_eq_true rfl⟩))))))))
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨273, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨193, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨270, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨14, of_decide_eq_true rfl⟩)
(.accept ⟨23, of_decide_eq_true rfl⟩))
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨49, of_decide_eq_true rfl⟩)
(.accept ⟨55, of_decide_eq_true rfl⟩)))
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨1157, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨122, of_decide_eq_true rfl⟩)
(.accept ⟨131, of_decide_eq_true rfl⟩))
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨152, of_decide_eq_true rfl⟩)
(.accept ⟨158, of_decide_eq_true rfl⟩)))))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨270, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨17, of_decide_eq_true rfl⟩)
(.accept ⟨27, of_decide_eq_true rfl⟩))
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨52, of_decide_eq_true rfl⟩)
(.accept ⟨59, of_decide_eq_true rfl⟩)))
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨1157, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨125, of_decide_eq_true rfl⟩)
(.accept ⟨134, of_decide_eq_true rfl⟩))
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨155, of_decide_eq_true rfl⟩)
(.accept ⟨161, of_decide_eq_true rfl⟩)))))))
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨840, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨270, of_decide_eq_true rfl⟩
(.accept ⟨31, of_decide_eq_true rfl⟩)
(.accept ⟨137, of_decide_eq_true rfl⟩))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨270, of_decide_eq_true rfl⟩
(.accept ⟨35, of_decide_eq_true rfl⟩)
(.accept ⟨140, of_decide_eq_true rfl⟩))))
(.reject ⟨841, of_decide_eq_true rfl⟩))))
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨193, of_decide_eq_true rfl⟩
(.split ⟨270, of_decide_eq_true rfl⟩
(.accept ⟨20, of_decide_eq_true rfl⟩)
(.accept ⟨128, of_decide_eq_true rfl⟩))
(.reject ⟨840, of_decide_eq_true rfl⟩))
(.reject ⟨220, of_decide_eq_true rfl⟩))
(.reject ⟨219, of_decide_eq_true rfl⟩))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.reject ⟨218, of_decide_eq_true rfl⟩)))
(.reject ⟨64, of_decide_eq_true rfl⟩))
(.reject ⟨1171, of_decide_eq_true rfl⟩))
(.reject ⟨940, of_decide_eq_true rfl⟩))
(.reject ⟨434, of_decide_eq_true rfl⟩)))
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨932, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨933, of_decide_eq_true rfl⟩)
(.split ⟨193, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨762, of_decide_eq_true rfl⟩)
(.split ⟨270, of_decide_eq_true rfl⟩
(.accept ⟨63, of_decide_eq_true rfl⟩)
(.reject ⟨1084, of_decide_eq_true rfl⟩)))
(.reject ⟨935, of_decide_eq_true rfl⟩))
(.reject ⟨841, of_decide_eq_true rfl⟩)))
(.reject ⟨433, of_decide_eq_true rfl⟩))
(.reject ⟨220, of_decide_eq_true rfl⟩)))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.reject ⟨135, of_decide_eq_true rfl⟩)))
(.reject ⟨404, of_decide_eq_true rfl⟩))
(.reject ⟨233, of_decide_eq_true rfl⟩))
(.reject ⟨139, of_decide_eq_true rfl⟩))
(.split ⟨193, of_decide_eq_true rfl⟩
(.reject ⟨485, of_decide_eq_true rfl⟩)
(.split ⟨210, of_decide_eq_true rfl⟩
(.reject ⟨486, of_decide_eq_true rfl⟩)
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨840, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨933, of_decide_eq_true rfl⟩)
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨762, of_decide_eq_true rfl⟩)
(.split ⟨270, of_decide_eq_true rfl⟩
(.split ⟨273, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨67, of_decide_eq_true rfl⟩)
(.accept ⟨69, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.accept ⟨71, of_decide_eq_true rfl⟩)))
(.reject ⟨534, of_decide_eq_true rfl⟩))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨78, of_decide_eq_true rfl⟩)
(.accept ⟨80, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨89, of_decide_eq_true rfl⟩)
(.accept ⟨91, of_decide_eq_true rfl⟩)))
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.accept ⟨82, of_decide_eq_true rfl⟩)
(.accept ⟨93, of_decide_eq_true rfl⟩))))))
(.reject ⟨64, of_decide_eq_true rfl⟩))
(.reject ⟨1171, of_decide_eq_true rfl⟩))
(.reject ⟨1084, of_decide_eq_true rfl⟩)))
(.reject ⟨935, of_decide_eq_true rfl⟩)))
(.reject ⟨433, of_decide_eq_true rfl⟩))
(.reject ⟨220, of_decide_eq_true rfl⟩)))))))
(.reject ⟨925, of_decide_eq_true rfl⟩))
(.reject ⟨535, of_decide_eq_true rfl⟩))
(.reject ⟨395, of_decide_eq_true rfl⟩))
(.reject ⟨282, of_decide_eq_true rfl⟩))
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨193, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨172, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨273, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨270, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨134, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨209, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨764, of_decide_eq_true rfl⟩)
(.split ⟨210, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.accept ⟨99, of_decide_eq_true rfl⟩)
(.reject ⟨398, of_decide_eq_true rfl⟩))
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.accept ⟨103, of_decide_eq_true rfl⟩)
(.accept ⟨105, of_decide_eq_true rfl⟩))
(.reject ⟨940, of_decide_eq_true rfl⟩)))
(.reject ⟨932, of_decide_eq_true rfl⟩)))
(.reject ⟨929, of_decide_eq_true rfl⟩))
(.reject ⟨536, of_decide_eq_true rfl⟩))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.reject ⟨218, of_decide_eq_true rfl⟩))
(.reject ⟨151, of_decide_eq_true rfl⟩))
(.reject ⟨137, of_decide_eq_true rfl⟩)))
(.split ⟨210, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨1157, of_decide_eq_true rfl⟩)
(.split ⟨209, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨764, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨761, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨33, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨32, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨34, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨35, of_decide_eq_true rfl⟩)
(.split ⟨212, of_decide_eq_true rfl⟩
(.reject ⟨762, of_decide_eq_true rfl⟩)
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨251, of_decide_eq_true rfl⟩
(.reject ⟨941, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1100, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1101, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨1102, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.reject ⟨438, of_decide_eq_true rfl⟩)
(.split ⟨205, of_decide_eq_true rfl⟩
(.reject ⟨1103, of_decide_eq_true rfl⟩)
(.split ⟨247, of_decide_eq_true rfl⟩
(.reject ⟨1105, of_decide_eq_true rfl⟩)
(.split ⟨248, of_decide_eq_true rfl⟩
(.reject ⟨1106, of_decide_eq_true rfl⟩)
(.split ⟨194, of_decide_eq_true rfl⟩
(.split ⟨253, of_decide_eq_true rfl⟩
(.reject ⟨1107, of_decide_eq_true rfl⟩)
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨134, of_decide_eq_true rfl⟩
(.split ⟨139, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨158, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨183, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨82, of_decide_eq_true rfl⟩
(.split ⟨221, of_decide_eq_true rfl⟩
(.split ⟨259, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.accept ⟨164, of_decide_eq_true rfl⟩)
(.accept ⟨170, of_decide_eq_true rfl⟩))
(.split ⟨47, of_decide_eq_true rfl⟩
(.accept ⟨189, of_decide_eq_true rfl⟩)
(.reject ⟨219, of_decide_eq_true rfl⟩)))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨167, of_decide_eq_true rfl⟩)
(.accept ⟨192, of_decide_eq_true rfl⟩))
(.reject ⟨218, of_decide_eq_true rfl⟩))))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨973, of_decide_eq_true rfl⟩))
(.reject ⟨423, of_decide_eq_true rfl⟩))
(.reject ⟨43, of_decide_eq_true rfl⟩))
(.reject ⟨1109, of_decide_eq_true rfl⟩))
(.reject ⟨662, of_decide_eq_true rfl⟩))
(.reject ⟨693, of_decide_eq_true rfl⟩))
(.reject ⟨668, of_decide_eq_true rfl⟩))
(.reject ⟨643, of_decide_eq_true rfl⟩))
(.reject ⟨619, of_decide_eq_true rfl⟩))
(.reject ⟨1108, of_decide_eq_true rfl⟩)))
(.reject ⟨844, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨224, of_decide_eq_true rfl⟩))
(.reject ⟨2, of_decide_eq_true rfl⟩))
(.reject ⟨1099, of_decide_eq_true rfl⟩))
(.reject ⟨742, of_decide_eq_true rfl⟩)))
(.reject ⟨938, of_decide_eq_true rfl⟩))))))))
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨174, of_decide_eq_true rfl⟩)
(.accept ⟨183, of_decide_eq_true rfl⟩))
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨195, of_decide_eq_true rfl⟩)
(.accept ⟨201, of_decide_eq_true rfl⟩)))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨177, of_decide_eq_true rfl⟩)
(.accept ⟨186, of_decide_eq_true rfl⟩))
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨198, of_decide_eq_true rfl⟩)
(.accept ⟨204, of_decide_eq_true rfl⟩)))))
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨180, of_decide_eq_true rfl⟩)
(.reject ⟨220, of_decide_eq_true rfl⟩))
(.reject ⟨219, of_decide_eq_true rfl⟩))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.reject ⟨218, of_decide_eq_true rfl⟩)))
(.reject ⟨940, of_decide_eq_true rfl⟩))))
(.reject ⟨537, of_decide_eq_true rfl⟩))
(.reject ⟨402, of_decide_eq_true rfl⟩))
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨761, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨33, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨32, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨34, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨35, of_decide_eq_true rfl⟩)
(.split ⟨212, of_decide_eq_true rfl⟩
(.reject ⟨762, of_decide_eq_true rfl⟩)
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨251, of_decide_eq_true rfl⟩
(.reject ⟨941, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1100, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1101, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨1102, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.reject ⟨438, of_decide_eq_true rfl⟩)
(.split ⟨205, of_decide_eq_true rfl⟩
(.reject ⟨1103, of_decide_eq_true rfl⟩)
(.split ⟨247, of_decide_eq_true rfl⟩
(.reject ⟨1105, of_decide_eq_true rfl⟩)
(.split ⟨248, of_decide_eq_true rfl⟩
(.reject ⟨1106, of_decide_eq_true rfl⟩)
(.split ⟨194, of_decide_eq_true rfl⟩
(.split ⟨253, of_decide_eq_true rfl⟩
(.reject ⟨1107, of_decide_eq_true rfl⟩)
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨134, of_decide_eq_true rfl⟩
(.split ⟨139, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨158, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨183, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨82, of_decide_eq_true rfl⟩
(.split ⟨221, of_decide_eq_true rfl⟩
(.split ⟨259, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.accept ⟨207, of_decide_eq_true rfl⟩)
(.accept ⟨213, of_decide_eq_true rfl⟩))
(.reject ⟨536, of_decide_eq_true rfl⟩))
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.accept ⟨241, of_decide_eq_true rfl⟩)
(.accept ⟨244, of_decide_eq_true rfl⟩))
(.reject ⟨219, of_decide_eq_true rfl⟩)))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨210, of_decide_eq_true rfl⟩)
(.accept ⟨247, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨535, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨536, of_decide_eq_true rfl⟩)
(.accept ⟨250, of_decide_eq_true rfl⟩))))
(.reject ⟨218, of_decide_eq_true rfl⟩))))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨973, of_decide_eq_true rfl⟩))
(.reject ⟨423, of_decide_eq_true rfl⟩))
(.reject ⟨43, of_decide_eq_true rfl⟩))
(.reject ⟨1109, of_decide_eq_true rfl⟩))
(.reject ⟨662, of_decide_eq_true rfl⟩))
(.reject ⟨693, of_decide_eq_true rfl⟩))
(.reject ⟨668, of_decide_eq_true rfl⟩))
(.reject ⟨643, of_decide_eq_true rfl⟩))
(.reject ⟨619, of_decide_eq_true rfl⟩))
(.reject ⟨1108, of_decide_eq_true rfl⟩)))
(.reject ⟨844, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨224, of_decide_eq_true rfl⟩))
(.reject ⟨2, of_decide_eq_true rfl⟩))
(.reject ⟨1099, of_decide_eq_true rfl⟩))
(.reject ⟨742, of_decide_eq_true rfl⟩)))
(.reject ⟨938, of_decide_eq_true rfl⟩))))))))
(.reject ⟨398, of_decide_eq_true rfl⟩))
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.accept ⟨217, of_decide_eq_true rfl⟩)
(.accept ⟨219, of_decide_eq_true rfl⟩))
(.split ⟨78, of_decide_eq_true rfl⟩
(.accept ⟨226, of_decide_eq_true rfl⟩)
(.accept ⟨228, of_decide_eq_true rfl⟩)))
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.accept ⟨232, of_decide_eq_true rfl⟩)
(.accept ⟨234, of_decide_eq_true rfl⟩))
(.reject ⟨220, of_decide_eq_true rfl⟩)))
(.reject ⟨536, of_decide_eq_true rfl⟩))
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨253, of_decide_eq_true rfl⟩)
(.accept ⟨265, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨535, of_decide_eq_true rfl⟩)
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨256, of_decide_eq_true rfl⟩)
(.accept ⟨268, of_decide_eq_true rfl⟩))))
(.reject ⟨393, of_decide_eq_true rfl⟩))
(.reject ⟨219, of_decide_eq_true rfl⟩)))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨223, of_decide_eq_true rfl⟩)
(.accept ⟨238, of_decide_eq_true rfl⟩))
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨259, of_decide_eq_true rfl⟩)
(.accept ⟨271, of_decide_eq_true rfl⟩)))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨535, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨536, of_decide_eq_true rfl⟩)
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨262, of_decide_eq_true rfl⟩)
(.accept ⟨274, of_decide_eq_true rfl⟩)))))
(.reject ⟨392, of_decide_eq_true rfl⟩))
(.reject ⟨218, of_decide_eq_true rfl⟩))))
(.reject ⟨940, of_decide_eq_true rfl⟩)))))
(.reject ⟨1084, of_decide_eq_true rfl⟩)))
(.reject ⟨64, of_decide_eq_true rfl⟩))
(.reject ⟨1171, of_decide_eq_true rfl⟩))
(.reject ⟨403, of_decide_eq_true rfl⟩))
(.reject ⟨233, of_decide_eq_true rfl⟩))
(.reject ⟨173, of_decide_eq_true rfl⟩)))
(.reject ⟨148, of_decide_eq_true rfl⟩))
(.reject ⟨139, of_decide_eq_true rfl⟩))
(.reject ⟨138, of_decide_eq_true rfl⟩)))
(.reject ⟨91, of_decide_eq_true rfl⟩))
(.reject ⟨86, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked449 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964764216661916152535687729278922175048737200373594344890397502604308592542176 cert449 = true := by
  decide +kernel
/-- The coverage subtree at node 450; `checked450` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert450 : Certificate 276 598 1497 := (.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨56, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨88, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨89, of_decide_eq_true rfl⟩)
(.split ⟨270, of_decide_eq_true rfl⟩
(.reject ⟨133, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨273, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨209, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨764, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨210, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨761, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨33, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨32, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨34, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨35, of_decide_eq_true rfl⟩)
(.split ⟨212, of_decide_eq_true rfl⟩
(.reject ⟨762, of_decide_eq_true rfl⟩)
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨193, of_decide_eq_true rfl⟩
(.split ⟨251, of_decide_eq_true rfl⟩
(.reject ⟨941, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1100, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1101, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨1102, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.reject ⟨438, of_decide_eq_true rfl⟩)
(.split ⟨205, of_decide_eq_true rfl⟩
(.reject ⟨1103, of_decide_eq_true rfl⟩)
(.split ⟨247, of_decide_eq_true rfl⟩
(.reject ⟨1105, of_decide_eq_true rfl⟩)
(.split ⟨248, of_decide_eq_true rfl⟩
(.reject ⟨1106, of_decide_eq_true rfl⟩)
(.split ⟨194, of_decide_eq_true rfl⟩
(.split ⟨253, of_decide_eq_true rfl⟩
(.reject ⟨1107, of_decide_eq_true rfl⟩)
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨134, of_decide_eq_true rfl⟩
(.split ⟨139, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨158, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨183, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨82, of_decide_eq_true rfl⟩
(.split ⟨221, of_decide_eq_true rfl⟩
(.split ⟨259, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨277, of_decide_eq_true rfl⟩)
(.accept ⟨309, of_decide_eq_true rfl⟩))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨280, of_decide_eq_true rfl⟩)
(.accept ⟨312, of_decide_eq_true rfl⟩))))
(.reject ⟨282, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨172, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨395, of_decide_eq_true rfl⟩)
(.accept ⟨419, of_decide_eq_true rfl⟩))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨398, of_decide_eq_true rfl⟩)
(.accept ⟨422, of_decide_eq_true rfl⟩))))))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨973, of_decide_eq_true rfl⟩))
(.reject ⟨423, of_decide_eq_true rfl⟩))
(.reject ⟨43, of_decide_eq_true rfl⟩))
(.reject ⟨1109, of_decide_eq_true rfl⟩))
(.reject ⟨662, of_decide_eq_true rfl⟩))
(.reject ⟨693, of_decide_eq_true rfl⟩))
(.reject ⟨668, of_decide_eq_true rfl⟩))
(.reject ⟨643, of_decide_eq_true rfl⟩))
(.reject ⟨619, of_decide_eq_true rfl⟩))
(.reject ⟨1108, of_decide_eq_true rfl⟩)))
(.reject ⟨844, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨224, of_decide_eq_true rfl⟩))
(.reject ⟨2, of_decide_eq_true rfl⟩))
(.reject ⟨1099, of_decide_eq_true rfl⟩))
(.reject ⟨742, of_decide_eq_true rfl⟩)))
(.reject ⟨840, of_decide_eq_true rfl⟩))
(.reject ⟨938, of_decide_eq_true rfl⟩))))))))
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨193, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨283, of_decide_eq_true rfl⟩)
(.accept ⟨289, of_decide_eq_true rfl⟩))
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨315, of_decide_eq_true rfl⟩)
(.accept ⟨321, of_decide_eq_true rfl⟩)))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨286, of_decide_eq_true rfl⟩)
(.accept ⟨293, of_decide_eq_true rfl⟩))
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨318, of_decide_eq_true rfl⟩)
(.accept ⟨325, of_decide_eq_true rfl⟩)))))
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨840, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.accept ⟨297, of_decide_eq_true rfl⟩)
(.accept ⟨301, of_decide_eq_true rfl⟩))
(.reject ⟨841, of_decide_eq_true rfl⟩))))
(.reject ⟨282, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨172, of_decide_eq_true rfl⟩)
(.split ⟨193, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨401, of_decide_eq_true rfl⟩)
(.accept ⟨407, of_decide_eq_true rfl⟩))
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨425, of_decide_eq_true rfl⟩)
(.accept ⟨431, of_decide_eq_true rfl⟩)))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨404, of_decide_eq_true rfl⟩)
(.accept ⟨410, of_decide_eq_true rfl⟩))
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨428, of_decide_eq_true rfl⟩)
(.accept ⟨434, of_decide_eq_true rfl⟩)))))
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨840, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.accept ⟨413, of_decide_eq_true rfl⟩)
(.accept ⟨416, of_decide_eq_true rfl⟩))
(.reject ⟨841, of_decide_eq_true rfl⟩))))))
(.reject ⟨940, of_decide_eq_true rfl⟩)))
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨932, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨933, of_decide_eq_true rfl⟩)
(.split ⟨193, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨762, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.accept ⟨329, of_decide_eq_true rfl⟩)
(.accept ⟨437, of_decide_eq_true rfl⟩)))
(.reject ⟨935, of_decide_eq_true rfl⟩))
(.reject ⟨841, of_decide_eq_true rfl⟩))))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.reject ⟨135, of_decide_eq_true rfl⟩)))
(.reject ⟨404, of_decide_eq_true rfl⟩))
(.reject ⟨233, of_decide_eq_true rfl⟩))
(.reject ⟨139, of_decide_eq_true rfl⟩))
(.split ⟨193, of_decide_eq_true rfl⟩
(.reject ⟨485, of_decide_eq_true rfl⟩)
(.split ⟨210, of_decide_eq_true rfl⟩
(.reject ⟨486, of_decide_eq_true rfl⟩)
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨840, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨933, of_decide_eq_true rfl⟩)
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨762, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨333, of_decide_eq_true rfl⟩)
(.accept ⟨335, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.accept ⟨337, of_decide_eq_true rfl⟩)))
(.reject ⟨534, of_decide_eq_true rfl⟩))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨344, of_decide_eq_true rfl⟩)
(.accept ⟨346, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨355, of_decide_eq_true rfl⟩)
(.accept ⟨357, of_decide_eq_true rfl⟩)))
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.accept ⟨348, of_decide_eq_true rfl⟩)
(.accept ⟨359, of_decide_eq_true rfl⟩))))))
(.reject ⟨282, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨172, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨440, of_decide_eq_true rfl⟩)
(.accept ⟨442, of_decide_eq_true rfl⟩))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨446, of_decide_eq_true rfl⟩)
(.accept ⟨448, of_decide_eq_true rfl⟩))))
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.reject ⟨403, of_decide_eq_true rfl⟩)))))
(.reject ⟨935, of_decide_eq_true rfl⟩))))))))
(.reject ⟨537, of_decide_eq_true rfl⟩))
(.reject ⟨402, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.reject ⟨925, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨172, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨761, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨33, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨32, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨34, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨35, of_decide_eq_true rfl⟩)
(.split ⟨212, of_decide_eq_true rfl⟩
(.reject ⟨762, of_decide_eq_true rfl⟩)
(.split ⟨210, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨193, of_decide_eq_true rfl⟩
(.split ⟨251, of_decide_eq_true rfl⟩
(.reject ⟨941, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1100, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1101, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨1102, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.reject ⟨438, of_decide_eq_true rfl⟩)
(.split ⟨205, of_decide_eq_true rfl⟩
(.reject ⟨1103, of_decide_eq_true rfl⟩)
(.split ⟨247, of_decide_eq_true rfl⟩
(.reject ⟨1105, of_decide_eq_true rfl⟩)
(.split ⟨248, of_decide_eq_true rfl⟩
(.reject ⟨1106, of_decide_eq_true rfl⟩)
(.split ⟨194, of_decide_eq_true rfl⟩
(.split ⟨253, of_decide_eq_true rfl⟩
(.reject ⟨1107, of_decide_eq_true rfl⟩)
(.split ⟨155, of_decide_eq_true rfl⟩
(.split ⟨134, of_decide_eq_true rfl⟩
(.split ⟨139, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨158, of_decide_eq_true rfl⟩
(.split ⟨142, of_decide_eq_true rfl⟩
(.split ⟨183, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨82, of_decide_eq_true rfl⟩
(.split ⟨221, of_decide_eq_true rfl⟩
(.split ⟨259, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨473, of_decide_eq_true rfl⟩)
(.accept ⟨507, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨535, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨536, of_decide_eq_true rfl⟩)
(.accept ⟨510, of_decide_eq_true rfl⟩))))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨476, of_decide_eq_true rfl⟩)
(.accept ⟨513, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨535, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨536, of_decide_eq_true rfl⟩)
(.accept ⟨516, of_decide_eq_true rfl⟩))))))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨973, of_decide_eq_true rfl⟩))
(.reject ⟨423, of_decide_eq_true rfl⟩))
(.reject ⟨43, of_decide_eq_true rfl⟩))
(.reject ⟨1109, of_decide_eq_true rfl⟩))
(.reject ⟨662, of_decide_eq_true rfl⟩))
(.reject ⟨693, of_decide_eq_true rfl⟩))
(.reject ⟨668, of_decide_eq_true rfl⟩))
(.reject ⟨643, of_decide_eq_true rfl⟩))
(.reject ⟨619, of_decide_eq_true rfl⟩))
(.reject ⟨1108, of_decide_eq_true rfl⟩)))
(.reject ⟨844, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨224, of_decide_eq_true rfl⟩))
(.reject ⟨2, of_decide_eq_true rfl⟩))
(.reject ⟨1099, of_decide_eq_true rfl⟩))
(.reject ⟨742, of_decide_eq_true rfl⟩)))
(.reject ⟨840, of_decide_eq_true rfl⟩))
(.reject ⟨938, of_decide_eq_true rfl⟩))
(.reject ⟨486, of_decide_eq_true rfl⟩))
(.reject ⟨935, of_decide_eq_true rfl⟩))))))))
(.reject ⟨398, of_decide_eq_true rfl⟩))
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨210, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨193, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.accept ⟨479, of_decide_eq_true rfl⟩)
(.accept ⟨481, of_decide_eq_true rfl⟩))
(.split ⟨78, of_decide_eq_true rfl⟩
(.accept ⟨488, of_decide_eq_true rfl⟩)
(.accept ⟨490, of_decide_eq_true rfl⟩)))
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨840, of_decide_eq_true rfl⟩)
(.accept ⟨499, of_decide_eq_true rfl⟩))
(.reject ⟨400, of_decide_eq_true rfl⟩)))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨193, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨485, of_decide_eq_true rfl⟩)
(.accept ⟨495, of_decide_eq_true rfl⟩))
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨840, of_decide_eq_true rfl⟩)
(.accept ⟨503, of_decide_eq_true rfl⟩)))
(.reject ⟨392, of_decide_eq_true rfl⟩))))
(.reject ⟨536, of_decide_eq_true rfl⟩))
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨193, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨519, of_decide_eq_true rfl⟩)
(.accept ⟨531, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨535, of_decide_eq_true rfl⟩)
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨522, of_decide_eq_true rfl⟩)
(.accept ⟨535, of_decide_eq_true rfl⟩))))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨525, of_decide_eq_true rfl⟩)
(.accept ⟨539, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨535, of_decide_eq_true rfl⟩)
(.split ⟨211, of_decide_eq_true rfl⟩
(.accept ⟨528, of_decide_eq_true rfl⟩)
(.accept ⟨543, of_decide_eq_true rfl⟩))))))
(.reject ⟨841, of_decide_eq_true rfl⟩))
(.reject ⟨393, of_decide_eq_true rfl⟩)))
(.reject ⟨486, of_decide_eq_true rfl⟩))
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨932, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨933, of_decide_eq_true rfl⟩)
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨193, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.accept ⟨547, of_decide_eq_true rfl⟩)
(.accept ⟨551, of_decide_eq_true rfl⟩))
(.reject ⟨841, of_decide_eq_true rfl⟩))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.reject ⟨135, of_decide_eq_true rfl⟩))
(.split ⟨193, of_decide_eq_true rfl⟩
(.reject ⟨485, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.accept ⟨555, of_decide_eq_true rfl⟩)
(.accept ⟨559, of_decide_eq_true rfl⟩))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.accept ⟨563, of_decide_eq_true rfl⟩)
(.accept ⟨567, of_decide_eq_true rfl⟩))))))
(.reject ⟨393, of_decide_eq_true rfl⟩)))))
(.reject ⟨940, of_decide_eq_true rfl⟩)))
(.reject ⟨531, of_decide_eq_true rfl⟩))))
(.reject ⟨404, of_decide_eq_true rfl⟩))
(.reject ⟨237, of_decide_eq_true rfl⟩)))
(.reject ⟨64, of_decide_eq_true rfl⟩))
(.reject ⟨1171, of_decide_eq_true rfl⟩))
(.reject ⟨433, of_decide_eq_true rfl⟩))
(.reject ⟨217, of_decide_eq_true rfl⟩))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked450 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212017409589249 7588964764216661916152535687729278922175048737200373594344890397502604308055671264 cert450 = true := by
  decide +kernel
/-- The coverage subtree at node 448; `checked448` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert448 : Certificate 276 598 1497 := .split ⟨29, of_decide_eq_true rfl⟩ cert449 cert450
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked448 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964764216661916152535687729278922175048737200373594344890397502604308055671264 cert448 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964764216661916152535687729278922175048737200373594344890397502604308055671264 95236706530502080530590261300867448889438598962545157283841169594783212017409589249 7588964764216661916152535687729278922175048737200373594344890397502604308592542176 ⟨29, of_decide_eq_true rfl⟩ cert449 cert450 (by decide +kernel) checked449 checked450
/-- The coverage subtree at node 451; `checked451` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert451 : Certificate 276 598 1497 := (.reject ⟨160, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked451 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783214215895973889 7588964764216661916152535687729278922175048737200373594344890397502602109032415712 cert451 = true := by
  decide +kernel
/-- The coverage subtree at node 447; `checked447` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert447 : Certificate 276 598 1497 := .split ⟨41, of_decide_eq_true rfl⟩ cert448 cert451
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked447 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964764216661916152535687729278922175048737200373594344890397502602109032415712 cert447 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964764216661916152535687729278922175048737200373594344890397502602109032415712 95236706530502080530590261300867448889438598962545157283841169594783214215895973889 7588964764216661916152535687729278922175048737200373594344890397502604308055671264 ⟨41, of_decide_eq_true rfl⟩ cert448 cert451 (by decide +kernel) checked448 checked451
/-- The coverage subtree at node 452; `checked452` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert452 : Certificate 276 598 1497 := (.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨122, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨159, of_decide_eq_true rfl⟩)
(.split ⟨108, of_decide_eq_true rfl⟩
(.reject ⟨200, of_decide_eq_true rfl⟩)
(.split ⟨209, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨141, of_decide_eq_true rfl⟩
(.reject ⟨633, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨636, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨637, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨154, of_decide_eq_true rfl⟩
(.reject ⟨638, of_decide_eq_true rfl⟩)
(.split ⟨193, of_decide_eq_true rfl⟩
(.reject ⟨639, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨764, of_decide_eq_true rfl⟩)
(.split ⟨210, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨938, of_decide_eq_true rfl⟩)
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨273, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨270, of_decide_eq_true rfl⟩
(.accept ⟨37, of_decide_eq_true rfl⟩)
(.accept ⟨142, of_decide_eq_true rfl⟩))
(.reject ⟨91, of_decide_eq_true rfl⟩))
(.reject ⟨86, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨56, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨88, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨89, of_decide_eq_true rfl⟩)
(.split ⟨270, of_decide_eq_true rfl⟩
(.reject ⟨133, of_decide_eq_true rfl⟩)
(.accept ⟨303, of_decide_eq_true rfl⟩))))))
(.reject ⟨64, of_decide_eq_true rfl⟩))
(.reject ⟨1171, of_decide_eq_true rfl⟩))
(.reject ⟨940, of_decide_eq_true rfl⟩)))
(.reject ⟨486, of_decide_eq_true rfl⟩))
(.reject ⟨933, of_decide_eq_true rfl⟩)))))))
(.reject ⟨433, of_decide_eq_true rfl⟩))
(.reject ⟨220, of_decide_eq_true rfl⟩)))
(.reject ⟨635, of_decide_eq_true rfl⟩)))
(.reject ⟨395, of_decide_eq_true rfl⟩))
(.reject ⟨282, of_decide_eq_true rfl⟩))
(.reject ⟨631, of_decide_eq_true rfl⟩))
(.reject ⟨537, of_decide_eq_true rfl⟩))
(.reject ⟨404, of_decide_eq_true rfl⟩))
(.reject ⟨231, of_decide_eq_true rfl⟩))
(.reject ⟨201, of_decide_eq_true rfl⟩)))))
(.reject ⟨121, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked452 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438947411688884324827756090381222147521249281 7588964764216661916152535687729278922174700288056646553358303901904591978383884768 cert452 = true := by
  decide +kernel
/-- The coverage subtree at node 446; `checked446` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert446 : Certificate 276 598 1497 := .split ⟨138, of_decide_eq_true rfl⟩ cert447 cert452
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked446 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964764216661916152535687729278922174700288056646553358303901904591978383884768 cert446 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964764216661916152535687729278922174700288056646553358303901904591978383884768 95236706530502080530590261300867448889438947411688884324827756090381222147521249281 7588964764216661916152535687729278922175048737200373594344890397502602109032415712 ⟨138, of_decide_eq_true rfl⟩ cert447 cert452 (by decide +kernel) checked447 checked452
/-- The coverage subtree at node 453; `checked453` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert453 : Certificate 276 598 1497 := (.reject ⟨967, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked453 : Certificate.checkMask projection candidates clauses 95236706530502082215586927997782436056127041901272074386162696003568992085848358913 7588964764216660231155868990814291755486257349329729451036777493118811909408244192 cert453 = true := by
  decide +kernel
/-- The coverage subtree at node 445; `checked445` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert445 : Certificate 276 598 1497 := .split ⟨220, of_decide_eq_true rfl⟩ cert446 cert453
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked445 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964764216660231155868990814291755486257349329729451036777493118811909408244192 cert445 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964764216660231155868990814291755486257349329729451036777493118811909408244192 95236706530502082215586927997782436056127041901272074386162696003568992085848358913 7588964764216661916152535687729278922174700288056646553358303901904591978383884768 ⟨220, of_decide_eq_true rfl⟩ cert446 cert453 (by decide +kernel) checked446 checked453
/-- The coverage subtree at node 454; `checked454` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert454 : Certificate 276 598 1497 := (.reject ⟨11, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked454 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718369 7588964764216660231155868990814291755486257349329729451036777493118811909408244160 cert454 = true := by
  decide +kernel
/-- The coverage subtree at node 444; `checked444` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert444 : Certificate 276 598 1497 := .split ⟨5, of_decide_eq_true rfl⟩ cert445 cert454
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked444 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964764216660231155868990814291755486257349329729451036777493118811909408244160 cert444 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964764216660231155868990814291755486257349329729451036777493118811909408244160 95236706530502080530590261300867448889438598962545157283841169594783212016872718369 7588964764216660231155868990814291755486257349329729451036777493118811909408244192 ⟨5, of_decide_eq_true rfl⟩ cert445 cert454 (by decide +kernel) checked445 checked454
/-- The coverage subtree at node 455; `checked455` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert455 : Certificate 276 598 1497 := (.reject ⟨962, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked455 : Certificate.checkMask projection candidates clauses 95236706530502080741214844637981822285274654329886021921631360395881434525494673409 7588964764216660020531285653699918359650201981988864813246586692020589400786289088 cert455 = true := by
  decide +kernel
/-- The coverage subtree at node 443; `checked443` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert443 : Certificate 276 598 1497 := .split ⟨217, of_decide_eq_true rfl⟩ cert444 cert455
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked443 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964764216660020531285653699918359650201981988864813246586692020589400786289088 cert443 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964764216660020531285653699918359650201981988864813246586692020589400786289088 95236706530502080741214844637981822285274654329886021921631360395881434525494673409 7588964764216660231155868990814291755486257349329729451036777493118811909408244160 ⟨217, of_decide_eq_true rfl⟩ cert444 cert455 (by decide +kernel) checked444 checked455
/-- The coverage subtree at node 456; `checked456` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert456 : Certificate 276 598 1497 := (.reject ⟨916, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked456 : Certificate.checkMask projection candidates clauses 95236706530502080530693105335700024267073284536454991690402590586385310758332006401 7588964764216660020428441618867342982015516408079030406685165700418490659327001024 cert456 = true := by
  decide +kernel
/-- The coverage subtree at node 442; `checked442` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert442 : Certificate 276 598 1497 := .split ⟨206, of_decide_eq_true rfl⟩ cert443 cert456
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked442 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964764216660020428441618867342982015516408079030406685165700418490659327001024 cert442 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964764216660020428441618867342982015516408079030406685165700418490659327001024 95236706530502080530693105335700024267073284536454991690402590586385310758332006401 7588964764216660020531285653699918359650201981988864813246586692020589400786289088 ⟨206, of_decide_eq_true rfl⟩ cert443 cert456 (by decide +kernel) checked443 checked456
/-- The coverage subtree at node 457; `checked457` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert457 : Certificate 276 598 1497 := (.reject ⟨301, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked457 : Certificate.checkMask projection candidates clauses 95236706530502080951839427975096195681110709697226886559421551196979657034116628481 7588964764216659599179274944638596190343405673397301131104784098222045642083090880 cert457 = true := by
  decide +kernel
/-- The coverage subtree at node 441; `checked441` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert441 : Certificate 276 598 1497 := .split ⟨218, of_decide_eq_true rfl⟩ cert442 cert457
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked441 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964764216659599179274944638596190343405673397301131104784098222045642083090880 cert441 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964764216659599179274944638596190343405673397301131104784098222045642083090880 95236706530502080951839427975096195681110709697226886559421551196979657034116628481 7588964764216660020428441618867342982015516408079030406685165700418490659327001024 ⟨218, of_decide_eq_true rfl⟩ cert442 cert457 (by decide +kernel) checked442 checked457
/-- The coverage subtree at node 458; `checked458` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert458 : Certificate 276 598 1497 := (.reject ⟨12, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked458 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718401 7588964764216659599179274944638596190343405673397301131104784098222045642083090816 cert458 = true := by
  decide +kernel
/-- The coverage subtree at node 440; `checked440` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert440 : Certificate 276 598 1497 := .split ⟨6, of_decide_eq_true rfl⟩ cert441 cert458
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked440 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964764216659599179274944638596190343405673397301131104784098222045642083090816 cert440 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964764216659599179274944638596190343405673397301131104784098222045642083090816 95236706530502080530590261300867448889438598962545157283841169594783212016872718401 7588964764216659599179274944638596190343405673397301131104784098222045642083090880 ⟨6, of_decide_eq_true rfl⟩ cert441 cert458 (by decide +kernel) checked441 checked458
/-- The coverage subtree at node 459; `checked459` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert459 : Certificate 276 598 1497 := (.reject ⟨272, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked459 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169595359672769176141825 7588964764216659599179274944638596190343405673397301131104784097645584889779667328 cert459 = true := by
  decide +kernel
/-- The coverage subtree at node 439; `checked439` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert439 : Certificate 276 598 1497 := .split ⟨59, of_decide_eq_true rfl⟩ cert440 cert459
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked439 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964764216659599179274944638596190343405673397301131104784097645584889779667328 cert439 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964764216659599179274944638596190343405673397301131104784097645584889779667328 95236706530502080530590261300867448889438598962545157283841169595359672769176141825 7588964764216659599179274944638596190343405673397301131104784098222045642083090816 ⟨59, of_decide_eq_true rfl⟩ cert440 cert459 (by decide +kernel) checked440 checked459
/-- The coverage subtree at node 460; `checked460` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert460 : Certificate 276 598 1497 := (.reject ⟨239, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked460 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594787715616500088833 7588964764216659599179274944638596190343405673397301131104784097641081290152296832 cert460 = true := by
  decide +kernel
/-- The coverage subtree at node 438; `checked438` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert438 : Certificate 276 598 1497 := .split ⟨52, of_decide_eq_true rfl⟩ cert439 cert460
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked438 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964764216659599179274944638596190343405673397301131104784097641081290152296832 cert438 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964764216659599179274944638596190343405673397301131104784097641081290152296832 95236706530502080530590261300867448889438598962545157283841169594787715616500088833 7588964764216659599179274944638596190343405673397301131104784097645584889779667328 ⟨52, of_decide_eq_true rfl⟩ cert439 cert460 (by decide +kernel) checked439 checked460
/-- The coverage subtree at node 461; `checked461` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert461 : Certificate 276 598 1497 := (.reject ⟨276, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked461 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169595936133521479565313 7588964764216659599179274944638596190343405673397301131104784096488159785545449856 cert461 = true := by
  decide +kernel
/-- The coverage subtree at node 437; `checked437` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert437 : Certificate 276 598 1497 := .split ⟨60, of_decide_eq_true rfl⟩ cert438 cert461
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked437 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964764216659599179274944638596190343405673397301131104784096488159785545449856 cert437 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964764216659599179274944638596190343405673397301131104784096488159785545449856 95236706530502080530590261300867448889438598962545157283841169595936133521479565313 7588964764216659599179274944638596190343405673397301131104784097641081290152296832 ⟨60, of_decide_eq_true rfl⟩ cert438 cert461 (by decide +kernel) checked438 checked461
/-- The coverage subtree at node 462; `checked462` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert462 : Certificate 276 598 1497 := (.reject ⟨856, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked462 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962628234033577726836839699958140239873 7588964764216659599179274944638596190343405673314224381368226854431671844277928320 cert462 = true := by
  decide +kernel
/-- The coverage subtree at node 436; `checked436` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert436 : Certificate 276 598 1497 := .split ⟨116, of_decide_eq_true rfl⟩ cert437 cert462
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked436 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964764216659599179274944638596190343405673314224381368226854431671844277928320 cert436 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964764216659599179274944638596190343405673314224381368226854431671844277928320 95236706530502080530590261300867448889438598962628234033577726836839699958140239873 7588964764216659599179274944638596190343405673397301131104784096488159785545449856 ⟨116, of_decide_eq_true rfl⟩ cert437 cert462 (by decide +kernel) checked437 checked462
/-- The coverage subtree at node 463; `checked463` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert463 : Certificate 276 598 1497 := (.reject ⟨820, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked463 : Certificate.checkMask projection candidates clauses 95236706530502080530590261325387377543292820696278709718246116532683037971810353153 7588964764216659599179274920118667536489183939580671946963279916531845889340293504 cert463 = true := by
  decide +kernel
/-- The coverage subtree at node 435; `checked435` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert435 : Certificate 276 598 1497 := .split ⟨184, of_decide_eq_true rfl⟩ cert436 cert463
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked435 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964764216659599179274920118667536489183939580671946963279916531845889340293504 cert435 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964764216659599179274920118667536489183939580671946963279916531845889340293504 95236706530502080530590261325387377543292820696278709718246116532683037971810353153 7588964764216659599179274944638596190343405673314224381368226854431671844277928320 ⟨184, of_decide_eq_true rfl⟩ cert436 cert463 (by decide +kernel) checked436 checked463
/-- The coverage subtree at node 464; `checked464` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert464 : Certificate 276 598 1497 := (.reject ⟨721, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked464 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867635961648177318118687355499757279009727976238219265 7588964764216659599179274920118480464279605584007141875304692232305329929974792576 cert464 = true := by
  decide +kernel
/-- The coverage subtree at node 434; `checked434` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert434 : Certificate 276 598 1497 := .split ⟨167, of_decide_eq_true rfl⟩ cert435 cert464
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked434 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964764216659599179274920118480464279605584007141875304692232305329929974792576 cert434 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964764216659599179274920118480464279605584007141875304692232305329929974792576 95236706530502080530590261300867635961648177318118687355499757279009727976238219265 7588964764216659599179274920118667536489183939580671946963279916531845889340293504 ⟨167, of_decide_eq_true rfl⟩ cert435 cert464 (by decide +kernel) checked435 checked464
/-- The coverage subtree at node 465; `checked465` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert465 : Certificate 276 598 1497 := (.reject ⟨689, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked465 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448980782451295726589671571471639550900745368502273 7588964764216659599179274920118480372935753250825709487574390187537641201479008640 cert465 = true := by
  decide +kernel
/-- The coverage subtree at node 433; `checked433` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert433 : Certificate 276 598 1497 := .split ⟨156, of_decide_eq_true rfl⟩ cert434 cert465
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked433 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964764216659599179274920118480372935753250825709487574390187537641201479008640 cert433 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964764216659599179274920118480372935753250825709487574390187537641201479008640 95236706530502080530590261300867448980782451295726589671571471639550900745368502273 7588964764216659599179274920118480464279605584007141875304692232305329929974792576 ⟨156, of_decide_eq_true rfl⟩ cert434 cert465 (by decide +kernel) checked434 checked465
/-- The coverage subtree at node 466; `checked466` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert466 : Certificate 276 598 1497 := (.reject ⟨685, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked466 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448900856580504192836332307457350379173107934691329 7588964764216659599179274920118480361517771709178030439108102431941680110417035648 cert466 = true := by
  decide +kernel
/-- The coverage subtree at node 432; `checked432` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert432 : Certificate 276 598 1497 := .split ⟨153, of_decide_eq_true rfl⟩ cert433 cert466
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked432 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964764216659599179274920118480361517771709178030439108102431941680110417035648 cert432 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964764216659599179274920118480361517771709178030439108102431941680110417035648 95236706530502080530590261300867448900856580504192836332307457350379173107934691329 7588964764216659599179274920118480372935753250825709487574390187537641201479008640 ⟨153, of_decide_eq_true rfl⟩ cert433 cert466 (by decide +kernel) checked433 checked466
/-- The coverage subtree at node 467; `checked467` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert467 : Certificate 276 598 1497 := (.reject ⟨683, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked467 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448895147589733368996808074313472581192562403704833 7588964764216659599179274920118480355808780938354190914874958554143699564886049152 cert467 = true := by
  decide +kernel
/-- The coverage subtree at node 431; `checked431` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert431 : Certificate 276 598 1497 := .split ⟨152, of_decide_eq_true rfl⟩ cert432 cert467
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked431 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964764216659599179274920118480355808780938354190914874958554143699564886049152 cert431 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964764216659599179274920118480355808780938354190914874958554143699564886049152 95236706530502080530590261300867448895147589733368996808074313472581192562403704833 7588964764216659599179274920118480361517771709178030439108102431941680110417035648 ⟨152, of_decide_eq_true rfl⟩ cert432 cert467 (by decide +kernel) checked432 checked467
/-- The coverage subtree at node 468; `checked468` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert468 : Certificate 276 598 1497 := (.reject ⟨675, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked468 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889795410885721647254105741087145585800968404993 7588964764216659599179274920118480355451969015177700944610387061781325780790362496 cert468 = true := by
  decide +kernel
/-- The coverage subtree at node 430; `checked430` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert430 : Certificate 276 598 1497 := .split ⟨148, of_decide_eq_true rfl⟩ cert431 cert468
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked430 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964764216659599179274920118480355451969015177700944610387061781325780790362496 cert430 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964764216659599179274920118480355451969015177700944610387061781325780790362496 95236706530502080530590261300867448889795410885721647254105741087145585800968404993 7588964764216659599179274920118480355808780938354190914874958554143699564886049152 ⟨148, of_decide_eq_true rfl⟩ cert431 cert468 (by decide +kernel) checked431 checked468
/-- The coverage subtree at node 469; `checked469` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert469 : Certificate 276 598 1497 := (.reject ⟨681, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked469 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448892293094347957077045957741533682202289638211585 7588964764216659599179274920118480352597473629765781182493815122882335508024869248 cert469 = true := by
  decide +kernel
/-- The coverage subtree at node 429; `checked429` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert429 : Certificate 276 598 1497 := .split ⟨151, of_decide_eq_true rfl⟩ cert430 cert469
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked429 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964764216659599179274920118480352597473629765781182493815122882335508024869248 cert429 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964764216659599179274920118480352597473629765781182493815122882335508024869248 95236706530502080530590261300867448892293094347957077045957741533682202289638211585 7588964764216659599179274920118480355451969015177700944610387061781325780790362496 ⟨151, of_decide_eq_true rfl⟩ cert430 cert469 (by decide +kernel) checked430 checked469
/-- The coverage subtree at node 470; `checked470` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert470 : Certificate 276 598 1497 := (.reject ⟨671, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked470 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889527801943339279776407312467873805462896640001 7588964764216659599179274920118480352508270648971658689927672249791742062000947584 cert470 = true := by
  decide +kernel
/-- The coverage subtree at node 428; `checked428` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert428 : Certificate 276 598 1497 := .split ⟨146, of_decide_eq_true rfl⟩ cert429 cert470
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked428 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964764216659599179274920118480352508270648971658689927672249791742062000947584 cert428 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964764216659599179274920118480352508270648971658689927672249791742062000947584 95236706530502080530590261300867448889527801943339279776407312467873805462896640001 7588964764216659599179274920118480352597473629765781182493815122882335508024869248 ⟨146, of_decide_eq_true rfl⟩ cert429 cert470 (by decide +kernel) checked429 checked470
/-- The coverage subtree at node 471; `checked471` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert471 : Certificate 276 598 1497 := (.reject ⟨670, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked471 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889483200452942218530124241031328508739884679169 7588964764216659599179274920118480352463669158574597443644600813246445338988986752 cert471 = true := by
  decide +kernel
/-- The coverage subtree at node 427; `checked427` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert427 : Certificate 276 598 1497 := .split ⟨145, of_decide_eq_true rfl⟩ cert428 cert471
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked427 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964764216659599179274920118480352463669158574597443644600813246445338988986752 cert427 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964764216659599179274920118480352463669158574597443644600813246445338988986752 95236706530502080530590261300867448889483200452942218530124241031328508739884679169 7588964764216659599179274920118480352508270648971658689927672249791742062000947584 ⟨145, of_decide_eq_true rfl⟩ cert428 cert471 (by decide +kernel) checked428 checked471
/-- The coverage subtree at node 472; `checked472` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert472 : Certificate 276 598 1497 := (.reject ⟨678, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked472 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448890865846655251117164899455564232707153255464961 7588964764216659599179274920118480351036421465868637562586314843796950202606240128 cert472 = true := by
  decide +kernel
/-- The coverage subtree at node 426; `checked426` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert426 : Certificate 276 598 1497 := .split ⟨150, of_decide_eq_true rfl⟩ cert427 cert472
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked426 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964764216659599179274920118480351036421465868637562586314843796950202606240128 cert426 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964764216659599179274920118480351036421465868637562586314843796950202606240128 95236706530502080530590261300867448890865846655251117164899455564232707153255464961 7588964764216659599179274920118480352463669158574597443644600813246445338988986752 ⟨150, of_decide_eq_true rfl⟩ cert427 cert472 (by decide +kernel) checked427 checked472
/-- The coverage subtree at node 473; `checked473` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert473 : Certificate 276 598 1497 := (.reject ⟨493, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked473 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545162354443570507700818003685539841 7588964764216659599179274920118480351036421465868632491983913930879344215793418624 cert473 = true := by
  decide +kernel
/-- The coverage subtree at node 425; `checked425` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert425 : Certificate 276 598 1497 := .split ⟨102, of_decide_eq_true rfl⟩ cert426 cert473
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked425 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964764216659599179274920118480351036421465868632491983913930879344215793418624 cert425 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964764216659599179274920118480351036421465868632491983913930879344215793418624 95236706530502080530590261300867448889438598962545162354443570507700818003685539841 7588964764216659599179274920118480351036421465868637562586314843796950202606240128 ⟨102, of_decide_eq_true rfl⟩ cert426 cert473 (by decide +kernel) checked426 checked473
/-- The coverage subtree at node 474; `checked474` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert474 : Certificate 276 598 1497 := (.reject ⟨344, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked474 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841179039516177756163145729 7588964764216659599179274920118480351036421465868632491983904486146378476502991232 cert474 = true := by
  decide +kernel
/-- The coverage subtree at node 424; `checked424` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert424 : Certificate 276 598 1497 := .split ⟨73, of_decide_eq_true rfl⟩ cert425 cert474
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked424 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964764216659599179274920118480351036421465868632491983904486146378476502991232 cert424 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964764216659599179274920118480351036421465868632491983904486146378476502991232 95236706530502080530590261300867448889438598962545157283841179039516177756163145729 7588964764216659599179274920118480351036421465868632491983913930879344215793418624 ⟨73, of_decide_eq_true rfl⟩ cert425 cert474 (by decide +kernel) checked425 checked474
/-- The coverage subtree at node 475; `checked475` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert475 : Certificate 276 598 1497 := (.reject ⟨298, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked475 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545167425045971420618423990498361345 7588964764216659599179274920118480351036421465868622350779102660311166502877348224 cert475 = true := by
  decide +kernel
/-- The coverage subtree at node 423; `checked423` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert423 : Certificate 276 598 1497 := .split ⟨103, of_decide_eq_true rfl⟩ cert424 cert475
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked423 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964764216659599179274920118480351036421465868622350779102660311166502877348224 cert423 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964764216659599179274920118480351036421465868622350779102660311166502877348224 95236706530502080530590261300867448889438598962545167425045971420618423990498361345 7588964764216659599179274920118480351036421465868632491983904486146378476502991232 ⟨103, of_decide_eq_true rfl⟩ cert424 cert475 (by decide +kernel) checked424 checked475
/-- The coverage subtree at node 476; `checked476` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert476 : Certificate 276 598 1497 := (.reject ⟨98, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked476 : Certificate.checkMask projection candidates clauses 95236706530502080530590261349907306197147042430012262152651063470582863926747987969 7588964764216659599179274871078623043327977998401517481969208784511514593002078592 cert476 = true := by
  decide +kernel
/-- The coverage subtree at node 422; `checked422` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert422 : Certificate 276 598 1497 := .split ⟨185, of_decide_eq_true rfl⟩ cert423 cert476
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked422 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964764216659599179274871078623043327977998401517481969208784511514593002078592 cert422 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964764216659599179274871078623043327977998401517481969208784511514593002078592 95236706530502080530590261349907306197147042430012262152651063470582863926747987969 7588964764216659599179274920118480351036421465868622350779102660311166502877348224 ⟨185, of_decide_eq_true rfl⟩ cert423 cert476 (by decide +kernel) checked423 checked476
/-- The coverage subtree at node 477; `checked477` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert477 : Certificate 276 598 1497 := (.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨47, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨56, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨88, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨89, of_decide_eq_true rfl⟩)
(.split ⟨270, of_decide_eq_true rfl⟩
(.reject ⟨133, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨474, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨33, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨32, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨34, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨35, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨475, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨477, of_decide_eq_true rfl⟩)
(.split ⟨193, of_decide_eq_true rfl⟩
(.reject ⟨485, of_decide_eq_true rfl⟩)
(.split ⟨210, of_decide_eq_true rfl⟩
(.reject ⟨486, of_decide_eq_true rfl⟩)
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨840, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨933, of_decide_eq_true rfl⟩)
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨762, of_decide_eq_true rfl⟩)
(.split ⟨273, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨138, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨209, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨218, of_decide_eq_true rfl⟩
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨764, of_decide_eq_true rfl⟩)
(.split ⟨217, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨220, of_decide_eq_true rfl⟩
(.split ⟨185, of_decide_eq_true rfl⟩
(.split ⟨184, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨365, of_decide_eq_true rfl⟩)
(.accept ⟨367, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.accept ⟨369, of_decide_eq_true rfl⟩)))
(.reject ⟨534, of_decide_eq_true rfl⟩))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨374, of_decide_eq_true rfl⟩)
(.accept ⟨376, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨383, of_decide_eq_true rfl⟩)
(.accept ⟨385, of_decide_eq_true rfl⟩)))
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.accept ⟨378, of_decide_eq_true rfl⟩)
(.accept ⟨387, of_decide_eq_true rfl⟩))))))
(.reject ⟨282, of_decide_eq_true rfl⟩))
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨172, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨452, of_decide_eq_true rfl⟩)
(.accept ⟨454, of_decide_eq_true rfl⟩))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨458, of_decide_eq_true rfl⟩)
(.accept ⟨460, of_decide_eq_true rfl⟩))))
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.reject ⟨403, of_decide_eq_true rfl⟩))))
(.reject ⟨856, of_decide_eq_true rfl⟩))
(.reject ⟨820, of_decide_eq_true rfl⟩))
(.split ⟨184, of_decide_eq_true rfl⟩
(.reject ⟨182, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨629, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.reject ⟨526, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨172, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨527, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨534, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨231, of_decide_eq_true rfl⟩
(.reject ⟨613, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨464, of_decide_eq_true rfl⟩)
(.accept ⟨466, of_decide_eq_true rfl⟩)))))))
(.reject ⟨403, of_decide_eq_true rfl⟩)))))))
(.reject ⟨967, of_decide_eq_true rfl⟩))
(.reject ⟨11, of_decide_eq_true rfl⟩))
(.reject ⟨962, of_decide_eq_true rfl⟩)))
(.reject ⟨301, of_decide_eq_true rfl⟩))
(.reject ⟨12, of_decide_eq_true rfl⟩))
(.reject ⟨272, of_decide_eq_true rfl⟩))
(.reject ⟨239, of_decide_eq_true rfl⟩))
(.reject ⟨277, of_decide_eq_true rfl⟩))
(.reject ⟨537, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.reject ⟨925, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨172, of_decide_eq_true rfl⟩)
(.split ⟨185, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨218, of_decide_eq_true rfl⟩
(.split ⟨184, of_decide_eq_true rfl⟩
(.split ⟨217, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨220, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨43, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.accept ⟨571, of_decide_eq_true rfl⟩)
(.accept ⟨574, of_decide_eq_true rfl⟩))
(.reject ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.accept ⟨577, of_decide_eq_true rfl⟩)
(.accept ⟨580, of_decide_eq_true rfl⟩))))
(.reject ⟨967, of_decide_eq_true rfl⟩))
(.reject ⟨11, of_decide_eq_true rfl⟩))
(.reject ⟨962, of_decide_eq_true rfl⟩))
(.reject ⟨820, of_decide_eq_true rfl⟩))
(.reject ⟨301, of_decide_eq_true rfl⟩))
(.reject ⟨12, of_decide_eq_true rfl⟩))
(.reject ⟨272, of_decide_eq_true rfl⟩))
(.reject ⟨239, of_decide_eq_true rfl⟩))
(.reject ⟨276, of_decide_eq_true rfl⟩))
(.reject ⟨529, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.split ⟨184, of_decide_eq_true rfl⟩
(.reject ⟨182, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨629, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨527, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨534, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨231, of_decide_eq_true rfl⟩
(.reject ⟨613, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.accept ⟨583, of_decide_eq_true rfl⟩)
(.accept ⟨586, of_decide_eq_true rfl⟩))))))))))))
(.reject ⟨404, of_decide_eq_true rfl⟩))
(.reject ⟨237, of_decide_eq_true rfl⟩)))
(.reject ⟨160, of_decide_eq_true rfl⟩))
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨120, of_decide_eq_true rfl⟩)
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨122, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨159, of_decide_eq_true rfl⟩)
(.split ⟨108, of_decide_eq_true rfl⟩
(.reject ⟨200, of_decide_eq_true rfl⟩)
(.split ⟨209, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨79, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨534, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨218, of_decide_eq_true rfl⟩
(.split ⟨141, of_decide_eq_true rfl⟩
(.reject ⟨633, of_decide_eq_true rfl⟩)
(.split ⟨154, of_decide_eq_true rfl⟩
(.reject ⟨638, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨764, of_decide_eq_true rfl⟩)
(.split ⟨217, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨220, of_decide_eq_true rfl⟩
(.split ⟨185, of_decide_eq_true rfl⟩
(.split ⟨53, of_decide_eq_true rfl⟩
(.accept ⟨389, of_decide_eq_true rfl⟩)
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.split ⟨184, of_decide_eq_true rfl⟩
(.reject ⟨182, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨629, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.reject ⟨526, of_decide_eq_true rfl⟩)
(.accept ⟨468, of_decide_eq_true rfl⟩)))))
(.reject ⟨967, of_decide_eq_true rfl⟩))
(.reject ⟨11, of_decide_eq_true rfl⟩))
(.reject ⟨962, of_decide_eq_true rfl⟩)))))
(.reject ⟨301, of_decide_eq_true rfl⟩))
(.reject ⟨12, of_decide_eq_true rfl⟩))
(.reject ⟨272, of_decide_eq_true rfl⟩))
(.reject ⟨239, of_decide_eq_true rfl⟩))
(.reject ⟨277, of_decide_eq_true rfl⟩))
(.reject ⟨537, of_decide_eq_true rfl⟩))))
(.reject ⟨404, of_decide_eq_true rfl⟩))
(.reject ⟨231, of_decide_eq_true rfl⟩))
(.reject ⟨201, of_decide_eq_true rfl⟩)))))))
(.reject ⟨64, of_decide_eq_true rfl⟩))
(.reject ⟨1171, of_decide_eq_true rfl⟩)))
(.reject ⟨935, of_decide_eq_true rfl⟩)))))))
(.reject ⟨476, of_decide_eq_true rfl⟩))))))))
(.reject ⟨433, of_decide_eq_true rfl⟩))
(.reject ⟨394, of_decide_eq_true rfl⟩))
(.reject ⟨217, of_decide_eq_true rfl⟩)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked477 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157363069332109047549610416668673 7588964764216659599179274871078623043327977998401517402741046270247176999458128256 cert477 = true := by
  decide +kernel
/-- The coverage subtree at node 421; `checked421` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert421 : Certificate 276 598 1497 := .split ⟨96, of_decide_eq_true rfl⟩ cert422 cert477
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked421 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964764216659599179274871078623043327977998401517402741046270247176999458128256 cert421 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964764216659599179274871078623043327977998401517402741046270247176999458128256 95236706530502080530590261300867448889438598962545157363069332109047549610416668673 7588964764216659599179274871078623043327977998401517481969208784511514593002078592 ⟨96, of_decide_eq_true rfl⟩ cert422 cert477 (by decide +kernel) checked422 checked477
/-- The coverage subtree at node 478; `checked478` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert478 : Certificate 276 598 1497 := (.reject ⟨1091, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked478 : Certificate.checkMask projection candidates clauses 95236706558771633567044410574200208901325295215784899633851072924728911237554634753 7588964735947106562725125597745863031441281745161775052731142940301477778776211840 cert478 = true := by
  decide +kernel
/-- The coverage subtree at node 420; `checked420` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert420 : Certificate 276 598 1497 := .split ⟨244, of_decide_eq_true rfl⟩ cert421 cert478
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked420 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964735947106562725125597745863031441281745161775052731142940301477778776211840 cert420 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964735947106562725125597745863031441281745161775052731142940301477778776211840 95236706558771633567044410574200208901325295215784899633851072924728911237554634753 7588964764216659599179274871078623043327977998401517402741046270247176999458128256 ⟨244, of_decide_eq_true rfl⟩ cert421 cert478 (by decide +kernel) checked421 checked478
/-- The coverage subtree at node 479; `checked479` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert479 : Certificate 276 598 1497 := (.reject ⟨1088, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked479 : Certificate.checkMask projection candidates clauses 95236706587041186603498559847532968913211991469024641983860976254674610458236551169 7588964679408000489816827051080343007667889238682290352711336280410079337412379008 cert479 = true := by
  decide +kernel
/-- The coverage subtree at node 419; `checked419` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert419 : Certificate 276 598 1497 := .split ⟨245, of_decide_eq_true rfl⟩ cert420 cert479
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked419 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964679408000489816827051080343007667889238682290352711336280410079337412379008 cert419 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964679408000489816827051080343007667889238682290352711336280410079337412379008 95236706587041186603498559847532968913211991469024641983860976254674610458236551169 7588964735947106562725125597745863031441281745161775052731142940301477778776211840 ⟨245, of_decide_eq_true rfl⟩ cert420 cert479 (by decide +kernel) checked420 checked479
/-- The coverage subtree at node 480; `checked480` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert480 : Certificate 276 598 1497 := (.reject ⟨923, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked480 : Certificate.checkMask projection candidates clauses 95236706530502080531001637440197750399977341258184494910086853561191606982709870593 7588964679408000489405450911750041497129146943042952726465652314001684371575226752 cert480 = true := by
  decide +kernel
/-- The coverage subtree at node 418; `checked418` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert418 : Certificate 276 598 1497 := .split ⟨208, of_decide_eq_true rfl⟩ cert419 cert480
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked418 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964679408000489405450911750041497129146943042952726465652314001684371575226752 cert418 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964679408000489405450911750041497129146943042952726465652314001684371575226752 95236706530502080531001637440197750399977341258184494910086853561191606982709870593 7588964679408000489816827051080343007667889238682290352711336280410079337412379008 ⟨208, of_decide_eq_true rfl⟩ cert419 cert480 (by decide +kernel) checked419 checked480
/-- The coverage subtree at node 481; `checked481` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert481 : Certificate 276 598 1497 := (.reject ⟨869, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked481 : Certificate.checkMask projection candidates clauses 95236706530502080530603116805221520811642934659283886584661347218733474359555129345 7588964679408000489392595407395969574924811246304223425645474690051422028892815744 cert481 = true := by
  decide +kernel
/-- The coverage subtree at node 417; `checked417` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert417 : Certificate 276 598 1497 := .split ⟨203, of_decide_eq_true rfl⟩ cert418 cert481
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked417 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964679408000489392595407395969574924811246304223425645474690051422028892815744 cert417 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964679408000489392595407395969574924811246304223425645474690051422028892815744 95236706530502080530603116805221520811642934659283886584661347218733474359555129345 7588964679408000489405450911750041497129146943042952726465652314001684371575226752 ⟨203, of_decide_eq_true rfl⟩ cert418 cert481 (by decide +kernel) checked418 checked481
/-- The coverage subtree at node 482; `checked482` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert482 : Certificate 276 598 1497 := (.reject ⟨867, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked482 : Certificate.checkMask projection candidates clauses 95236706530502080635902552969424635587356626646215589602736264995332323271183695873 7588964679408000384080303738838782877006783562633791106750379289502310774581838208 cert482 = true := by
  decide +kernel
/-- The coverage subtree at node 416; `checked416` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert416 : Certificate 276 598 1497 := .split ⟨216, of_decide_eq_true rfl⟩ cert417 cert482
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked416 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964679408000384080303738838782877006783562633791106750379289502310774581838208 cert416 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964679408000384080303738838782877006783562633791106750379289502310774581838208 95236706530502080635902552969424635587356626646215589602736264995332323271183695873 7588964679408000489392595407395969574924811246304223425645474690051422028892815744 ⟨216, of_decide_eq_true rfl⟩ cert417 cert482 (by decide +kernel) checked417 checked482
/-- The coverage subtree at node 483; `checked483` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert483 : Certificate 276 598 1497 := (.reject ⟨833, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked483 : Certificate.checkMask projection candidates clauses 95236706530502080530590261693186307351106146702281996234320320601180427295874875393 7588964679408000384080303346519924415339235822896952156271228283105095495579681152 cert483 = true := by
  decide +kernel
/-- The coverage subtree at node 415; `checked415` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert415 : Certificate 276 598 1497 := .split ⟨188, of_decide_eq_true rfl⟩ cert416 cert483
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked415 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964679408000384080303346519924415339235822896952156271228283105095495579681152 cert415 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964679408000384080303346519924415339235822896952156271228283105095495579681152 95236706530502080530590261693186307351106146702281996234320320601180427295874875393 7588964679408000384080303738838782877006783562633791106750379289502310774581838208 ⟨188, of_decide_eq_true rfl⟩ cert416 cert483 (by decide +kernel) checked416 checked483
/-- The coverage subtree at node 484; `checked484` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert484 : Certificate 276 598 1497 := (.reject ⟨826, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked484 : Certificate.checkMask projection candidates clauses 95236706530502080530590261398947163504855485897479367021460957346382515836623257601 7588964679408000384080303248440209799922348887962742418651440531505791675829141888 cert484 = true := by
  decide +kernel
/-- The coverage subtree at node 414; `checked414` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert414 : Certificate 276 598 1497 := .split ⟨186, of_decide_eq_true rfl⟩ cert415 cert484
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked414 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964679408000384080303248440209799922348887962742418651440531505791675829141888 cert414 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964679408000384080303248440209799922348887962742418651440531505791675829141888 95236706530502080530590261398947163504855485897479367021460957346382515836623257601 7588964679408000384080303346519924415339235822896952156271228283105095495579681152 ⟨186, of_decide_eq_true rfl⟩ cert415 cert484 (by decide +kernel) checked415 checked484
/-- The coverage subtree at node 485; `checked485` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert485 : Certificate 276 598 1497 := (.reject ⟨415, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked485 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283843587446422441275222130689 7588964679408000384080303248440209799922348887962742418649022679866562417479729536 cert485 = true := by
  decide +kernel
/-- The coverage subtree at node 413; `checked413` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert413 : Certificate 276 598 1497 := .split ⟨81, of_decide_eq_true rfl⟩ cert414 cert485
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked413 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964679408000384080303248440209799922348887962742418649022679866562417479729536 cert413 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964679408000384080303248440209799922348887962742418649022679866562417479729536 95236706530502080530590261300867448889438598962545157283843587446422441275222130689 7588964679408000384080303248440209799922348887962742418651440531505791675829141888 ⟨81, of_decide_eq_true rfl⟩ cert414 cert485 (by decide +kernel) checked414 checked485
/-- The coverage subtree at node 486; `checked486` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert486 : Certificate 276 598 1497 := (.reject ⟨405, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked486 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283842378520602826646047424513 7588964679408000384080303248440209799922348887962742418647813754046947788305023360 cert486 = true := by
  decide +kernel
/-- The coverage subtree at node 412; `checked412` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert412 : Certificate 276 598 1497 := .split ⟨80, of_decide_eq_true rfl⟩ cert413 cert486
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked412 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964679408000384080303248440209799922348887962742418647813754046947788305023360 cert412 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964679408000384080303248440209799922348887962742418647813754046947788305023360 95236706530502080530590261300867448889438598962545157283842378520602826646047424513 7588964679408000384080303248440209799922348887962742418649022679866562417479729536 ⟨80, of_decide_eq_true rfl⟩ cert413 cert486 (by decide +kernel) checked413 checked486
/-- The coverage subtree at node 487; `checked487` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert487 : Certificate 276 598 1497 := (.reject ⟨325, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked487 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841171955966453451695325185 7588964679408000384080303248440209799922348887962742418647811392863706353482416512 cert487 = true := by
  decide +kernel
/-- The coverage subtree at node 411; `checked411` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert411 : Certificate 276 598 1497 := .split ⟨71, of_decide_eq_true rfl⟩ cert412 cert487
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked411 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964679408000384080303248440209799922348887962742418647811392863706353482416512 cert411 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964679408000384080303248440209799922348887962742418647811392863706353482416512 95236706530502080530590261300867448889438598962545157283841171955966453451695325185 7588964679408000384080303248440209799922348887962742418647813754046947788305023360 ⟨71, of_decide_eq_true rfl⟩ cert412 cert487 (by decide +kernel) checked412 checked487
/-- The coverage subtree at node 488; `checked488` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert488 : Certificate 276 598 1497 := (.reject ⟨165, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked488 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783216414919229441 7588964679408000384080303248440209799922348887962742418647811392863701955435905408 cert488 = true := by
  decide +kernel
/-- The coverage subtree at node 410; `checked410` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert410 : Certificate 276 598 1497 := .split ⟨42, of_decide_eq_true rfl⟩ cert411 cert488
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked410 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964679408000384080303248440209799922348887962742418647811392863701955435905408 cert410 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964679408000384080303248440209799922348887962742418647811392863701955435905408 95236706530502080530590261300867448889438598962545157283841169594783216414919229441 7588964679408000384080303248440209799922348887962742418647811392863706353482416512 ⟨42, of_decide_eq_true rfl⟩ cert411 cert488 (by decide +kernel) checked411 checked488
/-- The coverage subtree at node 489; `checked489` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert489 : Certificate 276 598 1497 := (.reject ⟨97, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked489 : Certificate.checkMask projection candidates clauses 95236706530612508472138910321466404983235031369784375027395895779665812404453507073 7588964679297572442531654227841253706125916480723524675093085207981101567855116672 cert489 = true := by
  decide +kernel
/-- The coverage subtree at node 409; `checked409` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert409 : Certificate 276 598 1497 := .split ⟨236, of_decide_eq_true rfl⟩ cert410 cert489
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked409 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964679297572442531654227841253706125916480723524675093085207981101567855116672 cert409 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964679297572442531654227841253706125916480723524675093085207981101567855116672 95236706530612508472138910321466404983235031369784375027395895779665812404453507073 7588964679408000384080303248440209799922348887962742418647811392863701955435905408 ⟨236, of_decide_eq_true rfl⟩ cert410 cert489 (by decide +kernel) checked410 checked489
/-- The coverage subtree at node 490; `checked490` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert490 : Certificate 276 598 1497 := (.split ⟨78, of_decide_eq_true rfl⟩
(.reject ⟨124, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨125, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.reject ⟨395, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨172, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨398, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨233, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨138, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨56, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨88, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.reject ⟨89, of_decide_eq_true rfl⟩)
(.split ⟨270, of_decide_eq_true rfl⟩
(.reject ⟨133, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨209, of_decide_eq_true rfl⟩
(.reject ⟨402, of_decide_eq_true rfl⟩)
(.split ⟨193, of_decide_eq_true rfl⟩
(.reject ⟨485, of_decide_eq_true rfl⟩)
(.split ⟨210, of_decide_eq_true rfl⟩
(.reject ⟨486, of_decide_eq_true rfl⟩)
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨708, of_decide_eq_true rfl⟩)
(.split ⟨96, of_decide_eq_true rfl⟩
(.reject ⟨344, of_decide_eq_true rfl⟩)
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨345, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨474, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨33, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨32, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨34, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨35, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨477, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨710, of_decide_eq_true rfl⟩)
(.split ⟨185, of_decide_eq_true rfl⟩
(.reject ⟨531, of_decide_eq_true rfl⟩)
(.split ⟨184, of_decide_eq_true rfl⟩
(.reject ⟨182, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨534, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨629, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨527, of_decide_eq_true rfl⟩)
(.split ⟨231, of_decide_eq_true rfl⟩
(.reject ⟨613, of_decide_eq_true rfl⟩)
(.split ⟨150, of_decide_eq_true rfl⟩
(.reject ⟨711, of_decide_eq_true rfl⟩)
(.split ⟨156, of_decide_eq_true rfl⟩
(.reject ⟨680, of_decide_eq_true rfl⟩)
(.split ⟨188, of_decide_eq_true rfl⟩
(.reject ⟨714, of_decide_eq_true rfl⟩)
(.split ⟨216, of_decide_eq_true rfl⟩
(.reject ⟨716, of_decide_eq_true rfl⟩)
(.split ⟨203, of_decide_eq_true rfl⟩
(.reject ⟨246, of_decide_eq_true rfl⟩)
(.split ⟨236, of_decide_eq_true rfl⟩
(.reject ⟨717, of_decide_eq_true rfl⟩)
(.split ⟨42, of_decide_eq_true rfl⟩
(.reject ⟨720, of_decide_eq_true rfl⟩)
(.split ⟨186, of_decide_eq_true rfl⟩
(.reject ⟨183, of_decide_eq_true rfl⟩)
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨840, of_decide_eq_true rfl⟩)
(.split ⟨167, of_decide_eq_true rfl⟩
(.reject ⟨851, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.reject ⟨903, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨272, of_decide_eq_true rfl⟩)
(.split ⟨217, of_decide_eq_true rfl⟩
(.reject ⟨273, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.reject ⟨277, of_decide_eq_true rfl⟩)
(.split ⟨218, of_decide_eq_true rfl⟩
(.reject ⟨278, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨536, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.reject ⟨849, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.reject ⟨850, of_decide_eq_true rfl⟩)
(.split ⟨5, of_decide_eq_true rfl⟩
(.reject ⟨854, of_decide_eq_true rfl⟩)
(.split ⟨220, of_decide_eq_true rfl⟩
(.reject ⟨855, of_decide_eq_true rfl⟩)
(.split ⟨239, of_decide_eq_true rfl⟩
(.reject ⟨917, of_decide_eq_true rfl⟩)
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨1016, of_decide_eq_true rfl⟩)
(.split ⟨208, of_decide_eq_true rfl⟩
(.reject ⟨1018, of_decide_eq_true rfl⟩)
(.split ⟨273, of_decide_eq_true rfl⟩
(.split ⟨22, of_decide_eq_true rfl⟩
(.split ⟨138, of_decide_eq_true rfl⟩
(.accept ⟨591, of_decide_eq_true rfl⟩)
(.accept ⟨593, of_decide_eq_true rfl⟩))
(.reject ⟨64, of_decide_eq_true rfl⟩))
(.reject ⟨1171, of_decide_eq_true rfl⟩))))
(.reject ⟨935, of_decide_eq_true rfl⟩)))))))))))))))))))))))))))))))))))))))))))
(.reject ⟨217, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨173, of_decide_eq_true rfl⟩))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked490 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867542425543388140331922319670463436896469996555468801 7588964679297572442531654227841160170021127302936759639263791365867843588172366208 cert490 = true := by
  decide +kernel
/-- The coverage subtree at node 408; `checked408` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert408 : Certificate 276 598 1497 := .split ⟨166, of_decide_eq_true rfl⟩ cert409 cert490
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked408 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964679297572442531654227841160170021127302936759639263791365867843588172366208 cert408 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588964679297572442531654227841160170021127302936759639263791365867843588172366208 95236706530502080530590261300867542425543388140331922319670463436896469996555468801 7588964679297572442531654227841253706125916480723524675093085207981101567855116672 ⟨166, of_decide_eq_true rfl⟩ cert409 cert490 (by decide +kernel) checked409 checked490
/-- The coverage subtree at node 491; `checked491` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert491 : Certificate 276 598 1497 := (.reject ⟨1131, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked491 : Certificate.checkMask projection candidates clauses 95236822322591317846785684871852457577346452232529822924405209052367219930002358273 7588848887208335126336230656856151482113274032952093998699751908283835675042726272 cert491 = true := by
  decide +kernel
/-- The coverage subtree at node 407; `checked407` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert407 : Certificate 276 598 1497 := .split ⟨256, of_decide_eq_true rfl⟩ cert408 cert491
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked407 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588848887208335126336230656856151482113274032952093998699751908283835675042726272 cert407 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588848887208335126336230656856151482113274032952093998699751908283835675042726272 95236822322591317846785684871852457577346452232529822924405209052367219930002358273 7588964679297572442531654227841160170021127302936759639263791365867843588172366208 ⟨256, of_decide_eq_true rfl⟩ cert408 cert491 (by decide +kernel) checked408 checked491
/-- The coverage subtree at node 492; `checked492` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert492 : Certificate 276 598 1497 := (.reject ⟨1133, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked492 : Certificate.checkMask projection candidates clauses 95236938114680555162981108442837466265254305502514488564969248509951227843131998209 7588617303029860493945383514886134106297567492982762717571672993115819848783446400 cert492 = true := by
  decide +kernel
/-- The coverage subtree at node 406; `checked406` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert406 : Certificate 276 598 1497 := .split ⟨257, of_decide_eq_true rfl⟩ cert407 cert492
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked406 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588617303029860493945383514886134106297567492982762717571672993115819848783446400 cert406 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588617303029860493945383514886134106297567492982762717571672993115819848783446400 95236938114680555162981108442837466265254305502514488564969248509951227843131998209 7588848887208335126336230656856151482113274032952093998699751908283835675042726272 ⟨257, of_decide_eq_true rfl⟩ cert407 cert492 (by decide +kernel) checked407 checked492
/-- The coverage subtree at node 493; `checked493` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert493 : Certificate 276 598 1497 := (.reject ⟨1112, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked493 : Certificate.checkMask projection candidates clauses 95236713767507657862852475274054011932432839791919198886376422060882212511443320833 7588610066024283161683169541699571063303326663608721115036420527016819354212843904 cert493 = true := by
  decide +kernel
/-- The coverage subtree at node 405; `checked405` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert405 : Certificate 276 598 1497 := .split ⟨252, of_decide_eq_true rfl⟩ cert406 cert493
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked405 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588610066024283161683169541699571063303326663608721115036420527016819354212843904 cert405 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588610066024283161683169541699571063303326663608721115036420527016819354212843904 95236713767507657862852475274054011932432839791919198886376422060882212511443320833 7588617303029860493945383514886134106297567492982762717571672993115819848783446400 ⟨252, of_decide_eq_true rfl⟩ cert406 cert493 (by decide +kernel) checked406 checked493
/-- The coverage subtree at node 494; `checked494` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert494 : Certificate 276 598 1497 := (.reject ⟨701, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked494 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867454735445148286156830098580500459915290640602890241 7588610066024283161683169541699565217296777339997048300297089661884740730482672000 cert494 = true := by
  decide +kernel
/-- The coverage subtree at node 404; `checked404` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert404 : Certificate 276 598 1497 := .split ⟨162, of_decide_eq_true rfl⟩ cert405 cert494
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked404 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588610066024283161683169541699565217296777339997048300297089661884740730482672000 cert404 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588610066024283161683169541699565217296777339997048300297089661884740730482672000 95236706530502080530590261300867454735445148286156830098580500459915290640602890241 7588610066024283161683169541699571063303326663608721115036420527016819354212843904 ⟨162, of_decide_eq_true rfl⟩ cert405 cert494 (by decide +kernel) checked405 checked494
/-- The coverage subtree at node 495; `checked495` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert495 : Certificate 276 598 1497 := (.reject ⟨997, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked495 : Certificate.checkMask projection candidates clauses 95236706530502511889736935711104163561679991276635935478151930243942909674636705793 7588610066023851802536495131462850545055385025906270105986329012725043072718684544 cert495 = true := by
  decide +kernel
/-- The coverage subtree at node 403; `checked403` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert403 : Certificate 276 598 1497 := .split ⟨228, of_decide_eq_true rfl⟩ cert404 cert495
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked403 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588610066023851802536495131462850545055385025906270105986329012725043072718684544 cert403 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588610066023851802536495131462850545055385025906270105986329012725043072718684544 95236706530502511889736935711104163561679991276635935478151930243942909674636705793 7588610066024283161683169541699565217296777339997048300297089661884740730482672000 ⟨228, of_decide_eq_true rfl⟩ cert404 cert495 (by decide +kernel) checked404 checked495
/-- The coverage subtree at node 496; `checked496` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert496 : Certificate 276 598 1497 := (.reject ⟨991, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked496 : Certificate.checkMask projection candidates clauses 95236706530502107490536928451507243556453685982175830920985592135355693120482967553 7588610066023824842589827980823055878040298006275596468841906472152561969108435328 cert496 = true := by
  decide +kernel
/-- The coverage subtree at node 402; `checked402` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert402 : Certificate 276 598 1497 := .split ⟨224, of_decide_eq_true rfl⟩ cert403 cert496
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked402 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588610066023824842589827980823055878040298006275596468841906472152561969108435328 cert402 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588610066023824842589827980823055878040298006275596468841906472152561969108435328 95236706530502107490536928451507243556453685982175830920985592135355693120482967553 7588610066023851802536495131462850545055385025906270105986329012725043072718684544 ⟨224, of_decide_eq_true rfl⟩ cert403 cert496 (by decide +kernel) checked403 checked496
/-- The coverage subtree at node 497; `checked497` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert497 : Certificate 276 598 1497 := (.reject ⟨989, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked497 : Certificate.checkMask projection candidates clauses 95236706530502094010563594876187346222946142472360494102413380865069452568677842945 7588610066023811362616494405503158544532754496460259650269695201866321417303310720 cert497 = true := by
  decide +kernel
/-- The coverage subtree at node 401; `checked401` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert401 : Certificate 276 598 1497 := .split ⟨223, of_decide_eq_true rfl⟩ cert402 cert497
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked401 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588610066023811362616494405503158544532754496460259650269695201866321417303310720 cert401 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588610066023811362616494405503158544532754496460259650269695201866321417303310720 95236706530502094010563594876187346222946142472360494102413380865069452568677842945 7588610066023824842589827980823055878040298006275596468841906472152561969108435328 ⟨223, of_decide_eq_true rfl⟩ cert402 cert497 (by decide +kernel) checked402 checked497
/-- The coverage subtree at node 498; `checked498` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert498 : Certificate 276 598 1497 := (.reject ⟨609, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked498 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212291750625281 7588610066023811362616494405503158544532754496460259650269695201866321142425403776 cert498 = true := by
  decide +kernel
/-- The coverage subtree at node 400; `checked400` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert400 : Certificate 276 598 1497 := .split ⟨38, of_decide_eq_true rfl⟩ cert401 cert498
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked400 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588610066023811362616494405503158544532754496460259650269695201866321142425403776 cert400 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588610066023811362616494405503158544532754496460259650269695201866321142425403776 95236706530502080530590261300867448889438598962545157283841169594783212291750625281 7588610066023811362616494405503158544532754496460259650269695201866321417303310720 ⟨38, of_decide_eq_true rfl⟩ cert401 cert498 (by decide +kernel) checked401 checked498
/-- The coverage subtree at node 499; `checked499` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert499 : Certificate 276 598 1497 := (.reject ⟨436, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked499 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283995912099693884551235108865 7588610066023811362616494405503158544532754496460259650114952696955648608063013248 cert499 = true := by
  decide +kernel
/-- The coverage subtree at node 399; `checked399` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert399 : Certificate 276 598 1497 := .split ⟨87, of_decide_eq_true rfl⟩ cert400 cert499
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked399 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588610066023811362616494405503158544532754496460259650114952696955648608063013248 cert399 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588610066023811362616494405503158544532754496460259650114952696955648608063013248 95236706530502080530590261300867448889438598962545157283995912099693884551235108865 7588610066023811362616494405503158544532754496460259650269695201866321142425403776 ⟨87, of_decide_eq_true rfl⟩ cert400 cert499 (by decide +kernel) checked400 checked499
/-- The coverage subtree at node 500; `checked500` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert500 : Certificate 276 598 1497 := (.reject ⟨427, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked500 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283879855221010880150463315969 7588610066023811362616494405503158544532754496460259650076267070727980474472415616 cert500 = true := by
  decide +kernel
/-- The coverage subtree at node 398; `checked398` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert398 : Certificate 276 598 1497 := .split ⟨85, of_decide_eq_true rfl⟩ cert399 cert500
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked398 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588610066023811362616494405503158544532754496460259650076267070727980474472415616 cert398 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588610066023811362616494405503158544532754496460259650076267070727980474472415616 95236706530502080530590261300867448889438598962545157283879855221010880150463315969 7588610066023811362616494405503158544532754496460259650114952696955648608063013248 ⟨85, of_decide_eq_true rfl⟩ cert399 cert500 (by decide +kernel) checked399 checked500
/-- The coverage subtree at node 501; `checked501` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert501 : Certificate 276 598 1497 := (.reject ⟨391, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked501 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841320710510663845519556609 7588610066023811362616494405503158544532754496460259650076115955000528645825577344 cert501 = true := by
  decide +kernel
/-- The coverage subtree at node 397; `checked397` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert397 : Certificate 276 598 1497 := .split ⟨77, of_decide_eq_true rfl⟩ cert398 cert501
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked397 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588610066023811362616494405503158544532754496460259650076115955000528645825577344 cert397 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588610066023811362616494405503158544532754496460259650076115955000528645825577344 95236706530502080530590261300867448889438598962545157283841320710510663845519556609 7588610066023811362616494405503158544532754496460259650076267070727980474472415616 ⟨77, of_decide_eq_true rfl⟩ cert398 cert501 (by decide +kernel) checked398 checked501
/-- The coverage subtree at node 502; `checked502` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert502 : Certificate 276 598 1497 := (.reject ⟨176, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked502 : Certificate.checkMask projection candidates clauses 95236706530529687515977423556017187912887707064354961719729851141003862113767915521 7588610065996204377229332150353419521083646394650455214187434408779878548930380160 cert502 = true := by
  decide +kernel
/-- The coverage subtree at node 396; `checked396` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert396 : Certificate 276 598 1497 := .split ⟨234, of_decide_eq_true rfl⟩ cert397 cert502
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked396 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588610065996204377229332150353419521083646394650455214187434408779878548930380160 cert396 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 7588610065996204377229332150353419521083646394650455214187434408779878548930380160 95236706530529687515977423556017187912887707064354961719729851141003862113767915521 7588610066023811362616494405503158544532754496460259650076115955000528645825577344 ⟨234, of_decide_eq_true rfl⟩ cert397 cert502 (by decide +kernel) checked397 checked502
/-- The coverage subtree at node 503; `checked503` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert503 : Certificate 276 598 1497 := (.reject ⟨216, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked503 : Certificate.checkMask projection candidates clauses 102825256890758834713869409374396819618510500677592577288731061820325806880955564033 59705739450193950184076824048792011744679603035209297542183237283684847534464 cert503 = true := by
  decide +kernel
/-- The coverage subtree at node 395; `checked395` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert395 : Certificate 276 598 1497 := .split ⟨272, of_decide_eq_true rfl⟩ cert396 cert503
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked395 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 59705739450193950184076824048792011744679603035209297542183237283684847534464 cert395 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 59705739450193950184076824048792011744679603035209297542183237283684847534464 102825256890758834713869409374396819618510500677592577288731061820325806880955564033 7588610065996204377229332150353419521083646394650455214187434408779878548930380160 ⟨272, of_decide_eq_true rfl⟩ cert396 cert503 (by decide +kernel) checked396 checked503
/-- The coverage subtree at node 504; `checked504` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert504 : Certificate 276 598 1497 := (.reject ⟨214, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked504 : Certificate.checkMask projection candidates clauses 95236708339753474863655814794164089650187159169888667684474982711307962140515368961 57896488055860884630583527408031263184472259524808663729066712533561204883840 cert504 = true := by
  decide +kernel
/-- The coverage subtree at node 394; `checked394` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert394 : Certificate 276 598 1497 := .split ⟨250, of_decide_eq_true rfl⟩ cert395 cert504
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked394 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 57896488055860884630583527408031263184472259524808663729066712533561204883840 cert394 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 57896488055860884630583527408031263184472259524808663729066712533561204883840 95236708339753474863655814794164089650187159169888667684474982711307962140515368961 59705739450193950184076824048792011744679603035209297542183237283684847534464 ⟨250, of_decide_eq_true rfl⟩ cert395 cert504 (by decide +kernel) checked395 checked504
/-- The coverage subtree at node 505; `checked505` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert505 : Certificate 276 598 1497 := (.reject ⟨213, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked505 : Certificate.checkMask projection candidates clauses 95236706530502080530590262085505165812773694442018835184799471607577642574877032449 57896488055860884629798889691107928088992785846907705427053918103003200569728 cert505 = true := by
  decide +kernel
/-- The coverage subtree at node 393; `checked393` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert393 : Certificate 276 598 1497 := .split ⟨189, of_decide_eq_true rfl⟩ cert394 cert505
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked393 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 57896488055860884629798889691107928088992785846907705427053918103003200569728 cert393 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 57896488055860884629798889691107928088992785846907705427053918103003200569728 95236706530502080530590262085505165812773694442018835184799471607577642574877032449 57896488055860884630583527408031263184472259524808663729066712533561204883840 ⟨189, of_decide_eq_true rfl⟩ cert394 cert505 (by decide +kernel) checked394 checked505
/-- The coverage subtree at node 506; `checked506` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert506 : Certificate 276 598 1497 := (.reject ⟨212, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked506 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962550349580699704422411742513201938433 57896488055860884629798889691107928088992780654610846892226289572506871349632 cert506 = true := by
  decide +kernel
/-- The coverage subtree at node 392; `checked392` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert392 : Certificate 276 598 1497 := .split ⟨112, of_decide_eq_true rfl⟩ cert393 cert506
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked392 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 57896488055860884629798889691107928088992780654610846892226289572506871349632 cert392 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 57896488055860884629798889691107928088992780654610846892226289572506871349632 95236706530502080530590261300867448889438598962550349580699704422411742513201938433 57896488055860884629798889691107928088992785846907705427053918103003200569728 ⟨112, of_decide_eq_true rfl⟩ cert393 cert506 (by decide +kernel) checked393 checked506
/-- The coverage subtree at node 507; `checked507` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert507 : Certificate 276 598 1497 := (.reject ⟨210, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked507 : Certificate.checkMask projection candidates clauses 95236706530502080530591064769889578384576369943591327865142430696280103413290369025 57896488055860883826329867561612790318011734484029545631124792681110453698944 cert507 = true := by
  decide +kernel
/-- The coverage subtree at node 391; `checked391` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert391 : Certificate 276 598 1497 := .split ⟨199, of_decide_eq_true rfl⟩ cert392 cert507
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked391 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 57896488055860883826329867561612790318011734484029545631124792681110453698944 cert391 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 57896488055860883826329867561612790318011734484029545631124792681110453698944 95236706530502080530591064769889578384576369943591327865142430696280103413290369025 57896488055860884629798889691107928088992780654610846892226289572506871349632 ⟨199, of_decide_eq_true rfl⟩ cert392 cert507 (by decide +kernel) checked392 checked507
/-- The coverage subtree at node 508; `checked508` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert508 : Certificate 276 598 1497 := (.reject ⟨199, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked508 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212021167685633 57896488055860883826329867561612790318011734484029545631124792681106158731648 cert508 = true := by
  decide +kernel
/-- The coverage subtree at node 390; `checked390` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert390 : Certificate 276 598 1497 := .split ⟨32, of_decide_eq_true rfl⟩ cert391 cert508
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked390 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 57896488055860883826329867561612790318011734484029545631124792681106158731648 cert390 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 57896488055860883826329867561612790318011734484029545631124792681106158731648 95236706530502080530590261300867448889438598962545157283841169594783212021167685633 57896488055860883826329867561612790318011734484029545631124792681110453698944 ⟨32, of_decide_eq_true rfl⟩ cert391 cert508 (by decide +kernel) checked391 checked508
/-- The coverage subtree at node 388; `checked388` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert388 : Certificate 276 598 1497 := .split ⟨176, of_decide_eq_true rfl⟩ cert389 cert390
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked388 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270807040821736243201 57896488055860883826329867561612790318011734484029545631124792681106158731648 cert388 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270807040821736243201 57896488055860883826329867561612790318011734484029545631124792681106158731648 95236706530502080530590261300867448889438598962545157283841169594783212016872718337 57896488055860883826329963342584094436065381880718742525448768852301295206784 ⟨176, of_decide_eq_true rfl⟩ cert389 cert390 (by decide +kernel) checked389 checked390
/-- The coverage subtree at node 386; `checked386` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert386 : Certificate 276 598 1497 := .split ⟨48, of_decide_eq_true rfl⟩ cert387 cert388
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked386 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806759346759532545 57896488055860883826329867561612790318011734484029545631124792681106158731648 cert386 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806759346759532545 57896488055860883826329867561612790318011734484029545631124792681106158731648 95236706530502080530590261300771667918134480908897760594644275270807040821736243201 57896488055860883826329867561612790318011734484029545631124792962581135442304 ⟨48, of_decide_eq_true rfl⟩ cert387 cert388 (by decide +kernel) checked387 checked388
/-- The coverage subtree at node 509; `checked509` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert509 : Certificate 276 598 1497 := (.reject ⟨28, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked509 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806759346759532801 57896488055860883826329867561612790318011734484029545631124792681106158731392 cert509 = true := by
  decide +kernel
/-- The coverage subtree at node 385; `checked385` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert385 : Certificate 276 598 1497 := .split ⟨8, of_decide_eq_true rfl⟩ cert386 cert509
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked385 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806759346759532545 57896488055860883826329867561612790318011734484029545631124792681106158731392 cert385 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806759346759532545 57896488055860883826329867561612790318011734484029545631124792681106158731392 95236706530502080530590261300771667918134480908897760594644275270806759346759532801 57896488055860883826329867561612790318011734484029545631124792681106158731648 ⟨8, of_decide_eq_true rfl⟩ cert386 cert509 (by decide +kernel) checked386 checked509
/-- The coverage subtree at node 510; `checked510` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert510 : Certificate 276 598 1497 := (.reject ⟨103, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked510 : Certificate.checkMask projection candidates clauses 95236706530502080530591868238815926908410022870990101757246797473800542139594833921 57896488055860882219391823302622514776049642142866943108921798898313323430016 cert510 = true := by
  decide +kernel
/-- The coverage subtree at node 384; `checked384` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert384 : Certificate 276 598 1497 := .split ⟨200, of_decide_eq_true rfl⟩ cert385 cert510
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked384 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806759346759532545 57896488055860882219391823302622514776049642142866943108921798898313323430016 cert384 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806759346759532545 57896488055860882219391823302622514776049642142866943108921798898313323430016 95236706530502080530591868238815926908410022870990101757246797473800542139594833921 57896488055860883826329867561612790318011734484029545631124792681106158731392 ⟨200, of_decide_eq_true rfl⟩ cert385 cert510 (by decide +kernel) checked385 checked510
/-- The coverage subtree at node 182; `checked182` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert182 : Certificate 276 598 1497 := .split ⟨46, of_decide_eq_true rfl⟩ cert183 cert384
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked182 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 57896488055860882219391823302622514776049642142866943108921798898313323430016 cert182 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 57896488055860882219391823302622514776049642142866943108921798898313323430016 95236706530502080530590261300771667918134480908897760594644275270806759346759532545 57896488055860882219391823302622514776049642142866943108921798968682067607680 ⟨46, of_decide_eq_true rfl⟩ cert183 cert384 (by decide +kernel) checked183 checked384
/-- The coverage subtree at node 511; `checked511` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert511 : Certificate 276 598 1497 := (.reject ⟨665, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked511 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918145631281497025906215043129943013158768345089 57896488055860882219391823302622503625677042877555372341062662574132570439808 cert511 = true := by
  decide +kernel
/-- The coverage subtree at node 181; `checked181` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert181 : Certificate 276 598 1497 := .split ⟨143, of_decide_eq_true rfl⟩ cert182 cert511
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked181 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 57896488055860882219391823302622503625677042877555372341062662574132570439808 cert181 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 57896488055860882219391823302622503625677042877555372341062662574132570439808 95236706530502080530590261300771667918145631281497025906215043129943013158768345089 57896488055860882219391823302622514776049642142866943108921798898313323430016 ⟨143, of_decide_eq_true rfl⟩ cert182 cert511 (by decide +kernel) checked182 checked511
/-- The coverage subtree at node 512; `checked512` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert512 : Certificate 276 598 1497 := (.reject ⟨303, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked512 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275344593665272853561345 57896488055860882219391823302622503625677042877555372340988875597837732233344 cert512 = true := by
  decide +kernel
/-- The coverage subtree at node 180; `checked180` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert180 : Certificate 276 598 1497 := .split ⟨66, of_decide_eq_true rfl⟩ cert181 cert512
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked180 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 57896488055860882219391823302622503625677042877555372340988875597837732233344 cert180 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 57896488055860882219391823302622503625677042877555372340988875597837732233344 95236706530502080530590261300771667918134480908897760594644275344593665272853561345 57896488055860882219391823302622503625677042877555372341062662574132570439808 ⟨66, of_decide_eq_true rfl⟩ cert181 cert512 (by decide +kernel) checked181 checked512
/-- The coverage subtree at node 513; `checked513` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert513 : Certificate 276 598 1497 := (.reject ⟨254, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked513 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270878746572053282817 57896488055860882219391823302622503625677042877555372340988803540243694305408 cert513 = true := by
  decide +kernel
/-- The coverage subtree at node 179; `checked179` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert179 : Certificate 276 598 1497 := .split ⟨56, of_decide_eq_true rfl⟩ cert180 cert513
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked179 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 57896488055860882219391823302622503625677042877555372340988803540243694305408 cert179 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 57896488055860882219391823302622503625677042877555372340988803540243694305408 95236706530502080530590261300771667918134480908897760594644275270878746572053282817 57896488055860882219391823302622503625677042877555372340988875597837732233344 ⟨56, of_decide_eq_true rfl⟩ cert180 cert513 (by decide +kernel) checked180 checked513
/-- The coverage subtree at node 514; `checked514` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert514 : Certificate 276 598 1497 := (.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨105, of_decide_eq_true rfl⟩)
(.split ⟨200, of_decide_eq_true rfl⟩
(.reject ⟨136, of_decide_eq_true rfl⟩)
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.reject ⟨248, of_decide_eq_true rfl⟩)
(.split ⟨236, of_decide_eq_true rfl⟩
(.reject ⟨258, of_decide_eq_true rfl⟩)
(.split ⟨166, of_decide_eq_true rfl⟩
(.reject ⟨97, of_decide_eq_true rfl⟩)
(.split ⟨78, of_decide_eq_true rfl⟩
(.reject ⟨124, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨125, of_decide_eq_true rfl⟩)
(.split ⟨138, of_decide_eq_true rfl⟩
(.reject ⟨147, of_decide_eq_true rfl⟩)
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨122, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨159, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨260, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨93, of_decide_eq_true rfl⟩)
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨94, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨56, of_decide_eq_true rfl⟩)
(.split ⟨270, of_decide_eq_true rfl⟩
(.reject ⟨133, of_decide_eq_true rfl⟩)
(.split ⟨55, of_decide_eq_true rfl⟩
(.reject ⟨261, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.reject ⟨262, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨263, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨264, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.reject ⟨265, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨267, of_decide_eq_true rfl⟩)
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨60, of_decide_eq_true rfl⟩)
(.split ⟨162, of_decide_eq_true rfl⟩
(.reject ⟨268, of_decide_eq_true rfl⟩)
(.split ⟨209, of_decide_eq_true rfl⟩
(.reject ⟨269, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨271, of_decide_eq_true rfl⟩)
(.split ⟨203, of_decide_eq_true rfl⟩
(.reject ⟨274, of_decide_eq_true rfl⟩)
(.split ⟨218, of_decide_eq_true rfl⟩
(.reject ⟨278, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨251, of_decide_eq_true rfl⟩
(.reject ⟨286, of_decide_eq_true rfl⟩)
(.split ⟨185, of_decide_eq_true rfl⟩
(.reject ⟨288, of_decide_eq_true rfl⟩)
(.split ⟨96, of_decide_eq_true rfl⟩
(.reject ⟨98, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨120, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨139, of_decide_eq_true rfl⟩)
(.split ⟨184, of_decide_eq_true rfl⟩
(.reject ⟨182, of_decide_eq_true rfl⟩)
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨257, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨290, of_decide_eq_true rfl⟩)
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨345, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.reject ⟨395, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨172, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨398, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨82, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨474, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨33, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨32, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨34, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨35, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨477, of_decide_eq_true rfl⟩)
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨193, of_decide_eq_true rfl⟩
(.reject ⟨485, of_decide_eq_true rfl⟩)
(.split ⟨210, of_decide_eq_true rfl⟩
(.reject ⟨486, of_decide_eq_true rfl⟩)
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨183, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨527, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨534, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨265, of_decide_eq_true rfl⟩
(.reject ⟨252, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨536, of_decide_eq_true rfl⟩)
(.accept ⟨595, of_decide_eq_true rfl⟩))))))
(.reject ⟨516, of_decide_eq_true rfl⟩))
(.reject ⟨307, of_decide_eq_true rfl⟩))
(.reject ⟨502, of_decide_eq_true rfl⟩))))
(.reject ⟨483, of_decide_eq_true rfl⟩))))))))
(.reject ⟨429, of_decide_eq_true rfl⟩))
(.reject ⟨433, of_decide_eq_true rfl⟩))
(.reject ⟨423, of_decide_eq_true rfl⟩))))))))))))))))
(.reject ⟨279, of_decide_eq_true rfl⟩))))))))))))))))))
(.reject ⟨92, of_decide_eq_true rfl⟩)))))))))))
(.reject ⟨224, of_decide_eq_true rfl⟩))
(.reject ⟨222, of_decide_eq_true rfl⟩))
(.reject ⟨220, of_decide_eq_true rfl⟩))
(.reject ⟨1, of_decide_eq_true rfl⟩))
(.reject ⟨103, of_decide_eq_true rfl⟩))
(.reject ⟨45, of_decide_eq_true rfl⟩))))
(.reject ⟨87, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked514 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275289253433051724906497 57896488055860882219391823302622503625677042877555372340970356796169984753792 cert514 = true := by
  decide +kernel
/-- The coverage subtree at node 178; `checked178` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert178 : Certificate 276 598 1497 := .split ⟨64, of_decide_eq_true rfl⟩ cert179 cert514
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked178 : Certificate.checkMask projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 57896488055860882219391823302622503625677042877555372340970356796169984753792 cert178 = true := by
  exact Certificate.checkMask_split projection candidates clauses 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 57896488055860882219391823302622503625677042877555372340970356796169984753792 95236706530502080530590261300771667918134480908897760594644275289253433051724906497 57896488055860882219391823302622503625677042877555372340988803540243694305408 ⟨64, of_decide_eq_true rfl⟩ cert179 cert514 (by decide +kernel) checked179 checked514
/-- The coverage subtree at node 176; `checked176` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert176 : Certificate 276 598 1497 := .split ⟨275, of_decide_eq_true rfl⟩ cert177 cert178
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked176 : Certificate.checkMask projection candidates clauses 34528303648448047064357076712536702085559267188518400555525137466465930065352589313 57896488055860882219391823302622503625677042877555372340970356796169984753792 cert176 = true := by
  exact Certificate.checkMask_split projection candidates clauses 34528303648448047064357076712536702085559267188518400555525137466465930065352589313 57896488055860882219391823302622503625677042877555372340970356796169984753792 95236706530502080530590261300771667918134480908897760594644275270806688978015354881 60708460778542089327115403980058268455078839397422237594491478774697555082647519360 ⟨275, of_decide_eq_true rfl⟩ cert177 cert178 (by decide +kernel) checked177 checked178
/-- The coverage subtree at node 174; `checked174` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert174 : Certificate 276 598 1497 := .split ⟨105, of_decide_eq_true rfl⟩ cert175 cert176
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked174 : Certificate.checkMask projection candidates clauses 34528303648448047064357076712536702085559267188518359990705930163125082170850017281 57896488055860882219391823302622503625677042877555372340970356796169984753792 cert174 = true := by
  exact Certificate.checkMask_split projection candidates clauses 34528303648448047064357076712536702085559267188518359990705930163125082170850017281 57896488055860882219391823302622503625677042877555372340970356796169984753792 34528303648448047064357076712536702085559267188518400555525137466465930065352589313 57896488055860882219391823302622503625677042918120191548273697644064487325824 ⟨105, of_decide_eq_true rfl⟩ cert175 cert176 (by decide +kernel) checked175 checked176
/-- The coverage subtree at node 172; `checked172` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert172 : Certificate 276 598 1497 := .split ⟨274, of_decide_eq_true rfl⟩ cert173 cert174
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked172 : Certificate.checkMask projection candidates clauses 4174102207421030331240484418419219169271660328328679971146361260954702714518634497 57896488055860882219391823302622503625677042877555372340970356796169984753792 cert172 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4174102207421030331240484418419219169271660328328679971146361260954702714518634497 57896488055860882219391823302622503625677042877555372340970356796169984753792 34528303648448047064357076712536702085559267188518359990705930163125082170850017281 30354259337515072593998811685940785538791232537232557574931909872527175626316136576 ⟨274, of_decide_eq_true rfl⟩ cert173 cert174 (by decide +kernel) checked173 checked174
/-- The coverage subtree at node 515; `checked515` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert515 : Certificate 276 598 1497 := (.reject ⟨507, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked515 : Certificate.checkMask projection candidates clauses 4174102207421030331240484418419219169271660328329978045360994967861835338600939521 57896488055860882219391823302622503625677041579481157707263449663545902448768 cert515 = true := by
  decide +kernel
/-- The coverage subtree at node 171; `checked171` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert171 : Certificate 276 598 1497 := .split ⟨110, of_decide_eq_true rfl⟩ cert172 cert515
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked171 : Certificate.checkMask projection candidates clauses 4174102207421030331240484418419219169271660328328679971146361260954702714518634497 57896488055860882219391823302622503625677041579481157707263449663545902448768 cert171 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4174102207421030331240484418419219169271660328328679971146361260954702714518634497 57896488055860882219391823302622503625677041579481157707263449663545902448768 4174102207421030331240484418419219169271660328329978045360994967861835338600939521 57896488055860882219391823302622503625677042877555372340970356796169984753792 ⟨110, of_decide_eq_true rfl⟩ cert172 cert515 (by decide +kernel) checked172 checked515
/-- The coverage subtree at node 516; `checked516` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert516 : Certificate 276 598 1497 := (.reject ⟨1126, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked516 : Certificate.checkMask projection candidates clauses 4174160103465648989338196203911723513225586963321012791428380989746706671083454465 443437202784507606330798278549699042049246660875687534657659589337628800 cert516 = true := by
  decide +kernel
/-- The coverage subtree at node 170; `checked170` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert170 : Certificate 276 598 1497 := .split ⟨255, of_decide_eq_true rfl⟩ cert171 cert516
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked170 : Certificate.checkMask projection candidates clauses 4174102207421030331240484418419219169271660328328679971146361260954702714518634497 443437202784507606330798278549699042049246660875687534657659589337628800 cert170 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4174102207421030331240484418419219169271660328328679971146361260954702714518634497 443437202784507606330798278549699042049246660875687534657659589337628800 4174160103465648989338196203911723513225586963321012791428380989746706671083454465 57896488055860882219391823302622503625677041579481157707263449663545902448768 ⟨255, of_decide_eq_true rfl⟩ cert171 cert516 (by decide +kernel) checked171 checked516
/-- The coverage subtree at node 517; `checked517` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert517 : Certificate 276 598 1497 := (.reject ⟨1054, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked517 : Certificate.checkMask projection candidates clauses 4174102207421030331243698294507737149822744252513362296351405666942268300189237249 443437202781293730242280297998615117864564335670643128670094003667026048 cert517 = true := by
  decide +kernel
/-- The coverage subtree at node 169; `checked169` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert169 : Certificate 276 598 1497 := .split ⟨201, of_decide_eq_true rfl⟩ cert170 cert517
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked169 : Certificate.checkMask projection candidates clauses 4174102207421030331240484418419219169271660328328679971146361260954702714518634497 443437202781293730242280297998615117864564335670643128670094003667026048 cert169 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4174102207421030331240484418419219169271660328328679971146361260954702714518634497 443437202781293730242280297998615117864564335670643128670094003667026048 4174102207421030331243698294507737149822744252513362296351405666942268300189237249 443437202784507606330798278549699042049246660875687534657659589337628800 ⟨201, of_decide_eq_true rfl⟩ cert170 cert517 (by decide +kernel) checked170 checked517
/-- The coverage subtree at node 518; `checked518` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert518 : Certificate 276 598 1497 := (.reject ⟨57, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked518 : Certificate.checkMask projection candidates clauses 4174102207421030331240484418419219169271660328328679971146361260954702714519683073 443437202781293730242280297998615117864564335670643128670094003665977472 cert518 = true := by
  decide +kernel
/-- The coverage subtree at node 168; `checked168` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert168 : Certificate 276 598 1497 := .split ⟨20, of_decide_eq_true rfl⟩ cert169 cert518
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked168 : Certificate.checkMask projection candidates clauses 4174102207421030331240484418419219169271660328328679971146361260954702714518634497 443437202781293730242280297998615117864564335670643128670094003665977472 cert168 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4174102207421030331240484418419219169271660328328679971146361260954702714518634497 443437202781293730242280297998615117864564335670643128670094003665977472 4174102207421030331240484418419219169271660328328679971146361260954702714519683073 443437202781293730242280297998615117864564335670643128670094003667026048 ⟨20, of_decide_eq_true rfl⟩ cert169 cert518 (by decide +kernel) checked169 checked518
/-- The coverage subtree at node 519; `checked519` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert519 : Certificate 276 598 1497 := (.reject ⟨1052, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked519 : Certificate.checkMask projection candidates clauses 4174102207421030331240484418419219169271660328328679971146361260954702714552188929 443437202781293730242280297998615117864564335670643128670094003632423040 cert519 = true := by
  decide +kernel
/-- The coverage subtree at node 167; `checked167` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert167 : Certificate 276 598 1497 := .split ⟨25, of_decide_eq_true rfl⟩ cert168 cert519
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked167 : Certificate.checkMask projection candidates clauses 4174102207421030331240484418419219169271660328328679971146361260954702714518634497 443437202781293730242280297998615117864564335670643128670094003632423040 cert167 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4174102207421030331240484418419219169271660328328679971146361260954702714518634497 443437202781293730242280297998615117864564335670643128670094003632423040 4174102207421030331240484418419219169271660328328679971146361260954702714552188929 443437202781293730242280297998615117864564335670643128670094003665977472 ⟨25, of_decide_eq_true rfl⟩ cert168 cert519 (by decide +kernel) checked168 checked519
/-- The coverage subtree at node 520; `checked520` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert520 : Certificate 276 598 1497 := (.reject ⟨1004, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked520 : Certificate.checkMask projection candidates clauses 4174102207422755767827182059366077858237229584691792748389403857593493345574584321 441711766194596089295421609033045861501451558427600532031303372576473216 cert520 = true := by
  decide +kernel
/-- The coverage subtree at node 166; `checked166` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert166 : Certificate 276 598 1497 := .split ⟨230, of_decide_eq_true rfl⟩ cert167 cert520
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked166 : Certificate.checkMask projection candidates clauses 4174102207421030331240484418419219169271660328328679971146361260954702714518634497 441711766194596089295421609033045861501451558427600532031303372576473216 cert166 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4174102207421030331240484418419219169271660328328679971146361260954702714518634497 441711766194596089295421609033045861501451558427600532031303372576473216 4174102207422755767827182059366077858237229584691792748389403857593493345574584321 443437202781293730242280297998615117864564335670643128670094003632423040 ⟨230, of_decide_eq_true rfl⟩ cert167 cert520 (by decide +kernel) checked167 checked520
/-- The coverage subtree at node 521; `checked521` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert521 : Certificate 276 598 1497 := (.reject ⟨954, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked521 : Certificate.checkMask projection candidates clauses 4174102207421030331240484418422212324624914017505161117683764208578958064366649345 441711766194596089292428453679792172324970411890197584407048022728458368 cert521 = true := by
  decide +kernel
/-- The coverage subtree at node 165; `checked165` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert165 : Certificate 276 598 1497 := .split ⟨171, of_decide_eq_true rfl⟩ cert166 cert521
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked165 : Certificate.checkMask projection candidates clauses 4174102207421030331240484418419219169271660328328679971146361260954702714518634497 441711766194596089292428453679792172324970411890197584407048022728458368 cert165 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4174102207421030331240484418419219169271660328328679971146361260954702714518634497 441711766194596089292428453679792172324970411890197584407048022728458368 4174102207421030331240484418422212324624914017505161117683764208578958064366649345 441711766194596089295421609033045861501451558427600532031303372576473216 ⟨171, of_decide_eq_true rfl⟩ cert166 cert521 (by decide +kernel) checked166 checked521
/-- The coverage subtree at node 522; `checked522` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert522 : Certificate 276 598 1497 := (.reject ⟨806, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked522 : Certificate.checkMask projection candidates clauses 4174102207421030331240484424549201332735215761762068079747597995429659203253043201 441711766194596083162446290216236738891582303288960849932091533994049664 cert522 = true := by
  decide +kernel
/-- The coverage subtree at node 164; `checked164` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert164 : Certificate 276 598 1497 := .split ⟨182, of_decide_eq_true rfl⟩ cert165 cert522
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked164 : Certificate.checkMask projection candidates clauses 4174102207421030331240484418419219169271660328328679971146361260954702714518634497 441711766194596083162446290216236738891582303288960849932091533994049664 cert164 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4174102207421030331240484418419219169271660328328679971146361260954702714518634497 441711766194596083162446290216236738891582303288960849932091533994049664 4174102207421030331240484424549201332735215761762068079747597995429659203253043201 441711766194596089292428453679792172324970411890197584407048022728458368 ⟨182, of_decide_eq_true rfl⟩ cert165 cert522 (by decide +kernel) checked165 checked522
/-- The coverage subtree at node 523; `checked523` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert523 : Certificate 276 598 1497 := (.reject ⟨784, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked523 : Certificate.checkMask projection candidates clauses 4174102207421030331240484419185466939704604757507853484721515852764072275610435585 441711766194596082396198519783292309712408789713806258122721972902248576 cert523 = true := by
  decide +kernel
/-- The coverage subtree at node 163; `checked163` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert163 : Certificate 276 598 1497 := .split ⟨179, of_decide_eq_true rfl⟩ cert164 cert523
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked163 : Certificate.checkMask projection candidates clauses 4174102207421030331240484418419219169271660328328679971146361260954702714518634497 441711766194596082396198519783292309712408789713806258122721972902248576 cert163 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4174102207421030331240484418419219169271660328328679971146361260954702714518634497 441711766194596082396198519783292309712408789713806258122721972902248576 4174102207421030331240484419185466939704604757507853484721515852764072275610435585 441711766194596083162446290216236738891582303288960849932091533994049664 ⟨179, of_decide_eq_true rfl⟩ cert164 cert523 (by decide +kernel) checked164 checked523
/-- The coverage subtree at node 524; `checked524` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert524 : Certificate 276 598 1497 := (.reject ⟨732, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked524 : Certificate.checkMask projection candidates clauses 4174102207421030331240484418419593313690817039475740114463536629407734633249636353 441711766194596082395824375364135598565348646396630889669690054171246720 cert524 = true := by
  decide +kernel
/-- The coverage subtree at node 162; `checked162` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert162 : Certificate 276 598 1497 := .split ⟨168, of_decide_eq_true rfl⟩ cert163 cert524
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked162 : Certificate.checkMask projection candidates clauses 4174102207421030331240484418419219169271660328328679971146361260954702714518634497 441711766194596082395824375364135598565348646396630889669690054171246720 cert162 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4174102207421030331240484418419219169271660328328679971146361260954702714518634497 441711766194596082395824375364135598565348646396630889669690054171246720 4174102207421030331240484418419593313690817039475740114463536629407734633249636353 441711766194596082396198519783292309712408789713806258122721972902248576 ⟨168, of_decide_eq_true rfl⟩ cert163 cert524 (by decide +kernel) checked163 checked524
/-- The coverage subtree at node 525; `checked525` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert525 : Certificate 276 598 1497 := (.reject ⟨672, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked525 : Certificate.checkMask projection candidates clauses 4174102207421030331240484418419219169450066289916924956278647007135889606566477825 441711766194596082395824375185729636977103661264345143488503162123403392 cert525 = true := by
  decide +kernel
/-- The coverage subtree at node 161; `checked161` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert161 : Certificate 276 598 1497 := .split ⟨147, of_decide_eq_true rfl⟩ cert162 cert525
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked161 : Certificate.checkMask projection candidates clauses 4174102207421030331240484418419219169271660328328679971146361260954702714518634497 441711766194596082395824375185729636977103661264345143488503162123403392 cert161 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4174102207421030331240484418419219169271660328328679971146361260954702714518634497 441711766194596082395824375185729636977103661264345143488503162123403392 4174102207421030331240484418419219169450066289916924956278647007135889606566477825 441711766194596082395824375364135598565348646396630889669690054171246720 ⟨147, of_decide_eq_true rfl⟩ cert162 cert525 (by decide +kernel) checked162 checked525
/-- The coverage subtree at node 526; `checked526` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert526 : Certificate 276 598 1497 := (.reject ⟨425, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked526 : Certificate.checkMask projection candidates clauses 4174102207421030331240484418419219169271660328328679971156032667511619747916283905 441711766194596082395824375185729636977103661254673736931586128725753984 cert526 = true := by
  decide +kernel
/-- The coverage subtree at node 160; `checked160` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert160 : Certificate 276 598 1497 := .split ⟨83, of_decide_eq_true rfl⟩ cert161 cert526
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked160 : Certificate.checkMask projection candidates clauses 4174102207421030331240484418419219169271660328328679971146361260954702714518634497 441711766194596082395824375185729636977103661254673736931586128725753984 cert160 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4174102207421030331240484418419219169271660328328679971146361260954702714518634497 441711766194596082395824375185729636977103661254673736931586128725753984 4174102207421030331240484418419219169271660328328679971156032667511619747916283905 441711766194596082395824375185729636977103661264345143488503162123403392 ⟨83, of_decide_eq_true rfl⟩ cert161 cert526 (by decide +kernel) checked161 checked526
/-- The coverage subtree at node 527; `checked527` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert527 : Certificate 276 598 1497 := (.reject ⟨383, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked527 : Certificate.checkMask projection candidates clauses 4174102207421030331240484418419219169271660328329329008253678114408269026559787009 441711766194596082395824375185729636976454624147356883478019816684601472 cert527 = true := by
  decide +kernel
/-- The coverage subtree at node 159; `checked159` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert159 : Certificate 276 598 1497 := .split ⟨109, of_decide_eq_true rfl⟩ cert160 cert527
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked159 : Certificate.checkMask projection candidates clauses 4174102207421030331240484418419219169271660328328679971146361260954702714518634497 441711766194596082395824375185729636976454624147356883478019816684601472 cert159 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4174102207421030331240484418419219169271660328328679971146361260954702714518634497 441711766194596082395824375185729636976454624147356883478019816684601472 4174102207421030331240484418419219169271660328329329008253678114408269026559787009 441711766194596082395824375185729636977103661254673736931586128725753984 ⟨109, of_decide_eq_true rfl⟩ cert160 cert527 (by decide +kernel) checked160 checked527
/-- The coverage subtree at node 528; `checked528` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert528 : Certificate 276 598 1497 := (.reject ⟨132, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked528 : Certificate.checkMask projection candidates clauses 4174102207421030331240484418419219169271660328328679971146361260954702714527023105 441711766194596082395824375185729636976454624147356883478019816676212864 cert528 = true := by
  decide +kernel
/-- The coverage subtree at node 158; `checked158` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert158 : Certificate 276 598 1497 := .split ⟨23, of_decide_eq_true rfl⟩ cert159 cert528
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked158 : Certificate.checkMask projection candidates clauses 4174102207421030331240484418419219169271660328328679971146361260954702714518634497 441711766194596082395824375185729636976454624147356883478019816676212864 cert158 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4174102207421030331240484418419219169271660328328679971146361260954702714518634497 441711766194596082395824375185729636976454624147356883478019816676212864 4174102207421030331240484418419219169271660328328679971146361260954702714527023105 441711766194596082395824375185729636976454624147356883478019816684601472 ⟨23, of_decide_eq_true rfl⟩ cert159 cert528 (by decide +kernel) checked159 checked528
/-- The coverage subtree at node 156; `checked156` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert156 : Certificate 276 598 1497 := .split ⟨202, of_decide_eq_true rfl⟩ cert157 cert158
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked156 : Certificate.checkMask projection candidates clauses 4174102207421030331234056666242183208169492479959315320736272448979571543177428993 441711766194596082395824375185729636976454624147356883478019816676212864 cert156 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4174102207421030331234056666242183208169492479959315320736272448979571543177428993 441711766194596082395824375185729636976454624147356883478019816676212864 4174102207421030331240484418419219169271660328328679971146361260954702714518634497 441711766201023834572860336287897485345819274557445695453150988017418368 ⟨202, of_decide_eq_true rfl⟩ cert157 cert158 (by decide +kernel) checked157 checked158
/-- The coverage subtree at node 529; `checked529` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert529 : Certificate 276 598 1497 := (.reject ⟨55, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked529 : Certificate.checkMask projection candidates clauses 4174102207862742097428652748638007583355222108916186294955177188509973093500583937 8019583649928452143947618266353057920 cert529 = true := by
  decide +kernel
/-- The coverage subtree at node 155; `checked155` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert155 : Certificate 276 598 1497 := .split ⟨238, of_decide_eq_true rfl⟩ cert156 cert529
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked155 : Certificate.checkMask projection candidates clauses 4174102207421030331234056666242183208169492479959315320736272448979571543177428993 8019583649928452143947618266353057920 cert155 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4174102207421030331234056666242183208169492479959315320736272448979571543177428993 8019583649928452143947618266353057920 4174102207862742097428652748638007583355222108916186294955177188509973093500583937 441711766194596082395824375185729636976454624147356883478019816676212864 ⟨238, of_decide_eq_true rfl⟩ cert156 cert529 (by decide +kernel) checked156 checked529
/-- The coverage subtree at node 153; `checked153` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert153 : Certificate 276 598 1497 := .split ⟨19, of_decide_eq_true rfl⟩ cert154 cert155
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked153 : Certificate.checkMask projection candidates clauses 4174102207421030331234056666242183208169492479959315320736272448979571543176904705 8019583649928452143947618266353057920 cert153 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4174102207421030331234056666242183208169492479959315320736272448979571543176904705 8019583649928452143947618266353057920 4174102207421030331234056666242183208169492479959315320736272448979571543177428993 8019583649928452143947618266353582208 ⟨19, of_decide_eq_true rfl⟩ cert154 cert155 (by decide +kernel) checked154 checked155
/-- The coverage subtree at node 151; `checked151` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert151 : Certificate 276 598 1497 := .split ⟨18, of_decide_eq_true rfl⟩ cert152 cert153
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked151 : Certificate.checkMask projection candidates clauses 4174102207421030331234056666242183208169492479959315320736272448979571543176642561 8019583649928452143947618266353057920 cert151 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4174102207421030331234056666242183208169492479959315320736272448979571543176642561 8019583649928452143947618266353057920 4174102207421030331234056666242183208169492479959315320736272448979571543176904705 8019583649928452143947618266353320064 ⟨18, of_decide_eq_true rfl⟩ cert152 cert153 (by decide +kernel) checked152 checked153
/-- The coverage subtree at node 530; `checked530` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert530 : Certificate 276 598 1497 := (.reject ⟨522, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked530 : Certificate.checkMask projection candidates clauses 4174102207421030331234056666242183208169492480000853695604551070007815513810403329 7978045275060173522919374295719297152 cert530 = true := by
  decide +kernel
/-- The coverage subtree at node 150; `checked150` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert150 : Certificate 276 598 1497 := .split ⟨115, of_decide_eq_true rfl⟩ cert151 cert530
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked150 : Certificate.checkMask projection candidates clauses 4174102207421030331234056666242183208169492479959315320736272448979571543176642561 7978045275060173522919374295719297152 cert150 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4174102207421030331234056666242183208169492479959315320736272448979571543176642561 7978045275060173522919374295719297152 4174102207421030331234056666242183208169492480000853695604551070007815513810403329 8019583649928452143947618266353057920 ⟨115, of_decide_eq_true rfl⟩ cert151 cert530 (by decide +kernel) checked151 checked530
/-- The coverage subtree at node 531; `checked531` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert531 : Certificate 276 598 1497 := (.reject ⟨500, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked531 : Certificate.checkMask projection candidates clauses 4174102207421030331234056666242183208169492479959396450374687055661267332181786625 7977964145421758916237678506714153088 cert531 = true := by
  decide +kernel
/-- The coverage subtree at node 149; `checked149` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert149 : Certificate 276 598 1497 := .split ⟨106, of_decide_eq_true rfl⟩ cert150 cert531
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked149 : Certificate.checkMask projection candidates clauses 4174102207421030331234056666242183208169492479959315320736272448979571543176642561 7977964145421758916237678506714153088 cert149 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4174102207421030331234056666242183208169492479959315320736272448979571543176642561 7977964145421758916237678506714153088 4174102207421030331234056666242183208169492479959396450374687055661267332181786625 7978045275060173522919374295719297152 ⟨106, of_decide_eq_true rfl⟩ cert150 cert531 (by decide +kernel) checked150 checked531
/-- The coverage subtree at node 532; `checked532` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert532 : Certificate 276 598 1497 := (.reject ⟨561, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked532 : Certificate.checkMask projection candidates clauses 4174102207421030331234056666242183208169492482617771312306104194787185663737331713 5319508153851927170430064386153463936 cert532 = true := by
  decide +kernel
/-- The coverage subtree at node 148; `checked148` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert148 : Certificate 276 598 1497 := .split ⟨121, of_decide_eq_true rfl⟩ cert149 cert532
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked148 : Certificate.checkMask projection candidates clauses 4174102207421030331234056666242183208169492479959315320736272448979571543176642561 5319508153851927170430064386153463936 cert148 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4174102207421030331234056666242183208169492479959315320736272448979571543176642561 5319508153851927170430064386153463936 4174102207421030331234056666242183208169492482617771312306104194787185663737331713 7977964145421758916237678506714153088 ⟨121, of_decide_eq_true rfl⟩ cert149 cert532 (by decide +kernel) checked149 checked532
/-- The coverage subtree at node 533; `checked533` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert533 : Certificate 276 598 1497 := (.reject ⟨513, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked533 : Certificate.checkMask projection candidates clauses 4174102207421030331234056666242183208169492479961911469165539862793836791341252609 5316912005422659756615799137988853888 cert533 = true := by
  decide +kernel
/-- The coverage subtree at node 147; `checked147` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert147 : Certificate 276 598 1497 := .split ⟨111, of_decide_eq_true rfl⟩ cert148 cert533
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked147 : Certificate.checkMask projection candidates clauses 4174102207421030331234056666242183208169492479959315320736272448979571543176642561 5316912005422659756615799137988853888 cert147 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4174102207421030331234056666242183208169492479959315320736272448979571543176642561 5316912005422659756615799137988853888 4174102207421030331234056666242183208169492479961911469165539862793836791341252609 5319508153851927170430064386153463936 ⟨111, of_decide_eq_true rfl⟩ cert148 cert533 (by decide +kernel) checked148 checked533
/-- The coverage subtree at node 534; `checked534` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert534 : Certificate 276 598 1497 := (.reject ⟨569, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked534 : Certificate.checkMask projection candidates clauses 4174102207421030331234056666242183208169492485276227303875935940594799784298020865 22282996265000570896867475584 cert534 = true := by
  decide +kernel
/-- The coverage subtree at node 146; `checked146` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert146 : Certificate 276 598 1497 := .split ⟨122, of_decide_eq_true rfl⟩ cert147 cert534
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked146 : Certificate.checkMask projection candidates clauses 4174102207421030331234056666242183208169492479959315320736272448979571543176642561 22282996265000570896867475584 cert146 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4174102207421030331234056666242183208169492479959315320736272448979571543176642561 22282996265000570896867475584 4174102207421030331234056666242183208169492485276227303875935940594799784298020865 5316912005422659756615799137988853888 ⟨122, of_decide_eq_true rfl⟩ cert147 cert534 (by decide +kernel) checked147 checked534
/-- The coverage subtree at node 535; `checked535` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert535 : Certificate 276 598 1497 := (.reject ⟨468, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked535 : Certificate.checkMask projection candidates clauses 4174102207421030331234056666242183208169492479959315340543313077545655941562630145 2475955636434486498481488000 cert535 = true := by
  decide +kernel
/-- The coverage subtree at node 145; `checked145` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert145 : Certificate 276 598 1497 := .split ⟨94, of_decide_eq_true rfl⟩ cert146 cert535
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked145 : Certificate.checkMask projection candidates clauses 4174102207421030331234056666242183208169492479959315320736272448979571543176642561 2475955636434486498481488000 cert145 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4174102207421030331234056666242183208169492479959315320736272448979571543176642561 2475955636434486498481488000 4174102207421030331234056666242183208169492479959315340543313077545655941562630145 22282996265000570896867475584 ⟨94, of_decide_eq_true rfl⟩ cert146 cert535 (by decide +kernel) checked146 checked535
/-- The coverage subtree at node 536; `checked536` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert536 : Certificate 276 598 1497 := (.reject ⟨21, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked536 : Certificate.checkMask projection candidates clauses 4174102207421030331234056666242183208169492479959315320736272448979571543176642689 2475955636434486498481487872 cert536 = true := by
  decide +kernel
/-- The coverage subtree at node 144; `checked144` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert144 : Certificate 276 598 1497 := .split ⟨7, of_decide_eq_true rfl⟩ cert145 cert536
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked144 : Certificate.checkMask projection candidates clauses 4174102207421030331234056666242183208169492479959315320736272448979571543176642561 2475955636434486498481487872 cert144 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4174102207421030331234056666242183208169492479959315320736272448979571543176642561 2475955636434486498481487872 4174102207421030331234056666242183208169492479959315320736272448979571543176642689 2475955636434486498481488000 ⟨7, of_decide_eq_true rfl⟩ cert145 cert536 (by decide +kernel) checked145 checked536
/-- The coverage subtree at node 537; `checked537` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert537 : Certificate 276 598 1497 := (.reject ⟨350, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked537 : Certificate.checkMask projection candidates clauses 4174102207421030331234056666242183208169492479959315320736348006843297457500061697 2475880078570760584158068736 cert537 = true := by
  decide +kernel
/-- The coverage subtree at node 143; `checked143` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert143 : Certificate 276 598 1497 := .split ⟨76, of_decide_eq_true rfl⟩ cert144 cert537
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked143 : Certificate.checkMask projection candidates clauses 4174102207421030331234056666242183208169492479959315320736272448979571543176642561 2475880078570760584158068736 cert143 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4174102207421030331234056666242183208169492479959315320736272448979571543176642561 2475880078570760584158068736 4174102207421030331234056666242183208169492479959315320736348006843297457500061697 2475955636434486498481487872 ⟨76, of_decide_eq_true rfl⟩ cert144 cert537 (by decide +kernel) checked144 checked537
/-- The coverage subtree at node 538; `checked538` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert538 : Certificate 276 598 1497 := (.reject ⟨53, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked538 : Certificate.checkMask projection candidates clauses 4174102207421030331234056666242183208169492479959315320736272448979571543176708097 2475880078570760584158003200 cert538 = true := by
  decide +kernel
/-- The coverage subtree at node 142; `checked142` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert142 : Certificate 276 598 1497 := .split ⟨16, of_decide_eq_true rfl⟩ cert143 cert538
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked142 : Certificate.checkMask projection candidates clauses 4174102207421030331234056666242183208169492479959315320736272448979571543176642561 2475880078570760584158003200 cert142 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4174102207421030331234056666242183208169492479959315320736272448979571543176642561 2475880078570760584158003200 4174102207421030331234056666242183208169492479959315320736272448979571543176708097 2475880078570760584158068736 ⟨16, of_decide_eq_true rfl⟩ cert143 cert538 (by decide +kernel) checked143 checked538
/-- The coverage subtree at node 539; `checked539` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert539 : Certificate 276 598 1497 := (.reject ⟨36, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked539 : Certificate.checkMask projection candidates clauses 4174102207421030331234056666242183208169492479959315320736272448979571543176658945 2475880078570760584157986816 cert539 = true := by
  decide +kernel
/-- The coverage subtree at node 141; `checked141` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert141 : Certificate 276 598 1497 := .split ⟨14, of_decide_eq_true rfl⟩ cert142 cert539
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked141 : Certificate.checkMask projection candidates clauses 4174102207421030331234056666242183208169492479959315320736272448979571543176642561 2475880078570760584157986816 cert141 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4174102207421030331234056666242183208169492479959315320736272448979571543176642561 2475880078570760584157986816 4174102207421030331234056666242183208169492479959315320736272448979571543176658945 2475880078570760584158003200 ⟨14, of_decide_eq_true rfl⟩ cert142 cert539 (by decide +kernel) checked142 checked539
/-- The coverage subtree at node 540; `checked540` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert540 : Certificate 276 598 1497 := (.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.reject ⟨444, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨14, of_decide_eq_true rfl⟩)
(.split ⟨96, of_decide_eq_true rfl⟩
(.reject ⟨15, of_decide_eq_true rfl⟩)
(.split ⟨155, of_decide_eq_true rfl⟩
(.reject ⟨17, of_decide_eq_true rfl⟩)
(.split ⟨179, of_decide_eq_true rfl⟩
(.reject ⟨18, of_decide_eq_true rfl⟩)
(.split ⟨182, of_decide_eq_true rfl⟩
(.reject ⟨19, of_decide_eq_true rfl⟩)
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨21, of_decide_eq_true rfl⟩)
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.reject ⟨47, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨56, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨57, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨58, of_decide_eq_true rfl⟩)
(.split ⟨201, of_decide_eq_true rfl⟩
(.reject ⟨83, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨88, of_decide_eq_true rfl⟩)
(.split ⟨270, of_decide_eq_true rfl⟩
(.reject ⟨133, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨64, of_decide_eq_true rfl⟩
(.reject ⟨352, of_decide_eq_true rfl⟩)
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨211, of_decide_eq_true rfl⟩
(.reject ⟨105, of_decide_eq_true rfl⟩)
(.split ⟨200, of_decide_eq_true rfl⟩
(.reject ⟨136, of_decide_eq_true rfl⟩)
(.split ⟨203, of_decide_eq_true rfl⟩
(.reject ⟨243, of_decide_eq_true rfl⟩)
(.split ⟨272, of_decide_eq_true rfl⟩
(.reject ⟨248, of_decide_eq_true rfl⟩)
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨257, of_decide_eq_true rfl⟩)
(.split ⟨236, of_decide_eq_true rfl⟩
(.reject ⟨258, of_decide_eq_true rfl⟩)
(.split ⟨166, of_decide_eq_true rfl⟩
(.reject ⟨97, of_decide_eq_true rfl⟩)
(.split ⟨78, of_decide_eq_true rfl⟩
(.reject ⟨124, of_decide_eq_true rfl⟩)
(.split ⟨79, of_decide_eq_true rfl⟩
(.reject ⟨125, of_decide_eq_true rfl⟩)
(.split ⟨138, of_decide_eq_true rfl⟩
(.reject ⟨147, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨120, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨139, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨260, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.reject ⟨261, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.reject ⟨262, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨263, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨264, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.reject ⟨265, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨267, of_decide_eq_true rfl⟩)
(.split ⟨162, of_decide_eq_true rfl⟩
(.reject ⟨268, of_decide_eq_true rfl⟩)
(.split ⟨209, of_decide_eq_true rfl⟩
(.reject ⟨269, of_decide_eq_true rfl⟩)
(.split ⟨218, of_decide_eq_true rfl⟩
(.reject ⟨278, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨251, of_decide_eq_true rfl⟩
(.reject ⟨286, of_decide_eq_true rfl⟩)
(.split ⟨185, of_decide_eq_true rfl⟩
(.reject ⟨288, of_decide_eq_true rfl⟩)
(.split ⟨184, of_decide_eq_true rfl⟩
(.reject ⟨182, of_decide_eq_true rfl⟩)
(.split ⟨206, of_decide_eq_true rfl⟩
(.reject ⟨345, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨354, of_decide_eq_true rfl⟩)
(.split ⟨42, of_decide_eq_true rfl⟩
(.reject ⟨357, of_decide_eq_true rfl⟩)
(.split ⟨186, of_decide_eq_true rfl⟩
(.reject ⟨183, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨358, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨359, of_decide_eq_true rfl⟩)
(.split ⟨85, of_decide_eq_true rfl⟩
(.reject ⟨360, of_decide_eq_true rfl⟩)
(.split ⟨224, of_decide_eq_true rfl⟩
(.reject ⟨186, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.reject ⟨361, of_decide_eq_true rfl⟩)
(.split ⟨139, of_decide_eq_true rfl⟩
(.reject ⟨364, of_decide_eq_true rfl⟩)
(.split ⟨141, of_decide_eq_true rfl⟩
(.reject ⟨365, of_decide_eq_true rfl⟩)
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨366, of_decide_eq_true rfl⟩)
(.split ⟨216, of_decide_eq_true rfl⟩
(.reject ⟨371, of_decide_eq_true rfl⟩)
(.split ⟨232, of_decide_eq_true rfl⟩
(.reject ⟨372, of_decide_eq_true rfl⟩)
(.split ⟨229, of_decide_eq_true rfl⟩
(.reject ⟨373, of_decide_eq_true rfl⟩)
(.split ⟨246, of_decide_eq_true rfl⟩
(.reject ⟨374, of_decide_eq_true rfl⟩)
(.split ⟨256, of_decide_eq_true rfl⟩
(.reject ⟨375, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.reject ⟨395, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨172, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨428, of_decide_eq_true rfl⟩)
(.split ⟨273, of_decide_eq_true rfl⟩
(.reject ⟨64, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.reject ⟨429, of_decide_eq_true rfl⟩)
(.split ⟨212, of_decide_eq_true rfl⟩
(.reject ⟨431, of_decide_eq_true rfl⟩)
(.split ⟨252, of_decide_eq_true rfl⟩
(.reject ⟨432, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.reject ⟨447, of_decide_eq_true rfl⟩)
(.split ⟨58, of_decide_eq_true rfl⟩
(.reject ⟨253, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.reject ⟨450, of_decide_eq_true rfl⟩)
(.split ⟨249, of_decide_eq_true rfl⟩
(.reject ⟨441, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨451, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.reject ⟨452, of_decide_eq_true rfl⟩)
(.split ⟨168, of_decide_eq_true rfl⟩
(.reject ⟨455, of_decide_eq_true rfl⟩)
(.split ⟨93, of_decide_eq_true rfl⟩
(.reject ⟨467, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨468, of_decide_eq_true rfl⟩)
(.split ⟨10, of_decide_eq_true rfl⟩
(.reject ⟨474, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨33, of_decide_eq_true rfl⟩)
(.split ⟨11, of_decide_eq_true rfl⟩
(.reject ⟨32, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨34, of_decide_eq_true rfl⟩)
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨35, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨477, of_decide_eq_true rfl⟩)
(.split ⟨193, of_decide_eq_true rfl⟩
(.reject ⟨485, of_decide_eq_true rfl⟩)
(.split ⟨210, of_decide_eq_true rfl⟩
(.reject ⟨486, of_decide_eq_true rfl⟩)
(.split ⟨120, of_decide_eq_true rfl⟩
(.reject ⟨496, of_decide_eq_true rfl⟩)
(.split ⟨24, of_decide_eq_true rfl⟩
(.reject ⟨144, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨527, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨534, of_decide_eq_true rfl⟩)
(.split ⟨43, of_decide_eq_true rfl⟩
(.reject ⟨179, of_decide_eq_true rfl⟩)
(.split ⟨265, of_decide_eq_true rfl⟩
(.reject ⟨252, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨536, of_decide_eq_true rfl⟩)
(.split ⟨177, of_decide_eq_true rfl⟩
(.reject ⟨546, of_decide_eq_true rfl⟩)
(.split ⟨231, of_decide_eq_true rfl⟩
(.reject ⟨613, of_decide_eq_true rfl⟩)
(.split ⟨154, of_decide_eq_true rfl⟩
(.reject ⟨638, of_decide_eq_true rfl⟩)
(.split ⟨144, of_decide_eq_true rfl⟩
(.reject ⟨646, of_decide_eq_true rfl⟩)
(.split ⟨176, of_decide_eq_true rfl⟩
(.reject ⟨655, of_decide_eq_true rfl⟩)
(.split ⟨150, of_decide_eq_true rfl⟩
(.reject ⟨664, of_decide_eq_true rfl⟩)
(.split ⟨156, of_decide_eq_true rfl⟩
(.reject ⟨680, of_decide_eq_true rfl⟩)
(.split ⟨178, of_decide_eq_true rfl⟩
(.reject ⟨688, of_decide_eq_true rfl⟩)
(.split ⟨228, of_decide_eq_true rfl⟩
(.reject ⟨701, of_decide_eq_true rfl⟩)
(.split ⟨188, of_decide_eq_true rfl⟩
(.reject ⟨714, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨752, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.reject ⟨347, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨793, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.reject ⟨37, of_decide_eq_true rfl⟩)
(.split ⟨217, of_decide_eq_true rfl⟩
(.reject ⟨39, of_decide_eq_true rfl⟩)
(.split ⟨189, of_decide_eq_true rfl⟩
(.reject ⟨824, of_decide_eq_true rfl⟩)
(.split ⟨250, of_decide_eq_true rfl⟩
(.reject ⟨129, of_decide_eq_true rfl⟩)
(.split ⟨223, of_decide_eq_true rfl⟩
(.reject ⟨185, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.reject ⟨849, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.reject ⟨850, of_decide_eq_true rfl⟩)
(.split ⟨167, of_decide_eq_true rfl⟩
(.reject ⟨851, of_decide_eq_true rfl⟩)
(.split ⟨5, of_decide_eq_true rfl⟩
(.reject ⟨854, of_decide_eq_true rfl⟩)
(.split ⟨220, of_decide_eq_true rfl⟩
(.reject ⟨855, of_decide_eq_true rfl⟩)
(.split ⟨81, of_decide_eq_true rfl⟩
(.reject ⟨911, of_decide_eq_true rfl⟩)
(.split ⟨80, of_decide_eq_true rfl⟩
(.reject ⟨415, of_decide_eq_true rfl⟩)
(.split ⟨239, of_decide_eq_true rfl⟩
(.reject ⟨917, of_decide_eq_true rfl⟩)
(.split ⟨199, of_decide_eq_true rfl⟩
(.reject ⟨997, of_decide_eq_true rfl⟩)
(.split ⟨208, of_decide_eq_true rfl⟩
(.reject ⟨1018, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨1074, of_decide_eq_true rfl⟩)
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1100, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨1101, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨1102, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.reject ⟨438, of_decide_eq_true rfl⟩)
(.split ⟨205, of_decide_eq_true rfl⟩
(.reject ⟨1103, of_decide_eq_true rfl⟩)
(.split ⟨247, of_decide_eq_true rfl⟩
(.reject ⟨1105, of_decide_eq_true rfl⟩)
(.split ⟨248, of_decide_eq_true rfl⟩
(.reject ⟨1106, of_decide_eq_true rfl⟩)
(.split ⟨253, of_decide_eq_true rfl⟩
(.reject ⟨1107, of_decide_eq_true rfl⟩)
(.split ⟨257, of_decide_eq_true rfl⟩
(.reject ⟨1131, of_decide_eq_true rfl⟩)
(.split ⟨234, of_decide_eq_true rfl⟩
(.reject ⟨1133, of_decide_eq_true rfl⟩)
(.split ⟨258, of_decide_eq_true rfl⟩
(.reject ⟨1166, of_decide_eq_true rfl⟩)
(.split ⟨237, of_decide_eq_true rfl⟩
(.reject ⟨1135, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.accept ⟨596, of_decide_eq_true rfl⟩)
(.accept ⟨597, of_decide_eq_true rfl⟩)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
(.reject ⟨434, of_decide_eq_true rfl⟩))))))))))))))))))))))))))))))))))))))))
(.reject ⟨92, of_decide_eq_true rfl⟩)))))))))))))))
(.reject ⟨87, of_decide_eq_true rfl⟩)))
(.reject ⟨217, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨26, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨304, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked540 : Certificate.checkMask projection candidates clauses 4174102207421030331234056666242183208169492479959315323212152527550332092974891009 34359738368 cert540 = true := by
  decide +kernel
/-- The coverage subtree at node 140; `checked140` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert140 : Certificate 276 598 1497 := .split ⟨91, of_decide_eq_true rfl⟩ cert141 cert540
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked140 : Certificate.checkMask projection candidates clauses 4174102207421030331234056666242183208169492479959315320736272448979571543176642561 34359738368 cert140 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4174102207421030331234056666242183208169492479959315320736272448979571543176642561 34359738368 4174102207421030331234056666242183208169492479959315323212152527550332092974891009 2475880078570760584157986816 ⟨91, of_decide_eq_true rfl⟩ cert141 cert540 (by decide +kernel) checked141 checked540
/-- The coverage subtree at node 138; `checked138` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert138 : Certificate 276 598 1497 := .split ⟨33, of_decide_eq_true rfl⟩ cert139 cert140
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked138 : Certificate.checkMask projection candidates clauses 4174102207421030331234056666242183208169492479959315320736272448979571534586707969 34359738368 cert138 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4174102207421030331234056666242183208169492479959315320736272448979571534586707969 34359738368 4174102207421030331234056666242183208169492479959315320736272448979571543176642561 42949672960 ⟨33, of_decide_eq_true rfl⟩ cert139 cert140 (by decide +kernel) checked139 checked140
/-- The coverage subtree at node 136; `checked136` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert136 : Certificate 276 598 1497 := .split ⟨222, of_decide_eq_true rfl⟩ cert137 cert138
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked136 : Certificate.checkMask projection candidates clauses 4174102207421023591247389878582234541415720725051646911450166813836451258684145665 34359738368 cert136 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4174102207421023591247389878582234541415720725051646911450166813836451258684145665 34359738368 4174102207421030331234056666242183208169492479959315320736272448979571534586707969 6739986666787659948666753771754907668409286105635143120310262300672 ⟨222, of_decide_eq_true rfl⟩ cert137 cert138 (by decide +kernel) checked137 checked138
/-- The coverage subtree at node 134; `checked134` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert134 : Certificate 276 598 1497 := .split ⟨190, of_decide_eq_true rfl⟩ cert135 cert136
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked134 : Certificate.checkMask projection candidates clauses 4174102207421023591247388309306800694745529766104291109533562788247590142675517441 34359738368 cert134 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4174102207421023591247388309306800694745529766104291109533562788247590142675517441 34359738368 4174102207421023591247389878582234541415720725051646911450166813836451258684145665 1569275433846670190958947355801916604025588861150368366592 ⟨190, of_decide_eq_true rfl⟩ cert135 cert136 (by decide +kernel) checked135 checked136
/-- The coverage subtree at node 132; `checked132` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert132 : Certificate 276 598 1497 := .split ⟨149, of_decide_eq_true rfl⟩ cert133 cert134
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked132 : Certificate.checkMask projection candidates clauses 4174102207421023591247388309306800694031905919751311169004419803522842574484144129 34359738368 cert132 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4174102207421023591247388309306800694031905919751311169004419803522842574484144129 34359738368 4174102207421023591247388309306800694745529766104291109533562788247590142675517441 713623846352979940529142984724747602551111680 ⟨149, of_decide_eq_true rfl⟩ cert133 cert134 (by decide +kernel) checked133 checked134
/-- The coverage subtree at node 130; `checked130` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert130 : Certificate 276 598 1497 := .split ⟨34, of_decide_eq_true rfl⟩ cert131 cert132
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked130 : Certificate.checkMask projection candidates clauses 4174102207421023591247388309306800694031905919751311169004419803522842557304274945 34359738368 cert130 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4174102207421023591247388309306800694031905919751311169004419803522842557304274945 34359738368 4174102207421023591247388309306800694031905919751311169004419803522842574484144129 51539607552 ⟨34, of_decide_eq_true rfl⟩ cert131 cert132 (by decide +kernel) checked131 checked132
/-- The coverage subtree at node 128; `checked128` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert128 : Certificate 276 598 1497 := .split ⟨263, of_decide_eq_true rfl⟩ cert129 cert130
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked128 : Certificate.checkMask projection candidates clauses 4159280819998647118233171223225688641826687361714109176807369232769829676710363137 34359738368 cert128 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4159280819998647118233171223225688641826687361714109176807369232769829676710363137 34359738368 4174102207421023591247388309306800694031905919751311169004419803522842557304274945 14821387422376473014217086081112052205218558037201992197050570753012914953650176 ⟨263, of_decide_eq_true rfl⟩ cert129 cert130 (by decide +kernel) checked129 checked130
/-- The coverage subtree at node 126; `checked126` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert126 : Certificate 276 598 1497 := .split ⟨271, of_decide_eq_true rfl⟩ cert127 cert128
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked126 : Certificate.checkMask projection candidates clauses 365005639870270026593597186461003277290736504190399174362423119998532244668940289 34359738368 cert126 = true := by
  exact Certificate.checkMask_split projection candidates clauses 365005639870270026593597186461003277290736504190399174362423119998532244668940289 34359738368 4159280819998647118233171223225688641826687361714109176807369232769829676710363137 3794275180128377091639574036764685364535950857523710002444946112771297466401161216 ⟨271, of_decide_eq_true rfl⟩ cert127 cert128 (by decide +kernel) checked127 checked128
/-- The coverage subtree at node 124; `checked124` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert124 : Certificate 276 598 1497 := .split ⟨37, of_decide_eq_true rfl⟩ cert125 cert126
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked124 : Certificate.checkMask projection candidates clauses 365005639870270026593597186461003277290736504190399174362423119998532107229986817 34359738368 cert124 = true := by
  exact Certificate.checkMask_split projection candidates clauses 365005639870270026593597186461003277290736504190399174362423119998532107229986817 34359738368 365005639870270026593597186461003277290736504190399174362423119998532244668940289 171798691840 ⟨37, of_decide_eq_true rfl⟩ cert125 cert126 (by decide +kernel) checked125 checked126
/-- The coverage subtree at node 122; `checked122` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert122 : Certificate 276 598 1497 := .split ⟨131, of_decide_eq_true rfl⟩ cert123 cert124
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked122 : Certificate.checkMask projection candidates clauses 365005639870270026593597186461003277290733781931463806854715413001672653084295169 34359738368 cert122 = true := by
  exact Certificate.checkMask_split projection candidates clauses 365005639870270026593597186461003277290733781931463806854715413001672653084295169 34359738368 365005639870270026593597186461003277290736504190399174362423119998532107229986817 2722258935367507707706996859488505430016 ⟨131, of_decide_eq_true rfl⟩ cert123 cert124 (by decide +kernel) checked123 checked124
/-- The coverage subtree at node 120; `checked120` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert120 : Certificate 276 598 1497 := .split ⟨260, of_decide_eq_true rfl⟩ cert121 cert122
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked120 : Certificate.checkMask projection candidates clauses 363152966442472967466820050700864270765081462176813557830084091657546043010056193 34359738368 cert120 = true := by
  exact Certificate.checkMask_split projection candidates clauses 363152966442472967466820050700864270765081462176813557830084091657546043010056193 34359738368 365005639870270026593597186461003277290733781931463806854715413001672653084295169 1852673427797059126777135760139006525652319754650249024631321344126644433977344 ⟨260, of_decide_eq_true rfl⟩ cert121 cert122 (by decide +kernel) checked121 checked122
/-- The coverage subtree at node 118; `checked118` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert118 : Certificate 276 598 1497 := .split ⟨133, of_decide_eq_true rfl⟩ cert119 cert120
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked118 : Certificate.checkMask projection candidates clauses 363152966442472967466820050700864270765070573141072087799253263670108226427289601 34359738368 cert118 = true := by
  exact Certificate.checkMask_split projection candidates clauses 363152966442472967466820050700864270765070573141072087799253263670108226427289601 34359738368 363152966442472967466820050700864270765081462176813557830084091657546043010056193 10889035741470030830827987437850942504960 ⟨133, of_decide_eq_true rfl⟩ cert119 cert120 (by decide +kernel) checked119 checked120
/-- The coverage subtree at node 116; `checked116` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert116 : Certificate 276 598 1497 := .split ⟨130, of_decide_eq_true rfl⟩ cert117 cert118
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked116 : Certificate.checkMask projection candidates clauses 363152966442472967466820050700864270765069212011604404045399410171678499354443777 34359738368 cert116 = true := by
  exact Certificate.checkMask_split projection candidates clauses 363152966442472967466820050700864270765069212011604404045399410171678499354443777 34359738368 363152966442472967466820050700864270765070573141072087799253263670108226427289601 1361129467683753853853498429761432584192 ⟨130, of_decide_eq_true rfl⟩ cert117 cert118 (by decide +kernel) checked117 checked118
/-- The coverage subtree at node 114; `checked114` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert114 : Certificate 276 598 1497 := .split ⟨132, of_decide_eq_true rfl⟩ cert115 cert116
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked114 : Certificate.checkMask projection candidates clauses 363152966442472967466820050700864270765063767493733669029983996177959591063060481 34359738368 cert114 = true := by
  exact Certificate.checkMask_split projection candidates clauses 363152966442472967466820050700864270765063767493733669029983996177959591063060481 34359738368 363152966442472967466820050700864270765069212011604404045399410171678499354443777 5444517870735015415413993718942651121664 ⟨132, of_decide_eq_true rfl⟩ cert115 cert116 (by decide +kernel) checked115 checked116
/-- The coverage subtree at node 112; `checked112` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert112 : Certificate 276 598 1497 := .split ⟨126, of_decide_eq_true rfl⟩ cert113 cert114
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked112 : Certificate.checkMask projection candidates clauses 363152966442472967466820050700864270765063682423141938795368130334307733121007617 34359738368 cert112 = true := by
  exact Certificate.checkMask_split projection candidates clauses 363152966442472967466820050700864270765063682423141938795368130334307733121007617 34359738368 363152966442472967466820050700864270765063767493733669029983996177959591063060481 85070591730234615865843651892301791232 ⟨126, of_decide_eq_true rfl⟩ cert113 cert114 (by decide +kernel) checked113 checked114
/-- The coverage subtree at node 110; `checked110` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert110 : Certificate 276 598 1497 := .split ⟨128, of_decide_eq_true rfl⟩ cert111 cert112
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked110 : Certificate.checkMask projection candidates clauses 363152966442472967466820050700864270765063342140775017856904666959700301352796161 34359738368 cert110 = true := by
  exact Certificate.checkMask_split projection candidates clauses 363152966442472967466820050700864270765063342140775017856904666959700301352796161 34359738368 363152966442472967466820050700864270765063682423141938795368130334307733121007617 340282366920938463463374607466127949824 ⟨128, of_decide_eq_true rfl⟩ cert111 cert112 (by decide +kernel) checked111 checked112
/-- The coverage subtree at node 108; `checked108` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert108 : Certificate 276 598 1497 := .split ⟨240, of_decide_eq_true rfl⟩ cert109 cert110
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked108 : Certificate.checkMask projection candidates clauses 363152964675625902688435721117566770022144826313291120981285708838094100060176385 34359738368 cert108 = true := by
  exact Certificate.checkMask_split projection candidates clauses 363152964675625902688435721117566770022144826313291120981285708838094100060176385 34359738368 363152966442472967466820050700864270765063342140775017856904666959700301352796161 1766847064778384329583297500742918515827483896875618958121606235652358144 ⟨240, of_decide_eq_true rfl⟩ cert109 cert110 (by decide +kernel) checked109 checked110
/-- The coverage subtree at node 106; `checked106` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert106 : Certificate 276 598 1497 := .split ⟨262, of_decide_eq_true rfl⟩ cert107 cert108
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked106 : Certificate.checkMask projection candidates clauses 355742270964437666181327178077010743919535547294690124882760423461587659763220481 34359738368 cert106 = true := by
  exact Certificate.checkMask_split projection candidates clauses 355742270964437666181327178077010743919535547294690124882760423461587659763220481 34359738368 363152964675625902688435721117566770022144826313291120981285708838094100060176385 7410693711188236507108543040556026102609279018600996098525285376506474656694272 ⟨262, of_decide_eq_true rfl⟩ cert107 cert108 (by decide +kernel) checked107 checked108
/-- The coverage subtree at node 104; `checked104` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert104 : Certificate 276 598 1497 := .split ⟨101, of_decide_eq_true rfl⟩ cert105 cert106
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked104 : Certificate.checkMask projection candidates clauses 355742270964437666181327178077010743919535547294687589581559967002784666356809729 34359738368 cert104 = true := by
  exact Certificate.checkMask_split projection candidates clauses 355742270964437666181327178077010743919535547294687589581559967002784666356809729 34359738368 355742270964437666181327178077010743919535547294690124882760423461587659763220481 2535301200456458803027766149120 ⟨101, of_decide_eq_true rfl⟩ cert105 cert106 (by decide +kernel) checked105 checked106
/-- The coverage subtree at node 102; `checked102` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert102 : Certificate 276 598 1497 := .split ⟨241, of_decide_eq_true rfl⟩ cert103 cert104
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked102 : Certificate.checkMask projection candidates clauses 355742267430743536624558518910415742433698515639719795830322050759572263771570177 34359738368 cert102 = true := by
  exact Certificate.checkMask_split projection candidates clauses 355742267430743536624558518910415742433698515639719795830322050759572263771570177 34359738368 355742270964437666181327178077010743919535547294687589581559967002784666356809729 3533694129556768659166595001485837031654967793751237916243212436944977920 ⟨241, of_decide_eq_true rfl⟩ cert103 cert104 (by decide +kernel) checked103 checked104
/-- The coverage subtree at node 100; `checked100` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert100 : Certificate 276 598 1497 := .split ⟨72, of_decide_eq_true rfl⟩ cert101 cert102
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked100 : Certificate.checkMask projection candidates clauses 355742267430743536624558518910415742433698515639719795830317328393089394126356481 34359738368 cert100 = true := by
  exact Certificate.checkMask_split projection candidates clauses 355742267430743536624558518910415742433698515639719795830317328393089394126356481 34359738368 355742267430743536624558518910415742433698515639719795830322050759572263771570177 4722366482904004952064 ⟨72, of_decide_eq_true rfl⟩ cert101 cert102 (by decide +kernel) checked101 checked102
/-- The coverage subtree at node 98; `checked98` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert98 : Certificate 276 598 1497 := .split ⟨99, of_decide_eq_true rfl⟩ cert99 cert100
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked98 : Certificate.checkMask projection candidates clauses 355742267430743536624558518910415742433698515639719162005017214278388645774753793 34359738368 cert98 = true := by
  exact Certificate.checkMask_split projection candidates clauses 355742267430743536624558518910415742433698515639719162005017214278388645774753793 34359738368 355742267430743536624558518910415742433698515639719795830317328393089394126356481 633825300114114700782711341056 ⟨99, of_decide_eq_true rfl⟩ cert99 cert100 (by decide +kernel) checked99 checked100
/-- The coverage subtree at node 96; `checked96` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert96 : Certificate 276 598 1497 := .split ⟨242, of_decide_eq_true rfl⟩ cert97 cert98
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked96 : Certificate.checkMask projection candidates clauses 355742260363355277511021200577225739462024452329783574502541381791963840604274689 34359738368 cert96 = true := by
  exact Certificate.checkMask_split projection candidates clauses 355742260363355277511021200577225739462024452329783574502541381791963840604274689 34359738368 355742267430743536624558518910415742433698515639719162005017214278388645774753793 7067388259113537318333190002971674063309935587502475832486424839530217472 ⟨242, of_decide_eq_true rfl⟩ cert97 cert98 (by decide +kernel) checked97 checked98
/-- The coverage subtree at node 94; `checked94` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert94 : Certificate 276 598 1497 := .split ⟨36, of_decide_eq_true rfl⟩ cert95 cert96
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked94 : Certificate.checkMask projection candidates clauses 355742260363355277511021200577225739462024452329783574502541381791963771884797953 34359738368 cert94 = true := by
  exact Certificate.checkMask_split projection candidates clauses 355742260363355277511021200577225739462024452329783574502541381791963771884797953 34359738368 355742260363355277511021200577225739462024452329783574502541381791963840604274689 103079215104 ⟨36, of_decide_eq_true rfl⟩ cert95 cert96 (by decide +kernel) checked95 checked96
/-- The coverage subtree at node 92; `checked92` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert92 : Certificate 276 598 1497 := .split ⟨50, of_decide_eq_true rfl⟩ cert93 cert94
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked92 : Certificate.checkMask projection candidates clauses 355742260363355277511021200577225739462024452329783574502541381790837871977955329 34359738368 cert92 = true := by
  exact Certificate.checkMask_split projection candidates clauses 355742260363355277511021200577225739462024452329783574502541381790837871977955329 34359738368 355742260363355277511021200577225739462024452329783574502541381791963771884797953 1125934266580992 ⟨50, of_decide_eq_true rfl⟩ cert93 cert94 (by decide +kernel) checked93 checked94
/-- The coverage subtree at node 90; `checked90` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert90 : Certificate 276 598 1497 := .split ⟨140, of_decide_eq_true rfl⟩ cert91 cert92
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked90 : Certificate.checkMask projection candidates clauses 355742260363355277511021200577225739460630655754875410556195399398797349383831553 34359738368 cert90 = true := by
  exact Certificate.checkMask_split projection candidates clauses 355742260363355277511021200577225739460630655754875410556195399398797349383831553 34359738368 355742260363355277511021200577225739462024452329783574502541381790837871977955329 1393796574908163946345982392040556953862144 ⟨140, of_decide_eq_true rfl⟩ cert91 cert92 (by decide +kernel) checked91 checked92
/-- The coverage subtree at node 88; `checked88` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert88 : Certificate 276 598 1497 := .split ⟨207, of_decide_eq_true rfl⟩ cert89 cert90
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked88 : Certificate.checkMask projection candidates clauses 355742260363355277305333130912074984191259507935206597433353416194599866465255425 34359738368 cert88 = true := by
  exact Certificate.checkMask_split projection candidates clauses 355742260363355277305333130912074984191259507935206597433353416194599866465255425 34359738368 355742260363355277511021200577225739460630655754875410556195399398797349383831553 205688069665150755269371147819668813122841983204197517278314496 ⟨207, of_decide_eq_true rfl⟩ cert89 cert90 (by decide +kernel) checked89 checked90
/-- The coverage subtree at node 86; `checked86` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert86 : Certificate 276 598 1497 := .split ⟨192, of_decide_eq_true rfl⟩ cert87 cert88
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked86 : Certificate.checkMask projection candidates clauses 355742260363355277305326853810339597510495672145783389766937313839155402430742529 34359738368 cert86 = true := by
  exact Certificate.checkMask_split projection candidates clauses 355742260363355277305326853810339597510495672145783389766937313839155402430742529 34359738368 355742260363355277305333130912074984191259507935206597433353416194599866465255425 6277101735386680763835789423207666416102355444498394251264 ⟨192, of_decide_eq_true rfl⟩ cert87 cert88 (by decide +kernel) checked87 checked88
/-- The coverage subtree at node 84; `checked84` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert84 : Certificate 276 598 1497 := .split ⟨191, of_decide_eq_true rfl⟩ cert85 cert86
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked84 : Certificate.checkMask projection candidates clauses 355742260363355277305323715259471904170113754251071785933729262661433170413486081 34359738368 cert84 = true := by
  exact Certificate.checkMask_split projection candidates clauses 355742260363355277305323715259471904170113754251071785933729262661433170413486081 34359738368 355742260363355277305326853810339597510495672145783389766937313839155402430742529 3138550867693340381917894711603833208051177722266376994816 ⟨191, of_decide_eq_true rfl⟩ cert85 cert86 (by decide +kernel) checked85 checked86
/-- The coverage subtree at node 82; `checked82` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert82 : Certificate 276 598 1497 := .split ⟨74, of_decide_eq_true rfl⟩ cert83 cert84
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked82 : Certificate.checkMask projection candidates clauses 355742260363355277305323715259471904170113754251071785933710373195501691832631297 34359738368 cert82 = true := by
  exact Certificate.checkMask_split projection candidates clauses 355742260363355277305323715259471904170113754251071785933710373195501691832631297 34359738368 355742260363355277305323715259471904170113754251071785933729262661433170413486081 18889465931512940593152 ⟨74, of_decide_eq_true rfl⟩ cert83 cert84 (by decide +kernel) checked83 checked84
/-- The coverage subtree at node 80; `checked80` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert80 : Certificate 276 598 1497 := .split ⟨21, of_decide_eq_true rfl⟩ cert81 cert82
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked80 : Certificate.checkMask projection candidates clauses 355742260363355277305323715259471904170113754251071785933710373195501691830534145 34359738368 cert80 = true := by
  exact Certificate.checkMask_split projection candidates clauses 355742260363355277305323715259471904170113754251071785933710373195501691830534145 34359738368 355742260363355277305323715259471904170113754251071785933710373195501691832631297 34361835520 ⟨21, of_decide_eq_true rfl⟩ cert81 cert82 (by decide +kernel) checked81 checked82
/-- The coverage subtree at node 78; `checked78` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert78 : Certificate 276 598 1497 := .split ⟨254, of_decide_eq_true rfl⟩ cert79 cert80
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked78 : Certificate.checkMask projection candidates clauses 355713312341045948256467822513219732193150436754905375792700508799499713548124161 34359738368 cert78 = true := by
  exact Certificate.checkMask_split projection candidates clauses 355713312341045948256467822513219732193150436754905375792700508799499713548124161 34359738368 355742260363355277305323715259471904170113754251071785933710373195501691830534145 28948022309329048855892746252171976963317496166410141009864396002012642148352 ⟨254, of_decide_eq_true rfl⟩ cert79 cert80 (by decide +kernel) checked79 checked80
/-- The coverage subtree at node 76; `checked76` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert76 : Certificate 276 598 1497 := .split ⟨196, of_decide_eq_true rfl⟩ cert77 cert78
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked76 : Certificate.checkMask projection candidates clauses 355713312341045948256367388885453545300929064124134053130042871112388288995917825 34359738368 cert76 = true := by
  exact Certificate.checkMask_split projection candidates clauses 355713312341045948256367388885453545300929064124134053130042871112388288995917825 34359738368 355713312341045948256467822513219732193150436754905375792700508799499713548124161 100433627766186892221372630771322662657637687111458911944704 ⟨196, of_decide_eq_true rfl⟩ cert77 cert78 (by decide +kernel) checked77 checked78
/-- The coverage subtree at node 74; `checked74` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert74 : Certificate 276 598 1497 := .split ⟨197, of_decide_eq_true rfl⟩ cert75 cert76
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked74 : Certificate.checkMask projection candidates clauses 355713312341045948256166521629921171516486318862591407804727595738165439891505153 34359738368 cert74 = true := by
  exact Certificate.checkMask_split projection candidates clauses 355713312341045948256166521629921171516486318862591407804727595738165439891505153 34359738368 355713312341045948256367388885453545300929064124134053130042871112388288995917825 200867255532373784442745261542645325315275374222883464151040 ⟨197, of_decide_eq_true rfl⟩ cert75 cert76 (by decide +kernel) checked75 checked76
/-- The coverage subtree at node 72; `checked72` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert72 : Certificate 276 598 1497 := .split ⟨45, of_decide_eq_true rfl⟩ cert73 cert74
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked72 : Certificate.checkMask projection candidates clauses 355713312341045948256166521629921171516486318862591407804727595738130255519416321 34359738368 cert72 = true := by
  exact Certificate.checkMask_split projection candidates clauses 355713312341045948256166521629921171516486318862591407804727595738130255519416321 34359738368 355713312341045948256166521629921171516486318862591407804727595738165439891505153 35218731827200 ⟨45, of_decide_eq_true rfl⟩ cert73 cert74 (by decide +kernel) checked73 checked74
/-- The coverage subtree at node 70; `checked70` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert70 : Certificate 276 598 1497 := .split ⟨213, of_decide_eq_true rfl⟩ cert71 cert72
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked70 : Certificate.checkMask projection candidates clauses 355713312341045935092130063060272834276732858403787367942840670669491348730544129 34359738368 cert70 = true := by
  exact Certificate.checkMask_split projection candidates clauses 355713312341045935092130063060272834276732858403787367942840670669491348730544129 34359738368 355713312341045948256166521629921171516486318862591407804727595738130255519416321 13164036458569648337239753460458804039861886925068638941148610560 ⟨213, of_decide_eq_true rfl⟩ cert71 cert72 (by decide +kernel) checked71 checked72
/-- The coverage subtree at node 68; `checked68` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert68 : Certificate 276 598 1497 := .split ⟨100, of_decide_eq_true rfl⟩ cert69 cert70
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked68 : Certificate.checkMask projection candidates clauses 355713312341045935092130063060272834276732858403786100292240442440089852027338753 34359738368 cert68 = true := by
  exact Certificate.checkMask_split projection candidates clauses 355713312341045935092130063060272834276732858403786100292240442440089852027338753 34359738368 355713312341045935092130063060272834276732858403787367942840670669491348730544129 1267650600228229401531062943744 ⟨100, of_decide_eq_true rfl⟩ cert69 cert70 (by decide +kernel) checked69 checked70
/-- The coverage subtree at node 66; `checked66` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert66 : Certificate 276 598 1497 := .split ⟨169, of_decide_eq_true rfl⟩ cert67 cert68
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked66 : Certificate.checkMask projection candidates clauses 355713312341045935092130063059524545438419436109665813657889705534026014565335041 34359738368 cert66 = true := by
  exact Certificate.checkMask_split projection candidates clauses 355713312341045935092130063059524545438419436109665813657889705534026014565335041 34359738368 355713312341045935092130063060272834276732858403786100292240442440089852027338753 748288838313422294120286634350736906063871821742080 ⟨169, of_decide_eq_true rfl⟩ cert67 cert68 (by decide +kernel) checked67 checked68
/-- The coverage subtree at node 64; `checked64` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert64 : Certificate 276 598 1497 := .split ⟨170, of_decide_eq_true rfl⟩ cert65 cert66
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked64 : Certificate.checkMask projection candidates clauses 355713312341045935092130063058027967761792591521425240389188231721898339641327617 34359738368 cert64 = true := by
  exact Certificate.checkMask_split projection candidates clauses 355713312341045935092130063058027967761792591521425240389188231721898339641327617 34359738368 355713312341045935092130063059524545438419436109665813657889705534026014565335041 1496577676626844588240573268701473812127709283745792 ⟨170, of_decide_eq_true rfl⟩ cert65 cert66 (by decide +kernel) checked65 checked66
/-- The coverage subtree at node 62; `checked62` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert62 : Certificate 276 598 1497 := .split ⟨39, of_decide_eq_true rfl⟩ cert63 cert64
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked62 : Certificate.checkMask projection candidates clauses 355713312341045935092130063058027967761792591521425240389188231721897789885513729 34359738368 cert62 = true := by
  exact Certificate.checkMask_split projection candidates clauses 355713312341045935092130063058027967761792591521425240389188231721897789885513729 34359738368 355713312341045935092130063058027967761792591521425240389188231721898339641327617 584115552256 ⟨39, of_decide_eq_true rfl⟩ cert63 cert64 (by decide +kernel) checked63 checked64
/-- The coverage subtree at node 60; `checked60` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert60 : Certificate 276 598 1497 := .split ⟨195, of_decide_eq_true rfl⟩ cert61 cert62
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked60 : Certificate.checkMask projection candidates clauses 355713312341045935092079846244144874315681905206039579057859412878342077609410561 34359738368 cert60 = true := by
  exact Certificate.checkMask_split projection candidates clauses 355713312341045935092079846244144874315681905206039579057859412878342077609410561 34359738368 355713312341045935092130063058027967761792591521425240389188231721897789885513729 50216813883093446110686315385661331328818843555746635841536 ⟨195, of_decide_eq_true rfl⟩ cert61 cert62 (by decide +kernel) checked61 checked62
/-- The coverage subtree at node 58; `checked58` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert58 : Certificate 276 598 1497 := .split ⟨243, of_decide_eq_true rfl⟩ cert59 cert60
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked58 : Certificate.checkMask projection candidates clauses 355713298206269416865005209577764868372333778586168404052907747905492467268452353 34359738368 cert58 = true := by
  exact Certificate.checkMask_split projection candidates clauses 355713298206269416865005209577764868372333778586168404052907747905492467268452353 34359738368 355713312341045935092079846244144874315681905206039579057859412878342077609410561 14134776518227074636666380005943348126619871175004951664972849644700696576 ⟨243, of_decide_eq_true rfl⟩ cert59 cert60 (by decide +kernel) checked59 checked60
/-- The coverage subtree at node 56; `checked56` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert56 : Certificate 276 598 1497 := .split ⟨114, of_decide_eq_true rfl⟩ cert57 cert58
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked56 : Certificate.checkMask projection candidates clauses 355713298206269416865005209577764868372333778565399216618768437391370481951571969 34359738368 cert56 = true := by
  exact Certificate.checkMask_split projection candidates clauses 355713298206269416865005209577764868372333778565399216618768437391370481951571969 34359738368 355713298206269416865005209577764868372333778586168404052907747905492467268452353 20769187434139310514122019676618752 ⟨114, of_decide_eq_true rfl⟩ cert57 cert58 (by decide +kernel) checked57 checked58
/-- The coverage subtree at node 54; `checked54` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert54 : Certificate 276 598 1497 := .split ⟨163, of_decide_eq_true rfl⟩ cert55 cert56
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked54 : Certificate.checkMask projection candidates clauses 355713298206269416865005209577753176359235131342053587140106707127213234491228161 34359738368 cert54 = true := by
  exact Certificate.checkMask_split projection candidates clauses 355713298206269416865005209577753176359235131342053587140106707127213234491228161 34359738368 355713298206269416865005209577764868372333778565399216618768437391370481951571969 11692013098647223345629478661730264157281820082176 ⟨163, of_decide_eq_true rfl⟩ cert55 cert56 (by decide +kernel) checked55 checked56
/-- The coverage subtree at node 52; `checked52` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert52 : Certificate 276 598 1497 := .split ⟨227, of_decide_eq_true rfl⟩ cert53 cert54
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked52 : Certificate.checkMask projection candidates clauses 355713298206053737291668004459395840238538974296664489984726382547364405609234433 34359738368 cert52 = true := by
  exact Certificate.checkMask_split projection candidates clauses 355713298206053737291668004459395840238538974296664489984726382547364405609234433 34359738368 355713298206269416865005209577753176359235131342053587140106707127213234491228161 215679573337205118357336120696157045389097155380324579848863241732096 ⟨227, of_decide_eq_true rfl⟩ cert53 cert54 (by decide +kernel) checked53 checked54
/-- The coverage subtree at node 50; `checked50` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert50 : Certificate 276 598 1497 := .split ⟨0, of_decide_eq_true rfl⟩ cert51 cert52
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked50 : Certificate.checkMask projection candidates clauses 355713298206053737291668004459395840238538974296664489984726382547364405609234432 34359738368 cert50 = true := by
  exact Certificate.checkMask_split projection candidates clauses 355713298206053737291668004459395840238538974296664489984726382547364405609234432 34359738368 355713298206053737291668004459395840238538974296664489984726382547364405609234433 34359738369 ⟨0, of_decide_eq_true rfl⟩ cert51 cert52 (by decide +kernel) checked51 checked52
/-- The coverage subtree at node 48; `checked48` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert48 : Certificate 276 598 1497 := .split ⟨161, of_decide_eq_true rfl⟩ cert49 cert50
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked48 : Certificate.checkMask projection candidates clauses 355713298206053737291668004459392917235264312490828082615060949981325093744148480 34359738368 cert48 = true := by
  exact Certificate.checkMask_split projection candidates clauses 355713298206053737291668004459392917235264312490828082615060949981325093744148480 34359738368 355713298206053737291668004459395840238538974296664489984726382547364405609234432 2923003274661805836407369665432566039346224824320 ⟨161, of_decide_eq_true rfl⟩ cert49 cert50 (by decide +kernel) checked49 checked50
/-- The coverage subtree at node 46; `checked46` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert46 : Certificate 276 598 1497 := .split ⟨215, of_decide_eq_true rfl⟩ cert47 cert48
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked46 : Certificate.checkMask projection candidates clauses 355713298206053684635522170180799568276250470655611923167513249706769466588659712 34359738368 cert46 = true := by
  exact Certificate.checkMask_split projection candidates clauses 355713298206053684635522170180799568276250470655611923167513249706769466588659712 34359738368 355713298206053737291668004459392917235264312490828082615060949981325093744148480 52656145834278593348959013841835216159447547700274555661515227136 ⟨215, of_decide_eq_true rfl⟩ cert47 cert48 (by decide +kernel) checked47 checked48
/-- The coverage subtree at node 44; `checked44` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert44 : Certificate 276 598 1497 := .split ⟨219, of_decide_eq_true rfl⟩ cert45 cert46
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked44 : Certificate.checkMask projection candidates clauses 355713298206052842137188821723305984932029001292153372006750045313879432100839424 34359738368 cert44 = true := by
  exact Certificate.checkMask_split projection candidates clauses 355713298206052842137188821723305984932029001292153372006750045313879432100839424 34359738368 355713298206053684635522170180799568276250470655611923167513249706769466588659712 842498333348457493583344221469363458551160763204392890068847558656 ⟨219, of_decide_eq_true rfl⟩ cert45 cert46 (by decide +kernel) checked45 checked46
/-- The coverage subtree at node 42; `checked42` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert42 : Certificate 276 598 1497 := .split ⟨266, of_decide_eq_true rfl⟩ cert43 cert44
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked42 : Certificate.checkMask projection candidates clauses 237142198827041058023452133074409567290280536994537434430345479289776387349544960 34359738368 cert42 = true := by
  exact Certificate.checkMask_split projection candidates clauses 237142198827041058023452133074409567290280536994537434430345479289776387349544960 34359738368 355713298206052842137188821723305984932029001292153372006750045313879432100839424 118571099379011784113736688648896417641748464297615937576404566024103079111032832 ⟨266, of_decide_eq_true rfl⟩ cert43 cert44 (by decide +kernel) checked43 checked44
/-- The coverage subtree at node 40; `checked40` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert40 : Certificate 276 598 1497 := .split ⟨137, of_decide_eq_true rfl⟩ cert41 cert42
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked40 : Certificate.checkMask projection candidates clauses 237142198827041058023452133074409567290106312422673913937052231490771322025279488 34359738368 cert40 = true := by
  exact Certificate.checkMask_split projection candidates clauses 237142198827041058023452133074409567290106312422673913937052231490771322025279488 34359738368 237142198827041058023452133074409567290280536994537434430345479289776387349544960 174224571863520493293247799005099684003840 ⟨137, of_decide_eq_true rfl⟩ cert41 cert42 (by decide +kernel) checked41 checked42
/-- The coverage subtree at node 38; `checked38` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert38 : Certificate 276 598 1497 := .split ⟨233, of_decide_eq_true rfl⟩ cert39 cert40
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked38 : Certificate.checkMask projection candidates clauses 237142198813237565329871005499540055565552261517771695992711458380446273577680896 34359738368 cert38 = true := by
  exact Certificate.checkMask_split projection candidates clauses 237142198813237565329871005499540055565552261517771695992711458380446273577680896 34359738368 237142198827041058023452133074409567290106312422673913937052231490771322025279488 13803492693581127574869511724554050904902217944340773110325082807336960 ⟨233, of_decide_eq_true rfl⟩ cert39 cert40 (by decide +kernel) checked39 checked40
/-- The coverage subtree at node 36; `checked36` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert36 : Certificate 276 598 1497 := .split ⟨180, of_decide_eq_true rfl⟩ cert37 cert38
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked36 : Certificate.checkMask projection candidates clauses 237142198813237565329871003967044514699663403159424668842402274761707151394078720 34359738368 cert36 = true := by
  exact Certificate.checkMask_split projection candidates clauses 237142198813237565329871003967044514699663403159424668842402274761707151394078720 34359738368 237142198813237565329871005499540055565552261517771695992711458380446273577680896 1532495540865888858358347027150309183618739156543340544 ⟨180, of_decide_eq_true rfl⟩ cert37 cert38 (by decide +kernel) checked37 checked38
/-- The coverage subtree at node 34; `checked34` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert34 : Certificate 276 598 1497 := .split ⟨235, of_decide_eq_true rfl⟩ cert35 cert36
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked34 : Certificate.checkMask projection candidates clauses 237142198758023594555546493667566467801447199539815797065039182320406957603684352 34359738368 cert34 = true := by
  exact Certificate.checkMask_split projection candidates clauses 237142198758023594555546493667566467801447199539815797065039182320406957603684352 34359738368 237142198813237565329871003967044514699663403159424668842402274761707151394078720 55213970774324510299478046898216203619608871777363092441300228150132736 ⟨235, of_decide_eq_true rfl⟩ cert35 cert36 (by decide +kernel) checked35 checked36
/-- The coverage subtree at node 32; `checked32` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert32 : Certificate 276 598 1497 := .split ⟨164, of_decide_eq_true rfl⟩ cert33 cert34
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked32 : Certificate.checkMask projection candidates clauses 237142198758023594555546493667543083775249905093124538107715721792092462682996736 34359738368 cert32 = true := by
  exact Certificate.checkMask_split projection candidates clauses 237142198758023594555546493667543083775249905093124538107715721792092462682996736 34359738368 237142198758023594555546493667566467801447199539815797065039182320406957603684352 23384026197294446691258957323460528314529280425984 ⟨164, of_decide_eq_true rfl⟩ cert33 cert34 (by decide +kernel) checked33 checked34
/-- The coverage subtree at node 30; `checked30` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert30 : Certificate 276 598 1497 := .split ⟨165, of_decide_eq_true rfl⟩ cert31 cert32
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked30 : Certificate.checkMask projection candidates clauses 237142198758023594555546493667496315722855316199742020193068800735463472841621504 34359738368 cert30 = true := by
  exact Certificate.checkMask_split projection candidates clauses 237142198758023594555546493667496315722855316199742020193068800735463472841621504 34359738368 237142198758023594555546493667543083775249905093124538107715721792092462682996736 46768052394588893382517914646921056629024201113600 ⟨165, of_decide_eq_true rfl⟩ cert31 cert32 (by decide +kernel) checked31 checked32
/-- The coverage subtree at node 541; `checked541` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert541 : Certificate 276 598 1497 := (.reject ⟨101, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked541 : Certificate.checkMask projection candidates clauses 237142198758023594555546493667496315722855316199742020193068800735463507201359872 0 cert541 = true := by
  decide +kernel
/-- The coverage subtree at node 29; `checked29` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert29 : Certificate 276 598 1497 := .split ⟨35, of_decide_eq_true rfl⟩ cert30 cert541
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked29 : Certificate.checkMask projection candidates clauses 237142198758023594555546493667496315722855316199742020193068800735463472841621504 0 cert29 = true := by
  exact Certificate.checkMask_split projection candidates clauses 237142198758023594555546493667496315722855316199742020193068800735463472841621504 0 237142198758023594555546493667496315722855316199742020193068800735463507201359872 34359738368 ⟨35, of_decide_eq_true rfl⟩ cert30 cert541 (by decide +kernel) checked30 checked541
/-- The coverage subtree at node 27; `checked27` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert27 : Certificate 276 598 1497 := .split ⟨57, of_decide_eq_true rfl⟩ cert28 cert29
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked27 : Certificate.checkMask projection candidates clauses 237142198758023594555546493667496315722855316199742020193068800591348284765765632 0 cert27 = true := by
  exact Certificate.checkMask_split projection candidates clauses 237142198758023594555546493667496315722855316199742020193068800591348284765765632 0 237142198758023594555546493667496315722855316199742020193068800735463472841621504 144115188075855872 ⟨57, of_decide_eq_true rfl⟩ cert28 cert29 (by decide +kernel) checked28 checked29
/-- The coverage subtree at node 25; `checked25` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert25 : Certificate 276 598 1497 := .split ⟨129, of_decide_eq_true rfl⟩ cert26 cert27
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked25 : Certificate.checkMask projection candidates clauses 237142198758023594555546493667496315722854635635008178316141873842133421229342720 0 cert25 = true := by
  exact Certificate.checkMask_split projection candidates clauses 237142198758023594555546493667496315722854635635008178316141873842133421229342720 0 237142198758023594555546493667496315722855316199742020193068800591348284765765632 680564733841876926926749214863536422912 ⟨129, of_decide_eq_true rfl⟩ cert26 cert27 (by decide +kernel) checked26 checked27
/-- The coverage subtree at node 23; `checked23` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert23 : Certificate 276 598 1497 := .split ⟨67, of_decide_eq_true rfl⟩ cert24 cert25
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked23 : Certificate.checkMask projection candidates clauses 237142198758023594555546493667496315722854635635008178316141726268180831552929792 0 cert23 = true := by
  exact Certificate.checkMask_split projection candidates clauses 237142198758023594555546493667496315722854635635008178316141726268180831552929792 0 237142198758023594555546493667496315722854635635008178316141873842133421229342720 147573952589676412928 ⟨67, of_decide_eq_true rfl⟩ cert24 cert25 (by decide +kernel) checked24 checked25
/-- The coverage subtree at node 21; `checked21` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert21 : Certificate 276 598 1497 := .split ⟨187, of_decide_eq_true rfl⟩ cert22 cert23
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked21 : Certificate.checkMask projection candidates clauses 237142198758023594555546297508067084889080765766588703076566223069573192051851264 0 cert21 = true := by
  exact Certificate.checkMask_split projection candidates clauses 237142198758023594555546297508067084889080765766588703076566223069573192051851264 0 237142198758023594555546493667496315722854635635008178316141726268180831552929792 196159429230833773869868419475239575503198607639501078528 ⟨187, of_decide_eq_true rfl⟩ cert22 cert23 (by decide +kernel) checked22 checked23
/-- The coverage subtree at node 19; `checked19` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert19 : Certificate 276 598 1497 := .split ⟨136, of_decide_eq_true rfl⟩ cert20 cert21
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked19 : Certificate.checkMask projection candidates clauses 237142198758023594555546297508067084888993653480656942829919599170070659389718528 0 cert19 = true := by
  exact Certificate.checkMask_split projection candidates clauses 237142198758023594555546297508067084888993653480656942829919599170070659389718528 0 237142198758023594555546297508067084889080765766588703076566223069573192051851264 87112285931760246646623899502532662132736 ⟨136, of_decide_eq_true rfl⟩ cert20 cert21 (by decide +kernel) checked20 checked21
/-- The coverage subtree at node 17; `checked17` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert17 : Certificate 276 598 1497 := .split ⟨68, of_decide_eq_true rfl⟩ cert18 cert19
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked17 : Certificate.checkMask projection candidates clauses 237142198758023594555546297508067084888993653480656942829919304022165480036892672 0 cert17 = true := by
  exact Certificate.checkMask_split projection candidates clauses 237142198758023594555546297508067084888993653480656942829919304022165480036892672 0 237142198758023594555546297508067084888993653480656942829919599170070659389718528 295147905179352825856 ⟨68, of_decide_eq_true rfl⟩ cert18 cert19 (by decide +kernel) checked18 checked19
/-- The coverage subtree at node 15; `checked15` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert15 : Certificate 276 598 1497 := .split ⟨267, of_decide_eq_true rfl⟩ cert16 cert17
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked15 : Certificate.checkMask projection candidates clauses 26328072920210274249605496724885425067677110171973959390534303744 0 cert15 = true := by
  exact Certificate.checkMask_split projection candidates clauses 26328072920210274249605496724885425067677110171973959390534303744 0 237142198758023594555546297508067084888993653480656942829919304022165480036892672 237142198758023568227473377297792835283496928595231875152809132048206089502588928 ⟨267, of_decide_eq_true rfl⟩ cert16 cert17 (by decide +kernel) checked16 checked17
/-- The coverage subtree at node 13; `checked13` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert13 : Certificate 276 598 1497 := .split ⟨214, of_decide_eq_true rfl⟩ cert14 cert15
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked13 : Certificate.checkMask projection candidates clauses 3070977575125989803967816987953336321836681576956559360 0 cert13 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3070977575125989803967816987953336321836681576956559360 0 26328072920210274249605496724885425067677110171973959390534303744 26328072917139296674479506920917608079723773850137277813577744384 ⟨214, of_decide_eq_true rfl⟩ cert14 cert15 (by decide +kernel) checked14 checked15
/-- The coverage subtree at node 11; `checked11` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert11 : Certificate 276 598 1497 := .split ⟨181, of_decide_eq_true rfl⟩ cert12 cert13
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked11 : Certificate.checkMask projection candidates clauses 5986493394212087251122933652717954599203332589355008 0 cert11 = true := by
  exact Certificate.checkMask_split projection candidates clauses 5986493394212087251122933652717954599203332589355008 0 3070977575125989803967816987953336321836681576956559360 3064991081731777716716694054300618367237478244367204352 ⟨181, of_decide_eq_true rfl⟩ cert12 cert13 (by decide +kernel) checked12 checked13
/-- The coverage subtree at node 9; `checked9` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert9 : Certificate 276 598 1497 := .split ⟨172, of_decide_eq_true rfl⟩ cert10 cert11
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked9 : Certificate.checkMask projection candidates clauses 182687704708898160640577912059350692632893325312 0 cert9 = true := by
  exact Certificate.checkMask_split projection candidates clauses 182687704708898160640577912059350692632893325312 0 5986493394212087251122933652717954599203332589355008 5986310706507378352962293074805895248510699696029696 ⟨172, of_decide_eq_true rfl⟩ cert10 cert11 (by decide +kernel) checked10 checked11
/-- The coverage subtree at node 7; `checked7` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert7 : Certificate 276 598 1497 := .split ⟨157, of_decide_eq_true rfl⟩ cert8 cert9
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked7 : Certificate.checkMask projection candidates clauses 42535295865117307969815315175901757440 0 cert7 = true := by
  exact Certificate.checkMask_split projection candidates clauses 42535295865117307969815315175901757440 0 182687704708898160640577912059350692632893325312 182687704666362864775460604089535377456991567872 ⟨157, of_decide_eq_true rfl⟩ cert8 cert9 (by decide +kernel) checked8 checked9
/-- The coverage subtree at node 5; `checked5` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert5 : Certificate 276 598 1497 := .split ⟨125, of_decide_eq_true rfl⟩ cert6 cert7
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked5 : Certificate.checkMask projection candidates clauses 36893489246930731008 0 cert5 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36893489246930731008 0 42535295865117307969815315175901757440 42535295865117307932921825928971026432 ⟨125, of_decide_eq_true rfl⟩ cert6 cert7 (by decide +kernel) checked6 checked7
/-- The coverage subtree at node 3; `checked3` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert3 : Certificate 276 598 1497 := .split ⟨65, of_decide_eq_true rfl⟩ cert4 cert5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked3 : Certificate.checkMask projection candidates clauses 1099511627776 0 cert3 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1099511627776 0 36893489246930731008 36893488147419103232 ⟨65, of_decide_eq_true rfl⟩ cert4 cert5 (by decide +kernel) checked4 checked5
/-- The coverage subtree at node 1; `checked1` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert1 : Certificate 276 598 1497 := .split ⟨40, of_decide_eq_true rfl⟩ cert2 cert3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked1 : Certificate.checkMask projection candidates clauses 0 0 cert1 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 0 1099511627776 1099511627776 ⟨40, of_decide_eq_true rfl⟩ cert2 cert3 (by decide +kernel) checked2 checked3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem coverage (r : Row 276) (h : ∀ i, Satisfies (clauses i) r) :
    ∃ j, (fun i ↦ r (projection i)) = candidates j :=
  Certificate.coversMask projection candidates clauses cert1 checked1 r h
end TopologyByExample.Slices.CompactHausdorff.Candidates
