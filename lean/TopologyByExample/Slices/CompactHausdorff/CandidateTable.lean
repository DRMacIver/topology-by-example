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
def projection (i : Fin 28) : Fin 149 := (if i.val < 14 then (if i.val < 7 then (if i.val < 3 then (if i.val < 1 then ⟨56, of_decide_eq_true rfl⟩ else (if i.val < 2 then ⟨38, of_decide_eq_true rfl⟩ else ⟨15, of_decide_eq_true rfl⟩)) else (if i.val < 5 then (if i.val < 4 then ⟨144, of_decide_eq_true rfl⟩ else ⟨90, of_decide_eq_true rfl⟩) else (if i.val < 6 then ⟨113, of_decide_eq_true rfl⟩ else ⟨32, of_decide_eq_true rfl⟩))) else (if i.val < 10 then (if i.val < 8 then ⟨60, of_decide_eq_true rfl⟩ else (if i.val < 9 then ⟨62, of_decide_eq_true rfl⟩ else ⟨114, of_decide_eq_true rfl⟩)) else (if i.val < 12 then (if i.val < 11 then ⟨37, of_decide_eq_true rfl⟩ else ⟨103, of_decide_eq_true rfl⟩) else (if i.val < 13 then ⟨115, of_decide_eq_true rfl⟩ else ⟨71, of_decide_eq_true rfl⟩)))) else (if i.val < 21 then (if i.val < 17 then (if i.val < 15 then ⟨28, of_decide_eq_true rfl⟩ else (if i.val < 16 then ⟨99, of_decide_eq_true rfl⟩ else ⟨74, of_decide_eq_true rfl⟩)) else (if i.val < 19 then (if i.val < 18 then ⟨25, of_decide_eq_true rfl⟩ else ⟨75, of_decide_eq_true rfl⟩) else (if i.val < 20 then ⟨108, of_decide_eq_true rfl⟩ else ⟨146, of_decide_eq_true rfl⟩))) else (if i.val < 24 then (if i.val < 22 then ⟨50, of_decide_eq_true rfl⟩ else (if i.val < 23 then ⟨51, of_decide_eq_true rfl⟩ else ⟨83, of_decide_eq_true rfl⟩)) else (if i.val < 26 then (if i.val < 25 then ⟨46, of_decide_eq_true rfl⟩ else ⟨47, of_decide_eq_true rfl⟩) else (if i.val < 27 then ⟨31, of_decide_eq_true rfl⟩ else ⟨27, of_decide_eq_true rfl⟩)))))
end
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The clauses of the encoded Boolean theory, indexed in certificate order. -/
@[expose]
noncomputable def clauses (i : Fin 1126) : List (Literal 149) := (if i.val < 563 then (if i.val < 281 then (if i.val < 140 then (if i.val < 70 then (if i.val < 35 then (if i.val < 17 then (if i.val < 8 then (if i.val < 4 then (if i.val < 2 then (if i.val < 1 then [(⟨2, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)] else [(⟨2, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)]) else (if i.val < 3 then [(⟨2, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else [(⟨2, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)])) else (if i.val < 6 then (if i.val < 5 then [(⟨2, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] else [(⟨3, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)]) else (if i.val < 7 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)] else [(⟨3, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 12 then (if i.val < 10 then (if i.val < 9 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨3, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)]) else (if i.val < 11 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)])) else (if i.val < 14 then (if i.val < 13 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)]) else (if i.val < 15 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else (if i.val < 16 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 26 then (if i.val < 21 then (if i.val < 19 then (if i.val < 18 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨5, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)]) else (if i.val < 20 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else [(⟨5, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)])) else (if i.val < 23 then (if i.val < 22 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else [(⟨5, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false)]) else (if i.val < 24 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false)] else (if i.val < 25 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else [(⟨5, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true), (⟨50, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 30 then (if i.val < 28 then (if i.val < 27 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨6, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)]) else (if i.val < 29 then [(⟨6, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨6, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)])) else (if i.val < 32 then (if i.val < 31 then [(⟨6, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] else [(⟨6, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 33 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else (if i.val < 34 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨7, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 52 then (if i.val < 43 then (if i.val < 39 then (if i.val < 37 then (if i.val < 36 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨9, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)]) else (if i.val < 38 then [(⟨9, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else [(⟨10, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)])) else (if i.val < 41 then (if i.val < 40 then [(⟨10, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)] else [(⟨10, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)]) else (if i.val < 42 then [(⟨10, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨10, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 47 then (if i.val < 45 then (if i.val < 44 then [(⟨10, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)] else [(⟨10, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true), (⟨126, of_decide_eq_true rfl⟩, true)]) else (if i.val < 46 then [(⟨11, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨11, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)])) else (if i.val < 49 then (if i.val < 48 then [(⟨11, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨11, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)]) else (if i.val < 50 then [(⟨11, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true), (⟨108, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else (if i.val < 51 then [(⟨11, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true), (⟨108, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)] else [(⟨11, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true), (⟨25, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 61 then (if i.val < 56 then (if i.val < 54 then (if i.val < 53 then [(⟨11, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨11, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)]) else (if i.val < 55 then [(⟨11, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)] else [(⟨130, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])) else (if i.val < 58 then (if i.val < 57 then [(⟨11, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else [(⟨11, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)]) else (if i.val < 59 then [(⟨11, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else (if i.val < 60 then [(⟨12, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨12, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 65 then (if i.val < 63 then (if i.val < 62 then [(⟨13, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)] else [(⟨13, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)]) else (if i.val < 64 then [(⟨13, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)] else [(⟨13, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)])) else (if i.val < 67 then (if i.val < 66 then [(⟨15, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else [(⟨15, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true), (⟨16, of_decide_eq_true rfl⟩, true)]) else (if i.val < 68 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else (if i.val < 69 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨16, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false)]))))))) else (if i.val < 105 then (if i.val < 87 then (if i.val < 78 then (if i.val < 74 then (if i.val < 72 then (if i.val < 71 then [(⟨17, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else [(⟨17, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)]) else (if i.val < 73 then [(⟨33, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨18, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, false)])) else (if i.val < 76 then (if i.val < 75 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)]) else (if i.val < 77 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 82 then (if i.val < 80 then (if i.val < 79 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 81 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)])) else (if i.val < 84 then (if i.val < 83 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)]) else (if i.val < 85 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)] else (if i.val < 86 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 96 then (if i.val < 91 then (if i.val < 89 then (if i.val < 88 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)]) else (if i.val < 90 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)])) else (if i.val < 93 then (if i.val < 92 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)]) else (if i.val < 94 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)] else (if i.val < 95 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 100 then (if i.val < 98 then (if i.val < 97 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)]) else (if i.val < 99 then [(⟨20, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] else [(⟨20, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)])) else (if i.val < 102 then (if i.val < 101 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)]) else (if i.val < 103 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)] else (if i.val < 104 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 122 then (if i.val < 113 then (if i.val < 109 then (if i.val < 107 then (if i.val < 106 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true), (⟨144, of_decide_eq_true rfl⟩, true)]) else (if i.val < 108 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)])) else (if i.val < 111 then (if i.val < 110 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)]) else (if i.val < 112 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 117 then (if i.val < 115 then (if i.val < 114 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)]) else (if i.val < 116 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)])) else (if i.val < 119 then (if i.val < 118 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)]) else (if i.val < 120 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 121 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 131 then (if i.val < 126 then (if i.val < 124 then (if i.val < 123 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)]) else (if i.val < 125 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)])) else (if i.val < 128 then (if i.val < 127 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨33, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)]) else (if i.val < 129 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨3, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)] else (if i.val < 130 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨107, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨23, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 135 then (if i.val < 133 then (if i.val < 132 then [(⟨23, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)] else [(⟨23, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 134 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)])) else (if i.val < 137 then (if i.val < 136 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)]) else (if i.val < 138 then [(⟨25, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)] else (if i.val < 139 then [(⟨25, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else [(⟨25, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 210 then (if i.val < 175 then (if i.val < 157 then (if i.val < 148 then (if i.val < 144 then (if i.val < 142 then (if i.val < 141 then [(⟨26, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨26, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)]) else (if i.val < 143 then [(⟨26, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨26, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)])) else (if i.val < 146 then (if i.val < 145 then [(⟨26, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)]) else (if i.val < 147 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 152 then (if i.val < 150 then (if i.val < 149 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)]) else (if i.val < 151 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)])) else (if i.val < 154 then (if i.val < 153 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 155 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] else (if i.val < 156 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 166 then (if i.val < 161 then (if i.val < 159 then (if i.val < 158 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)]) else (if i.val < 160 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)])) else (if i.val < 163 then (if i.val < 162 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)]) else (if i.val < 164 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else (if i.val < 165 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 170 then (if i.val < 168 then (if i.val < 167 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)]) else (if i.val < 169 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])) else (if i.val < 172 then (if i.val < 171 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)]) else (if i.val < 173 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false)] else (if i.val < 174 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false)] else [(⟨28, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, false)])))))) else (if i.val < 192 then (if i.val < 183 then (if i.val < 179 then (if i.val < 177 then (if i.val < 176 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, false)] else [(⟨29, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)]) else (if i.val < 178 then [(⟨29, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, true)] else [(⟨29, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)])) else (if i.val < 181 then (if i.val < 180 then [(⟨29, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else [(⟨29, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)]) else (if i.val < 182 then [(⟨31, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else [(⟨31, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 187 then (if i.val < 185 then (if i.val < 184 then [(⟨31, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] else [(⟨31, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)]) else (if i.val < 186 then [(⟨31, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else [(⟨31, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)])) else (if i.val < 189 then (if i.val < 188 then [(⟨31, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else [(⟨31, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)]) else (if i.val < 190 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else (if i.val < 191 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 201 then (if i.val < 196 then (if i.val < 194 then (if i.val < 193 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)]) else (if i.val < 195 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)])) else (if i.val < 198 then (if i.val < 197 then [(⟨32, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨32, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)]) else (if i.val < 199 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else (if i.val < 200 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 205 then (if i.val < 203 then (if i.val < 202 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)]) else (if i.val < 204 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, true)])) else (if i.val < 207 then (if i.val < 206 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)]) else (if i.val < 208 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)] else (if i.val < 209 then [(⟨36, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨36, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 245 then (if i.val < 227 then (if i.val < 218 then (if i.val < 214 then (if i.val < 212 then (if i.val < 211 then [(⟨36, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)]) else (if i.val < 213 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)])) else (if i.val < 216 then (if i.val < 215 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)]) else (if i.val < 217 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 222 then (if i.val < 220 then (if i.val < 219 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)]) else (if i.val < 221 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)])) else (if i.val < 224 then (if i.val < 223 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true), (⟨33, of_decide_eq_true rfl⟩, false)]) else (if i.val < 225 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)] else (if i.val < 226 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 236 then (if i.val < 231 then (if i.val < 229 then (if i.val < 228 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)]) else (if i.val < 230 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)])) else (if i.val < 233 then (if i.val < 232 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)]) else (if i.val < 234 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else (if i.val < 235 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 240 then (if i.val < 238 then (if i.val < 237 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] else [(⟨39, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]) else (if i.val < 239 then [(⟨39, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨39, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)])) else (if i.val < 242 then (if i.val < 241 then [(⟨39, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨39, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)]) else (if i.val < 243 then [(⟨39, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)] else (if i.val < 244 then [(⟨39, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨41, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 263 then (if i.val < 254 then (if i.val < 249 then (if i.val < 247 then (if i.val < 246 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)]) else (if i.val < 248 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false)])) else (if i.val < 251 then (if i.val < 250 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true), (⟨49, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true), (⟨3, of_decide_eq_true rfl⟩, true)]) else (if i.val < 252 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true), (⟨120, of_decide_eq_true rfl⟩, false)] else (if i.val < 253 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 258 then (if i.val < 256 then (if i.val < 255 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true), (⟨126, of_decide_eq_true rfl⟩, true), (⟨61, of_decide_eq_true rfl⟩, false)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true), (⟨29, of_decide_eq_true rfl⟩, true)]) else (if i.val < 257 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)])) else (if i.val < 260 then (if i.val < 259 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)]) else (if i.val < 261 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else (if i.val < 262 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 272 then (if i.val < 267 then (if i.val < 265 then (if i.val < 264 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)]) else (if i.val < 266 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true), (⟨107, of_decide_eq_true rfl⟩, false)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)])) else (if i.val < 269 then (if i.val < 268 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true), (⟨61, of_decide_eq_true rfl⟩, false)]) else (if i.val < 270 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else (if i.val < 271 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 276 then (if i.val < 274 then (if i.val < 273 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)]) else (if i.val < 275 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)])) else (if i.val < 278 then (if i.val < 277 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)]) else (if i.val < 279 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)] else (if i.val < 280 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)]))))))))) else (if i.val < 422 then (if i.val < 351 then (if i.val < 316 then (if i.val < 298 then (if i.val < 289 then (if i.val < 285 then (if i.val < 283 then (if i.val < 282 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true), (⟨57, of_decide_eq_true rfl⟩, true)]) else (if i.val < 284 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true), (⟨131, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true), (⟨120, of_decide_eq_true rfl⟩, true)])) else (if i.val < 287 then (if i.val < 286 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true), (⟨137, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true), (⟨120, of_decide_eq_true rfl⟩, true)]) else (if i.val < 288 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 293 then (if i.val < 291 then (if i.val < 290 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨44, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)]) else (if i.val < 292 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)])) else (if i.val < 295 then (if i.val < 294 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)]) else (if i.val < 296 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else (if i.val < 297 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 307 then (if i.val < 302 then (if i.val < 300 then (if i.val < 299 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)]) else (if i.val < 301 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)])) else (if i.val < 304 then (if i.val < 303 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)]) else (if i.val < 305 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else (if i.val < 306 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 311 then (if i.val < 309 then (if i.val < 308 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)]) else (if i.val < 310 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)])) else (if i.val < 313 then (if i.val < 312 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)]) else (if i.val < 314 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)] else (if i.val < 315 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 333 then (if i.val < 324 then (if i.val < 320 then (if i.val < 318 then (if i.val < 317 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)]) else (if i.val < 319 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)])) else (if i.val < 322 then (if i.val < 321 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨69, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)]) else (if i.val < 323 then [(⟨69, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨69, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 328 then (if i.val < 326 then (if i.val < 325 then [(⟨69, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else [(⟨69, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)]) else (if i.val < 327 then [(⟨69, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true), (⟨79, of_decide_eq_true rfl⟩, true)] else [(⟨46, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)])) else (if i.val < 330 then (if i.val < 329 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else [(⟨46, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)]) else (if i.val < 331 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else (if i.val < 332 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨46, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 342 then (if i.val < 337 then (if i.val < 335 then (if i.val < 334 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true), (⟨71, of_decide_eq_true rfl⟩, true)] else [(⟨46, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true), (⟨28, of_decide_eq_true rfl⟩, true)]) else (if i.val < 336 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else [(⟨46, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)])) else (if i.val < 339 then (if i.val < 338 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else [(⟨47, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)]) else (if i.val < 340 then [(⟨47, of_decide_eq_true rfl⟩, false), (⟨31, of_decide_eq_true rfl⟩, true)] else (if i.val < 341 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true), (⟨33, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true), (⟨3, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 346 then (if i.val < 344 then (if i.val < 343 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true), (⟨85, of_decide_eq_true rfl⟩, true)]) else (if i.val < 345 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true), (⟨86, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true), (⟨22, of_decide_eq_true rfl⟩, false)])) else (if i.val < 348 then (if i.val < 347 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)]) else (if i.val < 349 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else (if i.val < 350 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 386 then (if i.val < 368 then (if i.val < 359 then (if i.val < 355 then (if i.val < 353 then (if i.val < 352 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true), (⟨107, of_decide_eq_true rfl⟩, false)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)]) else (if i.val < 354 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)])) else (if i.val < 357 then (if i.val < 356 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)]) else (if i.val < 358 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 363 then (if i.val < 361 then (if i.val < 360 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)]) else (if i.val < 362 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true), (⟨28, of_decide_eq_true rfl⟩, true)] else [(⟨51, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false)])) else (if i.val < 365 then (if i.val < 364 then [(⟨52, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else [(⟨52, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)]) else (if i.val < 366 then [(⟨52, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else (if i.val < 367 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)] else [(⟨53, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 377 then (if i.val < 372 then (if i.val < 370 then (if i.val < 369 then [(⟨54, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)]) else (if i.val < 371 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)])) else (if i.val < 374 then (if i.val < 373 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)]) else (if i.val < 375 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)] else (if i.val < 376 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨56, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 381 then (if i.val < 379 then (if i.val < 378 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨56, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, true)]) else (if i.val < 380 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)] else [(⟨56, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)])) else (if i.val < 383 then (if i.val < 382 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else [(⟨56, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)]) else (if i.val < 384 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false)] else (if i.val < 385 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)] else [(⟨56, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 404 then (if i.val < 395 then (if i.val < 390 then (if i.val < 388 then (if i.val < 387 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨56, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)]) else (if i.val < 389 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else [(⟨56, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)])) else (if i.val < 392 then (if i.val < 391 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨56, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)]) else (if i.val < 393 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else (if i.val < 394 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else [(⟨59, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 399 then (if i.val < 397 then (if i.val < 396 then [(⟨60, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)] else [(⟨60, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)]) else (if i.val < 398 then [(⟨60, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] else [(⟨60, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)])) else (if i.val < 401 then (if i.val < 400 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else [(⟨60, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)]) else (if i.val < 402 then [(⟨60, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else (if i.val < 403 then [(⟨60, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 413 then (if i.val < 408 then (if i.val < 406 then (if i.val < 405 then [(⟨60, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)] else [(⟨61, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]) else (if i.val < 407 then [(⟨61, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)] else [(⟨61, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)])) else (if i.val < 410 then (if i.val < 409 then [(⟨62, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else [(⟨62, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)]) else (if i.val < 411 then [(⟨63, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else (if i.val < 412 then [(⟨63, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨64, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 417 then (if i.val < 415 then (if i.val < 414 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else [(⟨64, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)]) else (if i.val < 416 then [(⟨65, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)] else [(⟨3, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])) else (if i.val < 419 then (if i.val < 418 then [(⟨69, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false)]) else (if i.val < 420 then [(⟨130, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)] else (if i.val < 421 then [(⟨130, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨72, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 492 then (if i.val < 457 then (if i.val < 439 then (if i.val < 430 then (if i.val < 426 then (if i.val < 424 then (if i.val < 423 then [(⟨72, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨72, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)]) else (if i.val < 425 then [(⟨72, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)] else [(⟨72, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)])) else (if i.val < 428 then (if i.val < 427 then [(⟨72, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else [(⟨73, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)]) else (if i.val < 429 then [(⟨73, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else [(⟨73, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 434 then (if i.val < 432 then (if i.val < 431 then [(⟨73, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨74, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)]) else (if i.val < 433 then [(⟨74, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨74, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)])) else (if i.val < 436 then (if i.val < 435 then [(⟨74, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else [(⟨75, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)]) else (if i.val < 437 then [(⟨75, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else (if i.val < 438 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)] else [(⟨130, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true), (⟨86, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 448 then (if i.val < 443 then (if i.val < 441 then (if i.val < 440 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)]) else (if i.val < 442 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])) else (if i.val < 445 then (if i.val < 444 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)]) else (if i.val < 446 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true), (⟨93, of_decide_eq_true rfl⟩, true)] else (if i.val < 447 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 452 then (if i.val < 450 then (if i.val < 449 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] else [(⟨136, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)]) else (if i.val < 451 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)] else [(⟨130, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false)])) else (if i.val < 454 then (if i.val < 453 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, true)] else [(⟨78, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)]) else (if i.val < 455 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else (if i.val < 456 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)] else [(⟨78, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 474 then (if i.val < 465 then (if i.val < 461 then (if i.val < 459 then (if i.val < 458 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨78, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)]) else (if i.val < 460 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else [(⟨78, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)])) else (if i.val < 463 then (if i.val < 462 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨78, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)]) else (if i.val < 464 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)] else [(⟨78, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 469 then (if i.val < 467 then (if i.val < 466 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨78, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)]) else (if i.val < 468 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨79, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)])) else (if i.val < 471 then (if i.val < 470 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)] else [(⟨79, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]) else (if i.val < 472 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)] else (if i.val < 473 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else [(⟨79, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 483 then (if i.val < 478 then (if i.val < 476 then (if i.val < 475 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else [(⟨79, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)]) else (if i.val < 477 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨79, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)])) else (if i.val < 480 then (if i.val < 479 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)] else [(⟨79, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)]) else (if i.val < 481 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else (if i.val < 482 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨79, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 487 then (if i.val < 485 then (if i.val < 484 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true), (⟨67, of_decide_eq_true rfl⟩, false)] else [(⟨79, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)]) else (if i.val < 486 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)])) else (if i.val < 489 then (if i.val < 488 then [(⟨113, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false)] else [(⟨113, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false)]) else (if i.val < 490 then [(⟨80, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else (if i.val < 491 then [(⟨80, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)] else [(⟨80, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 527 then (if i.val < 509 then (if i.val < 500 then (if i.val < 496 then (if i.val < 494 then (if i.val < 493 then [(⟨80, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)] else [(⟨85, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true), (⟨146, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨33, of_decide_eq_true rfl⟩, true)]) else (if i.val < 495 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true), (⟨146, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨3, of_decide_eq_true rfl⟩, true)] else [(⟨85, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true), (⟨146, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨107, of_decide_eq_true rfl⟩, false)])) else (if i.val < 498 then (if i.val < 497 then [(⟨81, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)] else [(⟨82, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]) else (if i.val < 499 then [(⟨82, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else [(⟨82, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 504 then (if i.val < 502 then (if i.val < 501 then [(⟨82, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)]) else (if i.val < 503 then [(⟨82, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else [(⟨82, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)])) else (if i.val < 506 then (if i.val < 505 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)]) else (if i.val < 507 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)] else (if i.val < 508 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 518 then (if i.val < 513 then (if i.val < 511 then (if i.val < 510 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)]) else (if i.val < 512 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)])) else (if i.val < 515 then (if i.val < 514 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)]) else (if i.val < 516 then [(⟨84, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else (if i.val < 517 then [(⟨84, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨84, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 522 then (if i.val < 520 then (if i.val < 519 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨85, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)]) else (if i.val < 521 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨85, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)])) else (if i.val < 524 then (if i.val < 523 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 525 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨77, of_decide_eq_true rfl⟩, true)] else (if i.val < 526 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] else [(⟨86, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 545 then (if i.val < 536 then (if i.val < 531 then (if i.val < 529 then (if i.val < 528 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)] else [(⟨86, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)]) else (if i.val < 530 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else [(⟨86, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)])) else (if i.val < 533 then (if i.val < 532 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)] else [(⟨88, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)]) else (if i.val < 534 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 535 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨89, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 540 then (if i.val < 538 then (if i.val < 537 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)]) else (if i.val < 539 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)])) else (if i.val < 542 then (if i.val < 541 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)]) else (if i.val < 543 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)] else (if i.val < 544 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 554 then (if i.val < 549 then (if i.val < 547 then (if i.val < 546 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)]) else (if i.val < 548 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])) else (if i.val < 551 then (if i.val < 550 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)]) else (if i.val < 552 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else (if i.val < 553 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)] else [(⟨91, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 558 then (if i.val < 556 then (if i.val < 555 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨91, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)]) else (if i.val < 557 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)])) else (if i.val < 560 then (if i.val < 559 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨91, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)]) else (if i.val < 561 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else (if i.val < 562 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)])))))))))) else (if i.val < 844 then (if i.val < 703 then (if i.val < 633 then (if i.val < 598 then (if i.val < 580 then (if i.val < 571 then (if i.val < 567 then (if i.val < 565 then (if i.val < 564 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)]) else (if i.val < 566 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)])) else (if i.val < 569 then (if i.val < 568 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false)] else [(⟨143, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false)]) else (if i.val < 570 then [(⟨110, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else [(⟨92, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 575 then (if i.val < 573 then (if i.val < 572 then [(⟨92, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨92, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, true)]) else (if i.val < 574 then [(⟨92, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨92, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)])) else (if i.val < 577 then (if i.val < 576 then [(⟨92, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)] else [(⟨92, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)]) else (if i.val < 578 then [(⟨92, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else (if i.val < 579 then [(⟨92, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)] else [(⟨92, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 589 then (if i.val < 584 then (if i.val < 582 then (if i.val < 581 then [(⟨92, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true), (⟨116, of_decide_eq_true rfl⟩, true)]) else (if i.val < 583 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨113, of_decide_eq_true rfl⟩, true), (⟨33, of_decide_eq_true rfl⟩, true)])) else (if i.val < 586 then (if i.val < 585 then [(⟨129, of_decide_eq_true rfl⟩, true), (⟨11, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true), (⟨25, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, true), (⟨11, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true), (⟨56, of_decide_eq_true rfl⟩, true)]) else (if i.val < 587 then [(⟨129, of_decide_eq_true rfl⟩, true), (⟨11, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true), (⟨86, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else (if i.val < 588 then [(⟨129, of_decide_eq_true rfl⟩, true), (⟨11, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true), (⟨86, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, true), (⟨11, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true), (⟨98, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 593 then (if i.val < 591 then (if i.val < 590 then [(⟨129, of_decide_eq_true rfl⟩, true), (⟨11, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true), (⟨98, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨113, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 592 then [(⟨94, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else [(⟨95, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)])) else (if i.val < 595 then (if i.val < 594 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨95, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)]) else (if i.val < 596 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else (if i.val < 597 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)] else [(⟨146, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 615 then (if i.val < 606 then (if i.val < 602 then (if i.val < 600 then (if i.val < 599 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)] else [(⟨96, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)]) else (if i.val < 601 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨96, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)])) else (if i.val < 604 then (if i.val < 603 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨96, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)]) else (if i.val < 605 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else [(⟨96, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 610 then (if i.val < 608 then (if i.val < 607 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨96, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)]) else (if i.val < 609 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, true)] else [(⟨96, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])) else (if i.val < 612 then (if i.val < 611 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]) else (if i.val < 613 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else (if i.val < 614 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 624 then (if i.val < 619 then (if i.val < 617 then (if i.val < 616 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]) else (if i.val < 618 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)])) else (if i.val < 621 then (if i.val < 620 then [(⟨98, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)] else [(⟨98, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)]) else (if i.val < 622 then [(⟨98, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)] else (if i.val < 623 then [(⟨98, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)] else [(⟨98, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true), (⟨138, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 628 then (if i.val < 626 then (if i.val < 625 then [(⟨98, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true), (⟨138, of_decide_eq_true rfl⟩, true)] else [(⟨99, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)]) else (if i.val < 627 then [(⟨99, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨99, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)])) else (if i.val < 630 then (if i.val < 629 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)]) else (if i.val < 631 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 632 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true), (⟨61, of_decide_eq_true rfl⟩, false)]))))))) else (if i.val < 668 then (if i.val < 650 then (if i.val < 641 then (if i.val < 637 then (if i.val < 635 then (if i.val < 634 then [(⟨26, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)]) else (if i.val < 636 then [(⟨102, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨103, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)])) else (if i.val < 639 then (if i.val < 638 then [(⟨103, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] else [(⟨104, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)]) else (if i.val < 640 then [(⟨104, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false)] else [(⟨104, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 645 then (if i.val < 643 then (if i.val < 642 then [(⟨105, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)] else [(⟨105, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)]) else (if i.val < 644 then [(⟨105, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)])) else (if i.val < 647 then (if i.val < 646 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)]) else (if i.val < 648 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else (if i.val < 649 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 659 then (if i.val < 654 then (if i.val < 652 then (if i.val < 651 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)]) else (if i.val < 653 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)])) else (if i.val < 656 then (if i.val < 655 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)]) else (if i.val < 657 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else (if i.val < 658 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 663 then (if i.val < 661 then (if i.val < 660 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)]) else (if i.val < 662 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)] else [(⟨107, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)])) else (if i.val < 665 then (if i.val < 664 then [(⟨107, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨107, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)]) else (if i.val < 666 then [(⟨107, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else (if i.val < 667 then [(⟨107, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true), (⟨3, of_decide_eq_true rfl⟩, false)] else [(⟨107, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true), (⟨126, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 685 then (if i.val < 676 then (if i.val < 672 then (if i.val < 670 then (if i.val < 669 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨108, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)]) else (if i.val < 671 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)] else [(⟨108, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)])) else (if i.val < 674 then (if i.val < 673 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else [(⟨108, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)]) else (if i.val < 675 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨108, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨29, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 680 then (if i.val < 678 then (if i.val < 677 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨69, of_decide_eq_true rfl⟩, false)] else [(⟨108, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨61, of_decide_eq_true rfl⟩, false)]) else (if i.val < 679 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨3, of_decide_eq_true rfl⟩, false)] else [(⟨108, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨93, of_decide_eq_true rfl⟩, true)])) else (if i.val < 682 then (if i.val < 681 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨108, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 683 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)] else (if i.val < 684 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 694 then (if i.val < 689 then (if i.val < 687 then (if i.val < 686 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)] else [(⟨108, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)]) else (if i.val < 688 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨108, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)])) else (if i.val < 691 then (if i.val < 690 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨108, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 692 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else (if i.val < 693 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 698 then (if i.val < 696 then (if i.val < 695 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)]) else (if i.val < 697 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)])) else (if i.val < 700 then (if i.val < 699 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)]) else (if i.val < 701 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)] else (if i.val < 702 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 773 then (if i.val < 738 then (if i.val < 720 then (if i.val < 711 then (if i.val < 707 then (if i.val < 705 then (if i.val < 704 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)]) else (if i.val < 706 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true), (⟨16, of_decide_eq_true rfl⟩, true)] else [(⟨113, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)])) else (if i.val < 709 then (if i.val < 708 then [(⟨113, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨113, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)]) else (if i.val < 710 then [(⟨113, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨113, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 715 then (if i.val < 713 then (if i.val < 712 then [(⟨113, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else [(⟨113, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)]) else (if i.val < 714 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨113, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)])) else (if i.val < 717 then (if i.val < 716 then [(⟨113, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)] else [(⟨113, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 718 then [(⟨113, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else (if i.val < 719 then [(⟨114, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨114, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 729 then (if i.val < 724 then (if i.val < 722 then (if i.val < 721 then [(⟨114, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)]) else (if i.val < 723 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true), (⟨71, of_decide_eq_true rfl⟩, true)] else [(⟨116, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])) else (if i.val < 726 then (if i.val < 725 then [(⟨116, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false)] else [(⟨116, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)]) else (if i.val < 727 then [(⟨116, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else (if i.val < 728 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else [(⟨117, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 733 then (if i.val < 731 then (if i.val < 730 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)] else [(⟨117, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)]) else (if i.val < 732 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] else [(⟨117, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)])) else (if i.val < 735 then (if i.val < 734 then [(⟨130, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false)] else [(⟨130, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false)]) else (if i.val < 736 then [(⟨130, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, false)] else (if i.val < 737 then [(⟨130, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false)] else [(⟨130, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 755 then (if i.val < 746 then (if i.val < 742 then (if i.val < 740 then (if i.val < 739 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else [(⟨117, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)]) else (if i.val < 741 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else [(⟨118, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)])) else (if i.val < 744 then (if i.val < 743 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)] else [(⟨119, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)]) else (if i.val < 745 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)] else [(⟨120, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 750 then (if i.val < 748 then (if i.val < 747 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)] else [(⟨120, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)]) else (if i.val < 749 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else [(⟨120, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)])) else (if i.val < 752 then (if i.val < 751 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] else [(⟨124, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 753 then [(⟨124, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else (if i.val < 754 then [(⟨124, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true), (⟨98, of_decide_eq_true rfl⟩, true)] else [(⟨124, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 764 then (if i.val < 759 then (if i.val < 757 then (if i.val < 756 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] else [(⟨121, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)]) else (if i.val < 758 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)] else [(⟨121, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)])) else (if i.val < 761 then (if i.val < 760 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else [(⟨121, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)]) else (if i.val < 762 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else (if i.val < 763 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)] else [(⟨122, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true), (⟨136, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 768 then (if i.val < 766 then (if i.val < 765 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true), (⟨135, of_decide_eq_true rfl⟩, true)] else [(⟨122, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 767 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)] else [(⟨123, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)])) else (if i.val < 770 then (if i.val < 769 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)] else [(⟨123, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, true)]) else (if i.val < 771 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 772 then [(⟨124, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨125, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 808 then (if i.val < 790 then (if i.val < 781 then (if i.val < 777 then (if i.val < 775 then (if i.val < 774 then [(⟨125, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else [(⟨125, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)]) else (if i.val < 776 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)])) else (if i.val < 779 then (if i.val < 778 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true)]) else (if i.val < 780 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 785 then (if i.val < 783 then (if i.val < 782 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)]) else (if i.val < 784 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)])) else (if i.val < 787 then (if i.val < 786 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, true)]) else (if i.val < 788 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else (if i.val < 789 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 799 then (if i.val < 794 then (if i.val < 792 then (if i.val < 791 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)]) else (if i.val < 793 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)])) else (if i.val < 796 then (if i.val < 795 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)]) else (if i.val < 797 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)] else (if i.val < 798 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 803 then (if i.val < 801 then (if i.val < 800 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)]) else (if i.val < 802 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true), (⟨49, of_decide_eq_true rfl⟩, true)])) else (if i.val < 805 then (if i.val < 804 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)]) else (if i.val < 806 then [(⟨127, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)] else (if i.val < 807 then [(⟨127, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else [(⟨127, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 826 then (if i.val < 817 then (if i.val < 812 then (if i.val < 810 then (if i.val < 809 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)]) else (if i.val < 811 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)])) else (if i.val < 814 then (if i.val < 813 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)]) else (if i.val < 815 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else (if i.val < 816 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 821 then (if i.val < 819 then (if i.val < 818 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)]) else (if i.val < 820 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)])) else (if i.val < 823 then (if i.val < 822 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]) else (if i.val < 824 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)] else (if i.val < 825 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 835 then (if i.val < 830 then (if i.val < 828 then (if i.val < 827 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)]) else (if i.val < 829 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, false)])) else (if i.val < 832 then (if i.val < 831 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨130, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)]) else (if i.val < 833 then [(⟨130, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)] else (if i.val < 834 then [(⟨130, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨130, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 839 then (if i.val < 837 then (if i.val < 836 then [(⟨130, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨130, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)]) else (if i.val < 838 then [(⟨130, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)])) else (if i.val < 841 then (if i.val < 840 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 842 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else (if i.val < 843 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)]))))))))) else (if i.val < 985 then (if i.val < 914 then (if i.val < 879 then (if i.val < 861 then (if i.val < 852 then (if i.val < 848 then (if i.val < 846 then (if i.val < 845 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, true)]) else (if i.val < 847 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)])) else (if i.val < 850 then (if i.val < 849 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)]) else (if i.val < 851 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 856 then (if i.val < 854 then (if i.val < 853 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨136, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)]) else (if i.val < 855 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨136, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)])) else (if i.val < 858 then (if i.val < 857 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)] else [(⟨138, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true), (⟨25, of_decide_eq_true rfl⟩, true)]) else (if i.val < 859 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true), (⟨56, of_decide_eq_true rfl⟩, true)] else (if i.val < 860 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] else [(⟨138, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 870 then (if i.val < 865 then (if i.val < 863 then (if i.val < 862 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else [(⟨138, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]) else (if i.val < 864 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨138, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)])) else (if i.val < 867 then (if i.val < 866 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)] else [(⟨138, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)]) else (if i.val < 868 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else (if i.val < 869 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)] else [(⟨138, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 874 then (if i.val < 872 then (if i.val < 871 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨138, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)]) else (if i.val < 873 then [(⟨139, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨140, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)])) else (if i.val < 876 then (if i.val < 875 then [(⟨140, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else [(⟨140, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)]) else (if i.val < 877 then [(⟨140, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)] else (if i.val < 878 then [(⟨140, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨141, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 896 then (if i.val < 887 then (if i.val < 883 then (if i.val < 881 then (if i.val < 880 then [(⟨142, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else [(⟨143, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)]) else (if i.val < 882 then [(⟨143, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] else [(⟨143, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)])) else (if i.val < 885 then (if i.val < 884 then [(⟨143, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)]) else (if i.val < 886 then [(⟨145, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 891 then (if i.val < 889 then (if i.val < 888 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]) else (if i.val < 890 then [(⟨146, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨146, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)])) else (if i.val < 893 then (if i.val < 892 then [(⟨146, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)] else [(⟨82, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)]) else (if i.val < 894 then [(⟨146, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else (if i.val < 895 then [(⟨146, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨146, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 905 then (if i.val < 900 then (if i.val < 898 then (if i.val < 897 then [(⟨146, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] else [(⟨146, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)]) else (if i.val < 899 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)])) else (if i.val < 902 then (if i.val < 901 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, false)]) else (if i.val < 903 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, true)] else (if i.val < 904 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 909 then (if i.val < 907 then (if i.val < 906 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)]) else (if i.val < 908 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)])) else (if i.val < 911 then (if i.val < 910 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)]) else (if i.val < 912 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else (if i.val < 913 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, false)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 949 then (if i.val < 931 then (if i.val < 922 then (if i.val < 918 then (if i.val < 916 then (if i.val < 915 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, false)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)]) else (if i.val < 917 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)])) else (if i.val < 920 then (if i.val < 919 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)]) else (if i.val < 921 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 926 then (if i.val < 924 then (if i.val < 923 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, false)]) else (if i.val < 925 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨31, of_decide_eq_true rfl⟩, true)])) else (if i.val < 928 then (if i.val < 927 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true)]) else (if i.val < 929 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)] else (if i.val < 930 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 940 then (if i.val < 935 then (if i.val < 933 then (if i.val < 932 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)]) else (if i.val < 934 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)])) else (if i.val < 937 then (if i.val < 936 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)]) else (if i.val < 938 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else (if i.val < 939 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 944 then (if i.val < 942 then (if i.val < 941 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)]) else (if i.val < 943 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)])) else (if i.val < 946 then (if i.val < 945 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)]) else (if i.val < 947 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else (if i.val < 948 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 967 then (if i.val < 958 then (if i.val < 953 then (if i.val < 951 then (if i.val < 950 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)]) else (if i.val < 952 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)])) else (if i.val < 955 then (if i.val < 954 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)]) else (if i.val < 956 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)] else (if i.val < 957 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 962 then (if i.val < 960 then (if i.val < 959 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false)]) else (if i.val < 961 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)])) else (if i.val < 964 then (if i.val < 963 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)]) else (if i.val < 965 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)] else (if i.val < 966 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 976 then (if i.val < 971 then (if i.val < 969 then (if i.val < 968 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)]) else (if i.val < 970 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 973 then (if i.val < 972 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)]) else (if i.val < 974 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)] else (if i.val < 975 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 980 then (if i.val < 978 then (if i.val < 977 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)]) else (if i.val < 979 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)])) else (if i.val < 982 then (if i.val < 981 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)]) else (if i.val < 983 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else (if i.val < 984 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 1055 then (if i.val < 1020 then (if i.val < 1002 then (if i.val < 993 then (if i.val < 989 then (if i.val < 987 then (if i.val < 986 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)]) else (if i.val < 988 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)])) else (if i.val < 991 then (if i.val < 990 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)]) else (if i.val < 992 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 997 then (if i.val < 995 then (if i.val < 994 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)]) else (if i.val < 996 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)])) else (if i.val < 999 then (if i.val < 998 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1000 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else (if i.val < 1001 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1011 then (if i.val < 1006 then (if i.val < 1004 then (if i.val < 1003 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1005 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1008 then (if i.val < 1007 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1009 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)] else (if i.val < 1010 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1015 then (if i.val < 1013 then (if i.val < 1012 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1014 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1017 then (if i.val < 1016 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1018 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else (if i.val < 1019 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1037 then (if i.val < 1028 then (if i.val < 1024 then (if i.val < 1022 then (if i.val < 1021 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1023 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1026 then (if i.val < 1025 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1027 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1032 then (if i.val < 1030 then (if i.val < 1029 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨60, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1031 then [(⟨111, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨113, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1034 then (if i.val < 1033 then [(⟨82, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1035 then [(⟨130, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else (if i.val < 1036 then [(⟨22, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨117, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1046 then (if i.val < 1041 then (if i.val < 1039 then (if i.val < 1038 then [(⟨39, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1040 then [(⟨143, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1043 then (if i.val < 1042 then [(⟨129, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨141, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1044 then [(⟨106, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else (if i.val < 1045 then [(⟨26, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨92, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1050 then (if i.val < 1048 then (if i.val < 1047 then [(⟨25, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨99, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1049 then [(⟨27, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨98, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1052 then (if i.val < 1051 then [(⟨86, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨87, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1053 then [(⟨134, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else (if i.val < 1054 then [(⟨136, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨146, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 1090 then (if i.val < 1072 then (if i.val < 1063 then (if i.val < 1059 then (if i.val < 1057 then (if i.val < 1056 then [(⟨81, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨32, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1058 then [(⟨45, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨65, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1061 then (if i.val < 1060 then [(⟨112, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1062 then [(⟨88, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨118, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1067 then (if i.val < 1065 then (if i.val < 1064 then [(⟨97, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨41, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1066 then [(⟨78, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨138, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1069 then (if i.val < 1068 then [(⟨123, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1070 then [(⟨50, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else (if i.val < 1071 then [(⟨108, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1081 then (if i.val < 1076 then (if i.val < 1074 then (if i.val < 1073 then [(⟨110, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1075 then [(⟨72, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨6, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1078 then (if i.val < 1077 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨60, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1079 then [(⟨111, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else (if i.val < 1080 then [(⟨113, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨82, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1085 then (if i.val < 1083 then (if i.val < 1082 then [(⟨90, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨130, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1084 then [(⟨22, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨117, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1087 then (if i.val < 1086 then [(⟨39, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1088 then [(⟨143, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else (if i.val < 1089 then [(⟨128, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1108 then (if i.val < 1099 then (if i.val < 1094 then (if i.val < 1092 then (if i.val < 1091 then [(⟨141, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1093 then [(⟨26, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨92, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1096 then (if i.val < 1095 then [(⟨25, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨99, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1097 then [(⟨27, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else (if i.val < 1098 then [(⟨98, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨86, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1103 then (if i.val < 1101 then (if i.val < 1100 then [(⟨87, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1102 then [(⟨136, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨146, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1105 then (if i.val < 1104 then [(⟨81, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨32, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1106 then [(⟨45, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else (if i.val < 1107 then [(⟨65, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨112, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1117 then (if i.val < 1112 then (if i.val < 1110 then (if i.val < 1109 then [(⟨100, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨88, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1111 then [(⟨118, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1114 then (if i.val < 1113 then [(⟨41, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨78, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1115 then [(⟨138, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else (if i.val < 1116 then [(⟨123, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1121 then (if i.val < 1119 then (if i.val < 1118 then [(⟨50, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨108, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1120 then [(⟨24, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1123 then (if i.val < 1122 then [(⟨72, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨6, of_decide_eq_true rfl⟩, true), (⟨148, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1124 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, true)] else (if i.val < 1125 then [(⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨130, of_decide_eq_true rfl⟩, true)])))))))))))
/-- The coverage subtree at node 2; `checked2` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert2 : Certificate 149 598 1126 := (.reject ⟨1124, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked2 : Certificate.checkMask projection candidates clauses 0 4194304 cert2 = true := by
  decide +kernel
/-- The coverage subtree at node 4; `checked4` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert4 : Certificate 149 598 1126 := (.reject ⟨83, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked4 : Certificate.checkMask projection candidates clauses 4194304 549755813888 cert4 = true := by
  decide +kernel
/-- The coverage subtree at node 6; `checked6` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert6 : Certificate 149 598 1126 := (.reject ⟨84, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked6 : Certificate.checkMask projection candidates clauses 549760008192 309485009821345068724781056 cert6 = true := by
  decide +kernel
/-- The coverage subtree at node 8; `checked8` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert8 : Certificate 149 598 1126 := (.reject ⟨85, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked8 : Certificate.checkMask projection candidates clauses 309485009821345618484789248 19807040628566084398385987584 cert8 = true := by
  decide +kernel
/-- The coverage subtree at node 10; `checked10` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert10 : Certificate 149 598 1126 := (.reject ⟨86, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked10 : Certificate.checkMask projection candidates clauses 20116525638387430016870776832 158456325028528675187087900672 cert10 = true := by
  decide +kernel
/-- The coverage subtree at node 12; `checked12` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert12 : Certificate 149 598 1126 := (.reject ⟨87, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked12 : Certificate.checkMask projection candidates clauses 178572850666916105203958677504 166153499473114484112975882535043072 cert12 = true := by
  decide +kernel
/-- The coverage subtree at node 14; `checked14` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert14 : Certificate 149 598 1126 := (.reject ⟨88, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked14 : Certificate.checkMask projection candidates clauses 166153678045965151029081086493720576 11150372599265311570767859136324180752990208 cert14 = true := by
  decide +kernel
/-- The coverage subtree at node 16; `checked16` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert16 : Certificate 149 598 1126 := (.reject ⟨238, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked16 : Certificate.checkMask projection candidates clauses 11150372765418989616733010165405267246710784 2199023255552 cert16 = true := by
  decide +kernel
/-- The coverage subtree at node 18; `checked18` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert18 : Certificate 149 598 1126 := (.reject ⟨239, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked18 : Certificate.checkMask projection candidates clauses 11150372765418989616733010165407466269966336 2417851639229258349412352 cert18 = true := by
  decide +kernel
/-- The coverage subtree at node 20; `checked20` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert20 : Certificate 149 598 1126 := (.reject ⟨240, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked20 : Certificate.checkMask projection candidates clauses 11150372765418989619150861804636724619378688 1267650600228229401496703205376 cert20 = true := by
  decide +kernel
/-- The coverage subtree at node 22; `checked22` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert22 : Certificate 149 598 1126 := (.reject ⟨245, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked22 : Certificate.checkMask projection candidates clauses 11150372765420257269751090034038221322584064 1099511627776 cert22 = true := by
  decide +kernel
/-- The coverage subtree at node 24; `checked24` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert24 : Certificate 149 598 1126 := (.reject ⟨496, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked24 : Certificate.checkMask projection candidates clauses 11150372765420257269751090034039320834211840 34359738368 cert24 = true := by
  decide +kernel
/-- The coverage subtree at node 27; `checked27` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert27 : Certificate 149 598 1126 := (.reject ⟨613, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked27 : Certificate.checkMask projection candidates clauses 11150372765420257269751090034039355193950208 618970019642690137449824256 cert27 = true := by
  decide +kernel
/-- The coverage subtree at node 29; `checked29` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert29 : Certificate 149 598 1126 := (.reject ⟨727, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked29 : Certificate.checkMask projection candidates clauses 11150372765420257888721109676729492643512320 4835703278458516699086848 cert29 = true := by
  decide +kernel
/-- The coverage subtree at node 31; `checked31` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert31 : Certificate 149 598 1126 := (.reject ⟨740, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked31 : Certificate.checkMask projection candidates clauses 11150372765420257893556812955188009342337024 332306998946228968225951765070348288 cert31 = true := by
  decide +kernel
/-- The coverage subtree at node 33; `checked33` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert33 : Certificate 149 598 1126 := (.reject ⟨1125, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked33 : Certificate.checkMask projection candidates clauses 11150373097727256839785781181139774412423168 1361129467683753853853498429727073107968 cert33 = true := by
  decide +kernel
/-- The coverage subtree at node 35; `checked35` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert35 : Certificate 149 598 1126 := (.reject ⟨81, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked35 : Certificate.checkMask projection candidates clauses 11151734227194940593639634679569501485268992 40564819207303340847894502834176 cert35 = true := by
  decide +kernel
/-- The coverage subtree at node 37; `checked37` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert37 : Certificate 149 598 1126 := (.reject ⟨117, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked37 : Certificate.checkMask projection candidates clauses 11151734227235505412846938020417395987841024 2359296 cert37 = true := by
  decide +kernel
/-- The coverage subtree at node 39; `checked39` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert39 : Certificate 149 598 1126 := (.reject ⟨118, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked39 : Certificate.checkMask projection candidates clauses 11151734227235505412846938020417395989938176 4951760157141521099596759040 cert39 = true := by
  decide +kernel
/-- The coverage subtree at node 41; `checked41` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert41 : Certificate 149 598 1126 := (.reject ⟨577, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked41 : Certificate.checkMask projection candidates clauses 11151734227235510364607095161938495586435072 18446744073709813760 cert41 = true := by
  decide +kernel
/-- The coverage subtree at node 43; `checked43` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert43 : Certificate 149 598 1126 := (.reject ⟨641, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked43 : Certificate.checkMask projection candidates clauses 11151734227235510364607113608682569295986688 67371008 cert43 = true := by
  decide +kernel
/-- The coverage subtree at node 45; `checked45` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert45 : Certificate 149 598 1126 := (.reject ⟨141, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked45 : Certificate.checkMask projection candidates clauses 11151734227235510364607113608682569363095552 81129638414606681695789005406208 cert45 = true := by
  decide +kernel
/-- The coverage subtree at node 47; `checked47` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert47 : Certificate 149 598 1126 := (.reject ⟨242, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked47 : Certificate.checkMask projection candidates clauses 11151734227316640003021720290378358368239616 263168 cert47 = true := by
  decide +kernel
/-- The coverage subtree at node 49; `checked49` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert49 : Certificate 149 598 1126 := (.reject ⟨645, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked49 : Certificate.checkMask projection candidates clauses 11151734227316640003021720290378358368240640 5070602400912917605986813083648 cert49 = true := by
  decide +kernel
/-- The coverage subtree at node 51; `checked51` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert51 : Certificate 149 598 1126 := (.reject ⟨646, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked51 : Certificate.checkMask projection candidates clauses 11151734227321710605422633207984345181062144 5192296858534827628530496329482240 cert51 = true := by
  decide +kernel
/-- The coverage subtree at node 53; `checked53` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert53 : Certificate 149 598 1126 := (.reject ⟨660, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked53 : Certificate.checkMask projection candidates clauses 11151734232514007463957460836514841510282240 38685626227668133590859776 cert53 = true := by
  decide +kernel
/-- The coverage subtree at node 55; `checked55` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert55 : Certificate 149 598 1126 := (.reject ⟨518, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked55 : Certificate.checkMask projection candidates clauses 11151734232514007502643087064182975100879872 1074003968 cert55 = true := by
  decide +kernel
/-- The coverage subtree at node 57; `checked57` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert57 : Certificate 149 598 1126 := (.reject ⟨831, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked57 : Certificate.checkMask projection candidates clauses 11151734232514007502643087064182976174621696 1208925819614629174968320 cert57 = true := by
  decide +kernel
/-- The coverage subtree at node 59; `checked59` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert59 : Certificate 149 598 1126 := (.reject ⟨490, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked59 : Certificate.checkMask projection candidates clauses 11151734232514007503852012883797605349327872 786432 cert59 = true := by
  decide +kernel
/-- The coverage subtree at node 61; `checked61` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert61 : Certificate 149 598 1126 := (.reject ⟨491, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked61 : Certificate.checkMask projection candidates clauses 11151734232514007503852012883797605349852160 696898287454081973172991196020261297324032 cert61 = true := by
  decide +kernel
/-- The coverage subtree at node 63; `checked63` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert63 : Certificate 149 598 1126 := (.reject ⟨492, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked63 : Certificate.checkMask projection candidates clauses 11848632519968089477025004079817866646914048 44601490397061246283071436545296723012222976 cert63 = true := by
  decide +kernel
/-- The coverage subtree at node 65; `checked65` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert65 : Certificate 149 598 1126 := (.reject ⟨832, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked65 : Certificate.checkMask projection candidates clauses 56450122917029335760096440625114589658874880 2658455991569831745807614120560951296 cert65 = true := by
  decide +kernel
/-- The coverage subtree at node 67; `checked67` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert67 : Certificate 149 598 1126 := (.reject ⟨759, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked67 : Certificate.checkMask projection candidates clauses 56450125575485327329928186432728710219564032 340282366920938463463374607431768473600 cert67 = true := by
  decide +kernel
/-- The coverage subtree at node 69; `checked69` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert69 : Certificate 149 598 1126 := (.reject ⟨143, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked69 : Certificate.checkMask projection candidates clauses 56450465857852248268391649807336141987775488 36893488147419365376 cert69 = true := by
  decide +kernel
/-- The coverage subtree at node 71; `checked71` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert71 : Certificate 149 598 1126 := (.reject ⟨415, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked71 : Certificate.checkMask projection candidates clauses 56450465857852248268391686700824289406878720 2787593149816327892691964784081045188509696 cert71 = true := by
  decide +kernel
/-- The coverage subtree at node 73; `checked73` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert73 : Certificate 149 598 1126 := (.reject ⟨635, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked73 : Certificate.checkMask projection candidates clauses 59238059007668576161083651484905334595126272 680564733841876926926749214863536685056 cert73 = true := by
  decide +kernel
/-- The coverage subtree at node 75; `checked75` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert75 : Certificate 149 598 1126 := (.reject ⟨414, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked75 : Certificate.checkMask projection candidates clauses 59238739572402418038010578234120198131549184 9223372036855037952 cert75 = true := by
  decide +kernel
/-- The coverage subtree at node 77; `checked77` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert77 : Certificate 149 598 1126 := (.reject ⟨822, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked77 : Certificate.checkMask projection candidates clauses 59238739572402418038010587457492234986324992 8796093284352 cert77 = true := by
  decide +kernel
/-- The coverage subtree at node 79; `checked79` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert79 : Certificate 149 598 1126 := (.reject ⟨824, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked79 : Certificate.checkMask projection candidates clauses 59238739572402418038010587457501031079347200 170141183460469231731687303715884367872 cert79 = true := by
  decide +kernel
/-- The coverage subtree at node 95; `checked95` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert95 : Certificate 149 598 1126 := (.reject ⟨44, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked95 : Certificate.checkMask projection candidates clauses 59238909713585878507242319144804746963452928 95705713852433531155915436361129396304 cert95 = true := by
  decide +kernel
/-- The coverage subtree at node 102; `checked102` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert102 : Certificate 149 598 1126 := (.reject ⟨1057, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked102 : Certificate.checkMask projection candidates clauses 59238909714883952721876026051937371045757952 178754506437036851348606858524109270977620560 cert102 = true := by
  decide +kernel
/-- The coverage subtree at node 104; `checked104` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert104 : Certificate 149 598 1126 := (.reject ⟨102, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked104 : Certificate.checkMask projection candidates clauses 237644871303128937854161772233124263093601280 348544848791866216321259916874968606190160 cert104 = true := by
  decide +kernel
/-- The coverage subtree at node 106; `checked106` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert106 : Certificate 149 598 1126 := (.reject ⟨1105, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked106 : Certificate.checkMask projection candidates clauses 237644871303128937854161919807076852770014208 357160468025281836480892604705296163025463888 cert106 = true := by
  decide +kernel
/-- The coverage subtree at node 127; `checked127` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert127 : Certificate 149 598 1126 := (.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨134, of_decide_eq_true rfl⟩
(.split ⟨101, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨583, of_decide_eq_true rfl⟩)
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨23, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨114, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨135, of_decide_eq_true rfl⟩
(.reject ⟨725, of_decide_eq_true rfl⟩)
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨58, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨844, of_decide_eq_true rfl⟩)
(.split ⟨8, of_decide_eq_true rfl⟩
(.reject ⟨845, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨846, of_decide_eq_true rfl⟩)
(.split ⟨57, of_decide_eq_true rfl⟩
(.reject ⟨368, of_decide_eq_true rfl⟩)
(.split ⟨131, of_decide_eq_true rfl⟩
(.reject ⟨848, of_decide_eq_true rfl⟩)
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨849, of_decide_eq_true rfl⟩)
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨850, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨0, of_decide_eq_true rfl⟩)
(.accept ⟨3, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨42, of_decide_eq_true rfl⟩)
(.accept ⟨45, of_decide_eq_true rfl⟩)))
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨884, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨108, of_decide_eq_true rfl⟩)
(.accept ⟨111, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨145, of_decide_eq_true rfl⟩)
(.accept ⟨148, of_decide_eq_true rfl⟩)))))
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨6, of_decide_eq_true rfl⟩)
(.accept ⟨8, of_decide_eq_true rfl⟩))
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨884, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨114, of_decide_eq_true rfl⟩)
(.accept ⟨116, of_decide_eq_true rfl⟩))))
(.reject ⟨174, of_decide_eq_true rfl⟩))
(.reject ⟨173, of_decide_eq_true rfl⟩)))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.reject ⟨851, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨843, of_decide_eq_true rfl⟩))
(.reject ⟨567, of_decide_eq_true rfl⟩))))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨13, of_decide_eq_true rfl⟩)
(.accept ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨48, of_decide_eq_true rfl⟩)
(.accept ⟨51, of_decide_eq_true rfl⟩)))
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨884, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨121, of_decide_eq_true rfl⟩)
(.accept ⟨124, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨151, of_decide_eq_true rfl⟩)
(.accept ⟨154, of_decide_eq_true rfl⟩)))))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.accept ⟨19, of_decide_eq_true rfl⟩)
(.accept ⟨127, of_decide_eq_true rfl⟩))
(.reject ⟨174, of_decide_eq_true rfl⟩))
(.reject ⟨173, of_decide_eq_true rfl⟩)))
(.reject ⟨724, of_decide_eq_true rfl⟩))
(.reject ⟨362, of_decide_eq_true rfl⟩)))
(.reject ⟨636, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨722, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨22, of_decide_eq_true rfl⟩)
(.accept ⟨26, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨30, of_decide_eq_true rfl⟩)
(.accept ⟨34, of_decide_eq_true rfl⟩)))
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨54, of_decide_eq_true rfl⟩)
(.accept ⟨58, of_decide_eq_true rfl⟩))
(.reject ⟨637, of_decide_eq_true rfl⟩)))
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨884, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨130, of_decide_eq_true rfl⟩)
(.accept ⟨133, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨136, of_decide_eq_true rfl⟩)
(.accept ⟨139, of_decide_eq_true rfl⟩)))
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨157, of_decide_eq_true rfl⟩)
(.accept ⟨160, of_decide_eq_true rfl⟩))
(.reject ⟨637, of_decide_eq_true rfl⟩)))))
(.reject ⟨724, of_decide_eq_true rfl⟩)))
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.reject ⟨175, of_decide_eq_true rfl⟩)))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨718, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨719, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨144, of_decide_eq_true rfl⟩
(.accept ⟨62, of_decide_eq_true rfl⟩)
(.reject ⟨835, of_decide_eq_true rfl⟩)))
(.reject ⟨720, of_decide_eq_true rfl⟩))
(.reject ⟨637, of_decide_eq_true rfl⟩)))
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.reject ⟨175, of_decide_eq_true rfl⟩)))
(.reject ⟨107, of_decide_eq_true rfl⟩)))
(.reject ⟨339, of_decide_eq_true rfl⟩))
(.reject ⟨183, of_decide_eq_true rfl⟩))
(.reject ⟨111, of_decide_eq_true rfl⟩))
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨408, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨409, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨636, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨719, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨66, of_decide_eq_true rfl⟩)
(.accept ⟨68, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨77, of_decide_eq_true rfl⟩)
(.accept ⟨79, of_decide_eq_true rfl⟩)))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨339, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨70, of_decide_eq_true rfl⟩)
(.accept ⟨81, of_decide_eq_true rfl⟩))))
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨434, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨88, of_decide_eq_true rfl⟩)
(.accept ⟨90, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨339, of_decide_eq_true rfl⟩)
(.accept ⟨92, of_decide_eq_true rfl⟩)))))
(.reject ⟨835, of_decide_eq_true rfl⟩)))
(.reject ⟨720, of_decide_eq_true rfl⟩)))
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.reject ⟨175, of_decide_eq_true rfl⟩))))))
(.reject ⟨132, of_decide_eq_true rfl⟩))
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨91, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨131, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨509, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨510, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨511, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨722, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.accept ⟨36, of_decide_eq_true rfl⟩)
(.accept ⟨141, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩)))
(.reject ⟨409, of_decide_eq_true rfl⟩))
(.reject ⟨719, of_decide_eq_true rfl⟩))))
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.reject ⟨175, of_decide_eq_true rfl⟩)))
(.reject ⟨508, of_decide_eq_true rfl⟩))
(.reject ⟨339, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))))
(.reject ⟨90, of_decide_eq_true rfl⟩))))
(.reject ⟨436, of_decide_eq_true rfl⟩))
(.reject ⟨711, of_decide_eq_true rfl⟩))
(.reject ⟨330, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨23, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨106, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨583, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.accept ⟨98, of_decide_eq_true rfl⟩)
(.reject ⟨333, of_decide_eq_true rfl⟩))
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.accept ⟨102, of_decide_eq_true rfl⟩)
(.accept ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩)))
(.reject ⟨718, of_decide_eq_true rfl⟩)))
(.reject ⟨715, of_decide_eq_true rfl⟩))
(.reject ⟨435, of_decide_eq_true rfl⟩))
(.reject ⟨173, of_decide_eq_true rfl⟩))
(.reject ⟨123, of_decide_eq_true rfl⟩))
(.reject ⟨109, of_decide_eq_true rfl⟩)))
(.split ⟨114, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨884, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨583, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨135, of_decide_eq_true rfl⟩
(.reject ⟨725, of_decide_eq_true rfl⟩)
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨58, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨844, of_decide_eq_true rfl⟩)
(.split ⟨8, of_decide_eq_true rfl⟩
(.reject ⟨845, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨846, of_decide_eq_true rfl⟩)
(.split ⟨57, of_decide_eq_true rfl⟩
(.reject ⟨368, of_decide_eq_true rfl⟩)
(.split ⟨131, of_decide_eq_true rfl⟩
(.reject ⟨848, of_decide_eq_true rfl⟩)
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨849, of_decide_eq_true rfl⟩)
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨850, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨163, of_decide_eq_true rfl⟩)
(.accept ⟨166, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨188, of_decide_eq_true rfl⟩)
(.accept ⟨191, of_decide_eq_true rfl⟩)))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.accept ⟨169, of_decide_eq_true rfl⟩)
(.reject ⟨174, of_decide_eq_true rfl⟩))
(.reject ⟨173, of_decide_eq_true rfl⟩)))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.reject ⟨851, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨843, of_decide_eq_true rfl⟩))
(.reject ⟨567, of_decide_eq_true rfl⟩))))
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨173, of_decide_eq_true rfl⟩)
(.accept ⟨176, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨194, of_decide_eq_true rfl⟩)
(.accept ⟨197, of_decide_eq_true rfl⟩)))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.accept ⟨179, of_decide_eq_true rfl⟩)
(.reject ⟨174, of_decide_eq_true rfl⟩))
(.reject ⟨173, of_decide_eq_true rfl⟩)))
(.reject ⟨724, of_decide_eq_true rfl⟩)))
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨722, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨182, of_decide_eq_true rfl⟩)
(.accept ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨200, of_decide_eq_true rfl⟩)
(.accept ⟨203, of_decide_eq_true rfl⟩)))
(.reject ⟨724, of_decide_eq_true rfl⟩)))
(.reject ⟨175, of_decide_eq_true rfl⟩))))
(.reject ⟨436, of_decide_eq_true rfl⟩))
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.split ⟨71, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.reject ⟨725, of_decide_eq_true rfl⟩)
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨58, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨844, of_decide_eq_true rfl⟩)
(.split ⟨8, of_decide_eq_true rfl⟩
(.reject ⟨845, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨846, of_decide_eq_true rfl⟩)
(.split ⟨57, of_decide_eq_true rfl⟩
(.reject ⟨368, of_decide_eq_true rfl⟩)
(.split ⟨131, of_decide_eq_true rfl⟩
(.reject ⟨848, of_decide_eq_true rfl⟩)
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨849, of_decide_eq_true rfl⟩)
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨850, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨206, of_decide_eq_true rfl⟩)
(.accept ⟨209, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨212, of_decide_eq_true rfl⟩)
(.reject ⟨173, of_decide_eq_true rfl⟩)))
(.reject ⟨435, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨240, of_decide_eq_true rfl⟩)
(.accept ⟨243, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨246, of_decide_eq_true rfl⟩)
(.accept ⟨249, of_decide_eq_true rfl⟩)))
(.reject ⟨174, of_decide_eq_true rfl⟩)))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.reject ⟨851, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨843, of_decide_eq_true rfl⟩))
(.reject ⟨567, of_decide_eq_true rfl⟩)))
(.reject ⟨722, of_decide_eq_true rfl⟩)))
(.reject ⟨333, of_decide_eq_true rfl⟩))
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.accept ⟨216, of_decide_eq_true rfl⟩)
(.accept ⟨218, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.accept ⟨231, of_decide_eq_true rfl⟩)
(.accept ⟨233, of_decide_eq_true rfl⟩)))
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.accept ⟨222, of_decide_eq_true rfl⟩)
(.accept ⟨237, of_decide_eq_true rfl⟩))
(.reject ⟨327, of_decide_eq_true rfl⟩)))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.accept ⟨225, of_decide_eq_true rfl⟩)
(.accept ⟨227, of_decide_eq_true rfl⟩))
(.reject ⟨175, of_decide_eq_true rfl⟩))
(.reject ⟨173, of_decide_eq_true rfl⟩)))
(.reject ⟨435, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨252, of_decide_eq_true rfl⟩)
(.accept ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨258, of_decide_eq_true rfl⟩)
(.accept ⟨261, of_decide_eq_true rfl⟩)))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨264, of_decide_eq_true rfl⟩)
(.accept ⟨267, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨270, of_decide_eq_true rfl⟩)
(.accept ⟨273, of_decide_eq_true rfl⟩))))
(.reject ⟨328, of_decide_eq_true rfl⟩))
(.reject ⟨174, of_decide_eq_true rfl⟩)))
(.reject ⟨724, of_decide_eq_true rfl⟩)))))
(.reject ⟨835, of_decide_eq_true rfl⟩)))
(.reject ⟨132, of_decide_eq_true rfl⟩))
(.reject ⟨504, of_decide_eq_true rfl⟩))
(.reject ⟨338, of_decide_eq_true rfl⟩))
(.reject ⟨183, of_decide_eq_true rfl⟩))
(.reject ⟨140, of_decide_eq_true rfl⟩))
(.reject ⟨120, of_decide_eq_true rfl⟩))
(.reject ⟨111, of_decide_eq_true rfl⟩))
(.reject ⟨110, of_decide_eq_true rfl⟩)))
(.reject ⟨644, of_decide_eq_true rfl⟩))
(.reject ⟨241, of_decide_eq_true rfl⟩))
(.reject ⟨68, of_decide_eq_true rfl⟩))
(.reject ⟨35, of_decide_eq_true rfl⟩))
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨65, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨66, of_decide_eq_true rfl⟩)
(.split ⟨144, of_decide_eq_true rfl⟩
(.reject ⟨105, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨23, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨583, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨114, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨135, of_decide_eq_true rfl⟩
(.reject ⟨725, of_decide_eq_true rfl⟩)
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨58, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨844, of_decide_eq_true rfl⟩)
(.split ⟨8, of_decide_eq_true rfl⟩
(.reject ⟨845, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨846, of_decide_eq_true rfl⟩)
(.split ⟨57, of_decide_eq_true rfl⟩
(.reject ⟨368, of_decide_eq_true rfl⟩)
(.split ⟨131, of_decide_eq_true rfl⟩
(.reject ⟨848, of_decide_eq_true rfl⟩)
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨849, of_decide_eq_true rfl⟩)
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨850, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨276, of_decide_eq_true rfl⟩)
(.accept ⟨279, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨308, of_decide_eq_true rfl⟩)
(.accept ⟨311, of_decide_eq_true rfl⟩)))
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨394, of_decide_eq_true rfl⟩)
(.accept ⟨397, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨418, of_decide_eq_true rfl⟩)
(.accept ⟨421, of_decide_eq_true rfl⟩))))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.reject ⟨851, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨843, of_decide_eq_true rfl⟩))
(.reject ⟨567, of_decide_eq_true rfl⟩))))
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨282, of_decide_eq_true rfl⟩)
(.accept ⟨285, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨314, of_decide_eq_true rfl⟩)
(.accept ⟨317, of_decide_eq_true rfl⟩)))
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨400, of_decide_eq_true rfl⟩)
(.accept ⟨403, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨424, of_decide_eq_true rfl⟩)
(.accept ⟨427, of_decide_eq_true rfl⟩))))
(.reject ⟨724, of_decide_eq_true rfl⟩)))
(.reject ⟨636, of_decide_eq_true rfl⟩))
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨722, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨288, of_decide_eq_true rfl⟩)
(.accept ⟨292, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨296, of_decide_eq_true rfl⟩)
(.accept ⟨300, of_decide_eq_true rfl⟩)))
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨406, of_decide_eq_true rfl⟩)
(.accept ⟨409, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨412, of_decide_eq_true rfl⟩)
(.accept ⟨415, of_decide_eq_true rfl⟩))))
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨320, of_decide_eq_true rfl⟩)
(.accept ⟨324, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨430, of_decide_eq_true rfl⟩)
(.accept ⟨433, of_decide_eq_true rfl⟩)))
(.reject ⟨637, of_decide_eq_true rfl⟩)))
(.reject ⟨724, of_decide_eq_true rfl⟩))))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨718, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨719, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.accept ⟨328, of_decide_eq_true rfl⟩)
(.accept ⟨436, of_decide_eq_true rfl⟩)))
(.reject ⟨720, of_decide_eq_true rfl⟩))
(.reject ⟨637, of_decide_eq_true rfl⟩))))
(.reject ⟨107, of_decide_eq_true rfl⟩)))
(.reject ⟨429, of_decide_eq_true rfl⟩))
(.reject ⟨241, of_decide_eq_true rfl⟩))
(.reject ⟨397, of_decide_eq_true rfl⟩))
(.reject ⟨339, of_decide_eq_true rfl⟩))
(.reject ⟨183, of_decide_eq_true rfl⟩))
(.reject ⟨111, of_decide_eq_true rfl⟩))
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨408, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨409, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨636, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨719, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨332, of_decide_eq_true rfl⟩)
(.accept ⟨334, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨343, of_decide_eq_true rfl⟩)
(.accept ⟨345, of_decide_eq_true rfl⟩)))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨339, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨336, of_decide_eq_true rfl⟩)
(.accept ⟨347, of_decide_eq_true rfl⟩))))
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨434, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨354, of_decide_eq_true rfl⟩)
(.accept ⟨356, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨339, of_decide_eq_true rfl⟩)
(.accept ⟨358, of_decide_eq_true rfl⟩)))))
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨364, of_decide_eq_true rfl⟩)
(.accept ⟨366, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨373, of_decide_eq_true rfl⟩)
(.accept ⟨375, of_decide_eq_true rfl⟩)))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨339, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨368, of_decide_eq_true rfl⟩)
(.accept ⟨377, of_decide_eq_true rfl⟩))))
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨434, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨382, of_decide_eq_true rfl⟩)
(.accept ⟨384, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨339, of_decide_eq_true rfl⟩)
(.accept ⟨386, of_decide_eq_true rfl⟩)))))
(.reject ⟨398, of_decide_eq_true rfl⟩)))
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨439, of_decide_eq_true rfl⟩)
(.accept ⟨441, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨445, of_decide_eq_true rfl⟩)
(.accept ⟨447, of_decide_eq_true rfl⟩)))
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨451, of_decide_eq_true rfl⟩)
(.accept ⟨453, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨457, of_decide_eq_true rfl⟩)
(.accept ⟨459, of_decide_eq_true rfl⟩)))
(.reject ⟨398, of_decide_eq_true rfl⟩)))
(.reject ⟨431, of_decide_eq_true rfl⟩))
(.reject ⟨338, of_decide_eq_true rfl⟩)))
(.reject ⟨644, of_decide_eq_true rfl⟩))
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨241, of_decide_eq_true rfl⟩)
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨502, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨427, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨429, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨434, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨463, of_decide_eq_true rfl⟩)
(.accept ⟨465, of_decide_eq_true rfl⟩))))
(.reject ⟨338, of_decide_eq_true rfl⟩))))
(.reject ⟨398, of_decide_eq_true rfl⟩)))))
(.reject ⟨720, of_decide_eq_true rfl⟩))))))))
(.reject ⟨436, of_decide_eq_true rfl⟩))
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨711, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨114, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.reject ⟨725, of_decide_eq_true rfl⟩)
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨58, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨844, of_decide_eq_true rfl⟩)
(.split ⟨8, of_decide_eq_true rfl⟩
(.reject ⟨845, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨846, of_decide_eq_true rfl⟩)
(.split ⟨57, of_decide_eq_true rfl⟩
(.reject ⟨368, of_decide_eq_true rfl⟩)
(.split ⟨131, of_decide_eq_true rfl⟩
(.reject ⟨848, of_decide_eq_true rfl⟩)
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨849, of_decide_eq_true rfl⟩)
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨850, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨472, of_decide_eq_true rfl⟩)
(.accept ⟨475, of_decide_eq_true rfl⟩))
(.reject ⟨435, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨506, of_decide_eq_true rfl⟩)
(.accept ⟨509, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨512, of_decide_eq_true rfl⟩)
(.accept ⟨515, of_decide_eq_true rfl⟩))))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.reject ⟨851, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨843, of_decide_eq_true rfl⟩))
(.reject ⟨567, of_decide_eq_true rfl⟩)))
(.reject ⟨636, of_decide_eq_true rfl⟩))
(.reject ⟨722, of_decide_eq_true rfl⟩)))
(.reject ⟨333, of_decide_eq_true rfl⟩))
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.accept ⟨478, of_decide_eq_true rfl⟩)
(.accept ⟨480, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.accept ⟨487, of_decide_eq_true rfl⟩)
(.accept ⟨489, of_decide_eq_true rfl⟩)))
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.accept ⟨484, of_decide_eq_true rfl⟩)
(.accept ⟨494, of_decide_eq_true rfl⟩))
(.reject ⟨327, of_decide_eq_true rfl⟩)))
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨636, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨498, of_decide_eq_true rfl⟩)
(.accept ⟨502, of_decide_eq_true rfl⟩)))
(.reject ⟨335, of_decide_eq_true rfl⟩)))
(.reject ⟨435, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨518, of_decide_eq_true rfl⟩)
(.accept ⟨521, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨524, of_decide_eq_true rfl⟩)
(.accept ⟨527, of_decide_eq_true rfl⟩)))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨530, of_decide_eq_true rfl⟩)
(.accept ⟨534, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨538, of_decide_eq_true rfl⟩)
(.accept ⟨542, of_decide_eq_true rfl⟩))))
(.reject ⟨637, of_decide_eq_true rfl⟩))
(.reject ⟨328, of_decide_eq_true rfl⟩)))
(.reject ⟨724, of_decide_eq_true rfl⟩)))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨718, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨719, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨546, of_decide_eq_true rfl⟩)
(.accept ⟨550, of_decide_eq_true rfl⟩)))
(.reject ⟨720, of_decide_eq_true rfl⟩))
(.reject ⟨637, of_decide_eq_true rfl⟩))
(.reject ⟨328, of_decide_eq_true rfl⟩))))
(.reject ⟨107, of_decide_eq_true rfl⟩)))
(.reject ⟨397, of_decide_eq_true rfl⟩))
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨408, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨409, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨636, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨719, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨554, of_decide_eq_true rfl⟩)
(.accept ⟨558, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨562, of_decide_eq_true rfl⟩)
(.accept ⟨566, of_decide_eq_true rfl⟩)))
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨570, of_decide_eq_true rfl⟩)
(.accept ⟨573, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨576, of_decide_eq_true rfl⟩)
(.accept ⟨579, of_decide_eq_true rfl⟩)))
(.reject ⟨398, of_decide_eq_true rfl⟩))))
(.reject ⟨720, of_decide_eq_true rfl⟩)))))
(.reject ⟨335, of_decide_eq_true rfl⟩))))
(.reject ⟨429, of_decide_eq_true rfl⟩))
(.reject ⟨431, of_decide_eq_true rfl⟩))
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨241, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨397, of_decide_eq_true rfl⟩)
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨408, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨409, of_decide_eq_true rfl⟩)
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨502, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨429, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨434, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨636, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨719, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨582, of_decide_eq_true rfl⟩)
(.accept ⟨585, of_decide_eq_true rfl⟩)))
(.reject ⟨720, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨398, of_decide_eq_true rfl⟩)))
(.reject ⟨329, of_decide_eq_true rfl⟩)))))
(.reject ⟨339, of_decide_eq_true rfl⟩))
(.reject ⟨187, of_decide_eq_true rfl⟩)))
(.reject ⟨132, of_decide_eq_true rfl⟩))
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨91, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨131, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨509, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨510, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨511, of_decide_eq_true rfl⟩)
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨722, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨583, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.accept ⟨302, of_decide_eq_true rfl⟩)
(.reject ⟨409, of_decide_eq_true rfl⟩))
(.reject ⟨719, of_decide_eq_true rfl⟩)))
(.reject ⟨514, of_decide_eq_true rfl⟩))
(.reject ⟨435, of_decide_eq_true rfl⟩))
(.reject ⟨508, of_decide_eq_true rfl⟩))
(.reject ⟨504, of_decide_eq_true rfl⟩))
(.reject ⟨429, of_decide_eq_true rfl⟩))
(.reject ⟨241, of_decide_eq_true rfl⟩))
(.reject ⟨90, of_decide_eq_true rfl⟩))
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨89, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨111, of_decide_eq_true rfl⟩)
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨409, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨719, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨583, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.accept ⟨388, of_decide_eq_true rfl⟩)
(.reject ⟨502, of_decide_eq_true rfl⟩))
(.reject ⟨427, of_decide_eq_true rfl⟩))
(.split ⟨99, of_decide_eq_true rfl⟩
(.reject ⟨431, of_decide_eq_true rfl⟩)
(.accept ⟨467, of_decide_eq_true rfl⟩))))
(.reject ⟨436, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨514, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨711, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.reject ⟨431, of_decide_eq_true rfl⟩)
(.accept ⟨587, of_decide_eq_true rfl⟩)))))))
(.reject ⟨398, of_decide_eq_true rfl⟩)))))
(.reject ⟨724, of_decide_eq_true rfl⟩))))
(.reject ⟨327, of_decide_eq_true rfl⟩))))
(.reject ⟨339, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩)))))
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.reject ⟨172, of_decide_eq_true rfl⟩))))))
(.reject ⟨763, of_decide_eq_true rfl⟩))
(.reject ⟨855, of_decide_eq_true rfl⟩))
(.reject ⟨100, of_decide_eq_true rfl⟩))
(.reject ⟨573, of_decide_eq_true rfl⟩))
(.reject ⟨489, of_decide_eq_true rfl⟩))
(.reject ⟨358, of_decide_eq_true rfl⟩))
(.reject ⟨142, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked127 : Certificate.checkMask projection candidates clauses 594456794479618908118733412169450636865700864 90945366749901649066611300967928350002916084 cert127 = true := by
  decide +kernel
/-- The coverage subtree at node 128; `checked128` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert128 : Certificate 149 598 1126 := (.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨891, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨892, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.reject ⟨290, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨572, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨893, of_decide_eq_true rfl⟩)
(.split ⟨136, of_decide_eq_true rfl⟩
(.reject ⟨896, of_decide_eq_true rfl⟩)
(.split ⟨134, of_decide_eq_true rfl⟩
(.reject ⟨855, of_decide_eq_true rfl⟩)
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨838, of_decide_eq_true rfl⟩)
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨840, of_decide_eq_true rfl⟩)
(.split ⟨135, of_decide_eq_true rfl⟩
(.reject ⟨634, of_decide_eq_true rfl⟩)
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨58, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨844, of_decide_eq_true rfl⟩)
(.split ⟨8, of_decide_eq_true rfl⟩
(.reject ⟨845, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨846, of_decide_eq_true rfl⟩)
(.split ⟨57, of_decide_eq_true rfl⟩
(.reject ⟨368, of_decide_eq_true rfl⟩)
(.split ⟨131, of_decide_eq_true rfl⟩
(.reject ⟨848, of_decide_eq_true rfl⟩)
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨849, of_decide_eq_true rfl⟩)
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨850, of_decide_eq_true rfl⟩)
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨23, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨583, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨114, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨2, of_decide_eq_true rfl⟩)
(.accept ⟨5, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨44, of_decide_eq_true rfl⟩)
(.accept ⟨47, of_decide_eq_true rfl⟩)))
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨884, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨110, of_decide_eq_true rfl⟩)
(.accept ⟨113, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨147, of_decide_eq_true rfl⟩)
(.accept ⟨150, of_decide_eq_true rfl⟩)))))
(.reject ⟨357, of_decide_eq_true rfl⟩))
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨10, of_decide_eq_true rfl⟩)
(.accept ⟨11, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨357, of_decide_eq_true rfl⟩)
(.accept ⟨12, of_decide_eq_true rfl⟩)))
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨884, of_decide_eq_true rfl⟩)
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨118, of_decide_eq_true rfl⟩)
(.accept ⟨119, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨357, of_decide_eq_true rfl⟩)
(.accept ⟨120, of_decide_eq_true rfl⟩)))))
(.reject ⟨174, of_decide_eq_true rfl⟩))
(.reject ⟨173, of_decide_eq_true rfl⟩))))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨15, of_decide_eq_true rfl⟩)
(.accept ⟨18, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨50, of_decide_eq_true rfl⟩)
(.accept ⟨53, of_decide_eq_true rfl⟩)))
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨884, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨123, of_decide_eq_true rfl⟩)
(.accept ⟨126, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨153, of_decide_eq_true rfl⟩)
(.accept ⟨156, of_decide_eq_true rfl⟩)))))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.accept ⟨21, of_decide_eq_true rfl⟩)
(.accept ⟨129, of_decide_eq_true rfl⟩))
(.reject ⟨174, of_decide_eq_true rfl⟩))
(.reject ⟨173, of_decide_eq_true rfl⟩)))
(.reject ⟨724, of_decide_eq_true rfl⟩))
(.reject ⟨357, of_decide_eq_true rfl⟩))
(.reject ⟨362, of_decide_eq_true rfl⟩)))
(.reject ⟨636, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨722, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨24, of_decide_eq_true rfl⟩)
(.accept ⟨28, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨32, of_decide_eq_true rfl⟩)
(.accept ⟨38, of_decide_eq_true rfl⟩)))
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨56, of_decide_eq_true rfl⟩)
(.accept ⟨60, of_decide_eq_true rfl⟩))
(.reject ⟨637, of_decide_eq_true rfl⟩)))
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨884, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨132, of_decide_eq_true rfl⟩)
(.accept ⟨135, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨138, of_decide_eq_true rfl⟩)
(.accept ⟨143, of_decide_eq_true rfl⟩)))
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨159, of_decide_eq_true rfl⟩)
(.accept ⟨162, of_decide_eq_true rfl⟩))
(.reject ⟨637, of_decide_eq_true rfl⟩)))))
(.reject ⟨724, of_decide_eq_true rfl⟩)))
(.reject ⟨357, of_decide_eq_true rfl⟩))
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.reject ⟨175, of_decide_eq_true rfl⟩)))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨718, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨719, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨144, of_decide_eq_true rfl⟩
(.accept ⟨64, of_decide_eq_true rfl⟩)
(.reject ⟨835, of_decide_eq_true rfl⟩)))
(.reject ⟨720, of_decide_eq_true rfl⟩))
(.reject ⟨637, of_decide_eq_true rfl⟩)))
(.reject ⟨357, of_decide_eq_true rfl⟩))
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.reject ⟨175, of_decide_eq_true rfl⟩)))
(.reject ⟨107, of_decide_eq_true rfl⟩)))
(.reject ⟨339, of_decide_eq_true rfl⟩))
(.reject ⟨183, of_decide_eq_true rfl⟩))
(.reject ⟨111, of_decide_eq_true rfl⟩))
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨408, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨409, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨636, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨719, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨72, of_decide_eq_true rfl⟩)
(.accept ⟨73, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨83, of_decide_eq_true rfl⟩)
(.accept ⟨84, of_decide_eq_true rfl⟩)))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨339, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨74, of_decide_eq_true rfl⟩)
(.accept ⟨85, of_decide_eq_true rfl⟩))))
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨434, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨94, of_decide_eq_true rfl⟩)
(.accept ⟨95, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨339, of_decide_eq_true rfl⟩)
(.accept ⟨96, of_decide_eq_true rfl⟩)))))
(.reject ⟨835, of_decide_eq_true rfl⟩)))
(.reject ⟨720, of_decide_eq_true rfl⟩)))
(.reject ⟨357, of_decide_eq_true rfl⟩))
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.reject ⟨175, of_decide_eq_true rfl⟩))))))
(.reject ⟨330, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨106, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨114, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨100, of_decide_eq_true rfl⟩)
(.reject ⟨140, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨357, of_decide_eq_true rfl⟩)
(.accept ⟨101, of_decide_eq_true rfl⟩))))
(.reject ⟨333, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.accept ⟨106, of_decide_eq_true rfl⟩)
(.accept ⟨107, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩))
(.reject ⟨357, of_decide_eq_true rfl⟩))
(.reject ⟨362, of_decide_eq_true rfl⟩)))
(.reject ⟨718, of_decide_eq_true rfl⟩))
(.reject ⟨173, of_decide_eq_true rfl⟩))
(.reject ⟨123, of_decide_eq_true rfl⟩))
(.reject ⟨109, of_decide_eq_true rfl⟩)))
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨114, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨884, of_decide_eq_true rfl⟩)
(.split ⟨71, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨165, of_decide_eq_true rfl⟩)
(.accept ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨190, of_decide_eq_true rfl⟩)
(.accept ⟨193, of_decide_eq_true rfl⟩)))
(.reject ⟨357, of_decide_eq_true rfl⟩))
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨171, of_decide_eq_true rfl⟩)
(.reject ⟨140, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨357, of_decide_eq_true rfl⟩)
(.accept ⟨172, of_decide_eq_true rfl⟩)))
(.reject ⟨174, of_decide_eq_true rfl⟩))
(.reject ⟨173, of_decide_eq_true rfl⟩)))
(.reject ⟨722, of_decide_eq_true rfl⟩)))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨175, of_decide_eq_true rfl⟩)
(.accept ⟨178, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨184, of_decide_eq_true rfl⟩)
(.accept ⟨187, of_decide_eq_true rfl⟩)))
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨196, of_decide_eq_true rfl⟩)
(.accept ⟨199, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨202, of_decide_eq_true rfl⟩)
(.accept ⟨205, of_decide_eq_true rfl⟩))))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.accept ⟨181, of_decide_eq_true rfl⟩)
(.reject ⟨175, of_decide_eq_true rfl⟩))
(.reject ⟨174, of_decide_eq_true rfl⟩))
(.reject ⟨173, of_decide_eq_true rfl⟩)))
(.reject ⟨724, of_decide_eq_true rfl⟩))
(.reject ⟨357, of_decide_eq_true rfl⟩))
(.reject ⟨362, of_decide_eq_true rfl⟩))))
(.reject ⟨835, of_decide_eq_true rfl⟩))
(.reject ⟨337, of_decide_eq_true rfl⟩)))
(.reject ⟨338, of_decide_eq_true rfl⟩))
(.reject ⟨183, of_decide_eq_true rfl⟩))
(.reject ⟨120, of_decide_eq_true rfl⟩))
(.reject ⟨111, of_decide_eq_true rfl⟩))
(.reject ⟨110, of_decide_eq_true rfl⟩))))
(.reject ⟨436, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨711, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.reject ⟨715, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨717, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨208, of_decide_eq_true rfl⟩)
(.accept ⟨211, of_decide_eq_true rfl⟩))
(.reject ⟨435, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨242, of_decide_eq_true rfl⟩)
(.accept ⟨245, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨248, of_decide_eq_true rfl⟩)
(.accept ⟨251, of_decide_eq_true rfl⟩))))
(.reject ⟨357, of_decide_eq_true rfl⟩))
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨214, of_decide_eq_true rfl⟩)
(.reject ⟨140, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨357, of_decide_eq_true rfl⟩)
(.accept ⟨215, of_decide_eq_true rfl⟩)))
(.reject ⟨435, of_decide_eq_true rfl⟩))
(.reject ⟨174, of_decide_eq_true rfl⟩))
(.reject ⟨173, of_decide_eq_true rfl⟩)))
(.reject ⟨722, of_decide_eq_true rfl⟩)))
(.reject ⟨333, of_decide_eq_true rfl⟩))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.accept ⟨220, of_decide_eq_true rfl⟩)
(.accept ⟨221, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.accept ⟨235, of_decide_eq_true rfl⟩)
(.accept ⟨236, of_decide_eq_true rfl⟩)))
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.accept ⟨224, of_decide_eq_true rfl⟩)
(.accept ⟨239, of_decide_eq_true rfl⟩))
(.reject ⟨327, of_decide_eq_true rfl⟩)))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.accept ⟨229, of_decide_eq_true rfl⟩)
(.accept ⟨230, of_decide_eq_true rfl⟩))
(.reject ⟨175, of_decide_eq_true rfl⟩))
(.reject ⟨173, of_decide_eq_true rfl⟩)))
(.reject ⟨435, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨254, of_decide_eq_true rfl⟩)
(.accept ⟨257, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨260, of_decide_eq_true rfl⟩)
(.accept ⟨263, of_decide_eq_true rfl⟩)))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨266, of_decide_eq_true rfl⟩)
(.accept ⟨269, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨272, of_decide_eq_true rfl⟩)
(.accept ⟨275, of_decide_eq_true rfl⟩))))
(.reject ⟨328, of_decide_eq_true rfl⟩))
(.reject ⟨174, of_decide_eq_true rfl⟩)))
(.reject ⟨724, of_decide_eq_true rfl⟩))
(.reject ⟨357, of_decide_eq_true rfl⟩))
(.reject ⟨362, of_decide_eq_true rfl⟩)))
(.reject ⟨835, of_decide_eq_true rfl⟩))))
(.reject ⟨120, of_decide_eq_true rfl⟩))
(.reject ⟨111, of_decide_eq_true rfl⟩))
(.reject ⟨110, of_decide_eq_true rfl⟩)))
(.reject ⟨339, of_decide_eq_true rfl⟩))
(.reject ⟨187, of_decide_eq_true rfl⟩)))
(.reject ⟨132, of_decide_eq_true rfl⟩))
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨91, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨131, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨509, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨510, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨511, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨583, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨722, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.accept ⟨39, of_decide_eq_true rfl⟩)
(.accept ⟨144, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩)))
(.reject ⟨409, of_decide_eq_true rfl⟩))
(.reject ⟨719, of_decide_eq_true rfl⟩)))
(.reject ⟨514, of_decide_eq_true rfl⟩))))
(.reject ⟨357, of_decide_eq_true rfl⟩))
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.reject ⟨175, of_decide_eq_true rfl⟩)))
(.reject ⟨435, of_decide_eq_true rfl⟩))
(.reject ⟨508, of_decide_eq_true rfl⟩))
(.reject ⟨330, of_decide_eq_true rfl⟩))
(.reject ⟨504, of_decide_eq_true rfl⟩))
(.reject ⟨339, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩))))
(.reject ⟨90, of_decide_eq_true rfl⟩)))
(.reject ⟨644, of_decide_eq_true rfl⟩))
(.reject ⟨241, of_decide_eq_true rfl⟩))
(.reject ⟨71, of_decide_eq_true rfl⟩))
(.reject ⟨68, of_decide_eq_true rfl⟩))
(.reject ⟨35, of_decide_eq_true rfl⟩))
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨65, of_decide_eq_true rfl⟩)
(.split ⟨144, of_decide_eq_true rfl⟩
(.reject ⟨105, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨23, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨583, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨114, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨278, of_decide_eq_true rfl⟩)
(.accept ⟨281, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨310, of_decide_eq_true rfl⟩)
(.accept ⟨313, of_decide_eq_true rfl⟩)))
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨396, of_decide_eq_true rfl⟩)
(.accept ⟨399, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨420, of_decide_eq_true rfl⟩)
(.accept ⟨423, of_decide_eq_true rfl⟩)))))
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨284, of_decide_eq_true rfl⟩)
(.accept ⟨287, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨316, of_decide_eq_true rfl⟩)
(.accept ⟨319, of_decide_eq_true rfl⟩)))
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨402, of_decide_eq_true rfl⟩)
(.accept ⟨405, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨426, of_decide_eq_true rfl⟩)
(.accept ⟨429, of_decide_eq_true rfl⟩))))
(.reject ⟨724, of_decide_eq_true rfl⟩)))
(.reject ⟨636, of_decide_eq_true rfl⟩))
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨722, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨290, of_decide_eq_true rfl⟩)
(.accept ⟨294, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨298, of_decide_eq_true rfl⟩)
(.accept ⟨304, of_decide_eq_true rfl⟩)))
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨408, of_decide_eq_true rfl⟩)
(.accept ⟨411, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨414, of_decide_eq_true rfl⟩)
(.accept ⟨417, of_decide_eq_true rfl⟩))))
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨322, of_decide_eq_true rfl⟩)
(.accept ⟨326, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨432, of_decide_eq_true rfl⟩)
(.accept ⟨435, of_decide_eq_true rfl⟩)))
(.reject ⟨637, of_decide_eq_true rfl⟩)))
(.reject ⟨724, of_decide_eq_true rfl⟩))))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨718, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨719, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.accept ⟨330, of_decide_eq_true rfl⟩)
(.accept ⟨438, of_decide_eq_true rfl⟩)))
(.reject ⟨720, of_decide_eq_true rfl⟩))
(.reject ⟨637, of_decide_eq_true rfl⟩))))
(.reject ⟨107, of_decide_eq_true rfl⟩)))
(.reject ⟨429, of_decide_eq_true rfl⟩))
(.reject ⟨241, of_decide_eq_true rfl⟩))
(.reject ⟨397, of_decide_eq_true rfl⟩))
(.reject ⟨339, of_decide_eq_true rfl⟩))
(.reject ⟨183, of_decide_eq_true rfl⟩))
(.reject ⟨111, of_decide_eq_true rfl⟩))
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨408, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨409, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨636, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨719, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨338, of_decide_eq_true rfl⟩)
(.accept ⟨339, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨349, of_decide_eq_true rfl⟩)
(.accept ⟨350, of_decide_eq_true rfl⟩)))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨339, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨340, of_decide_eq_true rfl⟩)
(.accept ⟨351, of_decide_eq_true rfl⟩))))
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨434, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨360, of_decide_eq_true rfl⟩)
(.accept ⟨361, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨339, of_decide_eq_true rfl⟩)
(.accept ⟨362, of_decide_eq_true rfl⟩)))))
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨443, of_decide_eq_true rfl⟩)
(.accept ⟨444, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨449, of_decide_eq_true rfl⟩)
(.accept ⟨450, of_decide_eq_true rfl⟩)))
(.reject ⟨431, of_decide_eq_true rfl⟩))
(.reject ⟨338, of_decide_eq_true rfl⟩)))
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨370, of_decide_eq_true rfl⟩)
(.accept ⟨371, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨379, of_decide_eq_true rfl⟩)
(.accept ⟨380, of_decide_eq_true rfl⟩)))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨339, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨372, of_decide_eq_true rfl⟩)
(.accept ⟨381, of_decide_eq_true rfl⟩))))
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨434, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨390, of_decide_eq_true rfl⟩)
(.accept ⟨391, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨339, of_decide_eq_true rfl⟩)
(.accept ⟨392, of_decide_eq_true rfl⟩)))))
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨455, of_decide_eq_true rfl⟩)
(.accept ⟨456, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨461, of_decide_eq_true rfl⟩)
(.accept ⟨462, of_decide_eq_true rfl⟩)))
(.reject ⟨431, of_decide_eq_true rfl⟩))
(.reject ⟨338, of_decide_eq_true rfl⟩))))
(.reject ⟨398, of_decide_eq_true rfl⟩)))
(.reject ⟨644, of_decide_eq_true rfl⟩))
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨241, of_decide_eq_true rfl⟩)
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨502, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨427, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨429, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨434, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨469, of_decide_eq_true rfl⟩)
(.accept ⟨470, of_decide_eq_true rfl⟩))))
(.reject ⟨338, of_decide_eq_true rfl⟩)))))
(.reject ⟨398, of_decide_eq_true rfl⟩)))))
(.reject ⟨720, of_decide_eq_true rfl⟩))))))))
(.reject ⟨436, of_decide_eq_true rfl⟩))
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨711, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨114, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨474, of_decide_eq_true rfl⟩)
(.accept ⟨477, of_decide_eq_true rfl⟩))
(.reject ⟨435, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨508, of_decide_eq_true rfl⟩)
(.accept ⟨511, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨514, of_decide_eq_true rfl⟩)
(.accept ⟨517, of_decide_eq_true rfl⟩))))
(.reject ⟨636, of_decide_eq_true rfl⟩))
(.reject ⟨722, of_decide_eq_true rfl⟩)))
(.reject ⟨333, of_decide_eq_true rfl⟩))
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.accept ⟨482, of_decide_eq_true rfl⟩)
(.accept ⟨483, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.accept ⟨491, of_decide_eq_true rfl⟩)
(.accept ⟨492, of_decide_eq_true rfl⟩)))
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.accept ⟨486, of_decide_eq_true rfl⟩)
(.accept ⟨496, of_decide_eq_true rfl⟩))
(.reject ⟨327, of_decide_eq_true rfl⟩)))
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨636, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨500, of_decide_eq_true rfl⟩)
(.accept ⟨504, of_decide_eq_true rfl⟩)))
(.reject ⟨335, of_decide_eq_true rfl⟩)))
(.reject ⟨435, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨520, of_decide_eq_true rfl⟩)
(.accept ⟨523, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨526, of_decide_eq_true rfl⟩)
(.accept ⟨529, of_decide_eq_true rfl⟩)))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨532, of_decide_eq_true rfl⟩)
(.accept ⟨536, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨540, of_decide_eq_true rfl⟩)
(.accept ⟨544, of_decide_eq_true rfl⟩))))
(.reject ⟨637, of_decide_eq_true rfl⟩))
(.reject ⟨328, of_decide_eq_true rfl⟩)))
(.reject ⟨724, of_decide_eq_true rfl⟩)))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨718, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨719, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨548, of_decide_eq_true rfl⟩)
(.accept ⟨552, of_decide_eq_true rfl⟩)))
(.reject ⟨720, of_decide_eq_true rfl⟩))
(.reject ⟨637, of_decide_eq_true rfl⟩))
(.reject ⟨328, of_decide_eq_true rfl⟩))))
(.reject ⟨107, of_decide_eq_true rfl⟩)))
(.reject ⟨397, of_decide_eq_true rfl⟩))
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨408, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨409, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨636, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨719, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨556, of_decide_eq_true rfl⟩)
(.accept ⟨560, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨564, of_decide_eq_true rfl⟩)
(.accept ⟨568, of_decide_eq_true rfl⟩)))
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨572, of_decide_eq_true rfl⟩)
(.accept ⟨575, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨578, of_decide_eq_true rfl⟩)
(.accept ⟨581, of_decide_eq_true rfl⟩))))
(.reject ⟨398, of_decide_eq_true rfl⟩))))
(.reject ⟨720, of_decide_eq_true rfl⟩)))))
(.reject ⟨335, of_decide_eq_true rfl⟩))))
(.reject ⟨429, of_decide_eq_true rfl⟩))
(.reject ⟨431, of_decide_eq_true rfl⟩))
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨241, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨397, of_decide_eq_true rfl⟩)
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨404, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨408, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨409, of_decide_eq_true rfl⟩)
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨502, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨429, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨434, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨636, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨719, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨584, of_decide_eq_true rfl⟩)
(.accept ⟨588, of_decide_eq_true rfl⟩)))
(.reject ⟨720, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨398, of_decide_eq_true rfl⟩)))
(.reject ⟨329, of_decide_eq_true rfl⟩)))))
(.reject ⟨339, of_decide_eq_true rfl⟩))
(.reject ⟨187, of_decide_eq_true rfl⟩)))
(.reject ⟨132, of_decide_eq_true rfl⟩))
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨91, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨131, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨509, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨510, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨511, of_decide_eq_true rfl⟩)
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨722, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨583, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.accept ⟨305, of_decide_eq_true rfl⟩)
(.reject ⟨409, of_decide_eq_true rfl⟩))
(.reject ⟨719, of_decide_eq_true rfl⟩)))
(.reject ⟨514, of_decide_eq_true rfl⟩))
(.reject ⟨435, of_decide_eq_true rfl⟩))
(.reject ⟨508, of_decide_eq_true rfl⟩))
(.reject ⟨504, of_decide_eq_true rfl⟩))
(.reject ⟨429, of_decide_eq_true rfl⟩))
(.reject ⟨241, of_decide_eq_true rfl⟩))
(.reject ⟨90, of_decide_eq_true rfl⟩))
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨89, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨111, of_decide_eq_true rfl⟩)
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨409, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨719, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨583, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.accept ⟨393, of_decide_eq_true rfl⟩)
(.reject ⟨502, of_decide_eq_true rfl⟩))
(.reject ⟨427, of_decide_eq_true rfl⟩))
(.split ⟨99, of_decide_eq_true rfl⟩
(.reject ⟨431, of_decide_eq_true rfl⟩)
(.accept ⟨471, of_decide_eq_true rfl⟩))))
(.reject ⟨436, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨514, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨711, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.reject ⟨431, of_decide_eq_true rfl⟩)
(.accept ⟨589, of_decide_eq_true rfl⟩)))))))
(.reject ⟨398, of_decide_eq_true rfl⟩)))))
(.reject ⟨724, of_decide_eq_true rfl⟩))))
(.reject ⟨327, of_decide_eq_true rfl⟩))))
(.reject ⟨339, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩)))))
(.reject ⟨357, of_decide_eq_true rfl⟩))
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.reject ⟨172, of_decide_eq_true rfl⟩))))))))))))
(.reject ⟨843, of_decide_eq_true rfl⟩))
(.reject ⟨567, of_decide_eq_true rfl⟩))))))))))))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.reject ⟨531, of_decide_eq_true rfl⟩))
(.reject ⟨527, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked128 : Certificate.checkMask projection candidates clauses 683659775273741400684876285260044082889622528 1742385955779156500468427877334903978994420 cert128 = true := by
  decide +kernel
/-- The coverage subtree at node 126; `checked126` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert126 : Certificate 149 598 1126 := .split ⟨146, of_decide_eq_true rfl⟩ cert127 cert128
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked126 : Certificate.checkMask projection candidates clauses 594456794479618908118733412169450636865700864 1742385955779156500468427877334903978994420 cert126 = true := by
  exact Certificate.checkMask_split projection candidates clauses 594456794479618908118733412169450636865700864 1742385955779156500468427877334903978994420 683659775273741400684876285260044082889622528 90945366749901649066611300967928350002916084 ⟨146, of_decide_eq_true rfl⟩ cert127 cert128 (by decide +kernel) checked127 checked128
/-- The coverage subtree at node 129; `checked129` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert129 : Certificate 149 598 1126 := (.reject ⟨773, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked129 : Certificate.checkMask projection candidates clauses 594456837014914773236041345091276565836727296 1742343420483291383160494955508975007967988 cert129 = true := by
  decide +kernel
/-- The coverage subtree at node 125; `checked125` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert125 : Certificate 149 598 1126 := .split ⟨125, of_decide_eq_true rfl⟩ cert126 cert129
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked125 : Certificate.checkMask projection candidates clauses 594456794479618908118733412169450636865700864 1742343420483291383160494955508975007967988 cert125 = true := by
  exact Certificate.checkMask_split projection candidates clauses 594456794479618908118733412169450636865700864 1742343420483291383160494955508975007967988 594456837014914773236041345091276565836727296 1742385955779156500468427877334903978994420 ⟨125, of_decide_eq_true rfl⟩ cert126 cert129 (by decide +kernel) checked126 checked129
/-- The coverage subtree at node 130; `checked130` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert130 : Certificate 149 598 1126 := (.reject ⟨657, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked130 : Certificate.checkMask projection candidates clauses 594456794482215056548000825983715885030310912 1742343417887142953893081141243726843357940 cert130 = true := by
  decide +kernel
/-- The coverage subtree at node 124; `checked124` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert124 : Certificate 149 598 1126 := .split ⟨111, of_decide_eq_true rfl⟩ cert125 cert130
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked124 : Certificate.checkMask projection candidates clauses 594456794479618908118733412169450636865700864 1742343417887142953893081141243726843357940 cert124 = true := by
  exact Certificate.checkMask_split projection candidates clauses 594456794479618908118733412169450636865700864 1742343417887142953893081141243726843357940 594456794482215056548000825983715885030310912 1742343420483291383160494955508975007967988 ⟨111, of_decide_eq_true rfl⟩ cert125 cert130 (by decide +kernel) checked125 checked130
/-- The coverage subtree at node 131; `checked131` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert131 : Certificate 149 598 1126 := (.reject ⟨656, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked131 : Certificate.checkMask projection candidates clauses 594456795144232906011191348621354167005873152 1742342753273145061435144689340196703185652 cert131 = true := by
  decide +kernel
/-- The coverage subtree at node 123; `checked123` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert123 : Certificate 149 598 1126 := .split ⟨119, of_decide_eq_true rfl⟩ cert124 cert131
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked123 : Certificate.checkMask projection candidates clauses 594456794479618908118733412169450636865700864 1742342753273145061435144689340196703185652 cert123 = true := by
  exact Certificate.checkMask_split projection candidates clauses 594456794479618908118733412169450636865700864 1742342753273145061435144689340196703185652 594456795144232906011191348621354167005873152 1742343417887142953893081141243726843357940 ⟨119, of_decide_eq_true rfl⟩ cert124 cert131 (by decide +kernel) checked124 checked131
/-- The coverage subtree at node 132; `checked132` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert132 : Certificate 149 598 1126 := (.reject ⟨349, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked132 : Certificate.checkMask projection candidates clauses 594456794479618908118733412169732111842411520 1742342753273145061435144689058721726474996 cert132 = true := by
  decide +kernel
/-- The coverage subtree at node 122; `checked122` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert122 : Certificate 149 598 1126 := .split ⟨48, of_decide_eq_true rfl⟩ cert123 cert132
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked122 : Certificate.checkMask projection candidates clauses 594456794479618908118733412169450636865700864 1742342753273145061435144689058721726474996 cert122 = true := by
  exact Certificate.checkMask_split projection candidates clauses 594456794479618908118733412169450636865700864 1742342753273145061435144689058721726474996 594456794479618908118733412169732111842411520 1742342753273145061435144689340196703185652 ⟨48, of_decide_eq_true rfl⟩ cert123 cert132 (by decide +kernel) checked123 checked132
/-- The coverage subtree at node 133; `checked133` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert133 : Certificate 149 598 1126 := (.reject ⟨263, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked133 : Certificate.checkMask projection candidates clauses 594456794479618908118733412169455034912211968 1742342753273145061435144689054323679963892 cert133 = true := by
  decide +kernel
/-- The coverage subtree at node 121; `checked121` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert121 : Certificate 149 598 1126 := .split ⟨42, of_decide_eq_true rfl⟩ cert122 cert133
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked121 : Certificate.checkMask projection candidates clauses 594456794479618908118733412169450636865700864 1742342753273145061435144689054323679963892 cert121 = true := by
  exact Certificate.checkMask_split projection candidates clauses 594456794479618908118733412169450636865700864 1742342753273145061435144689054323679963892 594456794479618908118733412169455034912211968 1742342753273145061435144689058721726474996 ⟨42, of_decide_eq_true rfl⟩ cert122 cert133 (by decide +kernel) checked122 checked133
/-- The coverage subtree at node 134; `checked134` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert134 : Certificate 149 598 1126 := (.reject ⟨135, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked134 : Certificate.checkMask projection candidates clauses 594456794479618908118733412169450636882478080 1742342753273145061435144689054323663186676 cert134 = true := by
  decide +kernel
/-- The coverage subtree at node 120; `checked120` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert120 : Certificate 149 598 1126 := .split ⟨24, of_decide_eq_true rfl⟩ cert121 cert134
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked120 : Certificate.checkMask projection candidates clauses 594456794479618908118733412169450636865700864 1742342753273145061435144689054323663186676 cert120 = true := by
  exact Certificate.checkMask_split projection candidates clauses 594456794479618908118733412169450636865700864 1742342753273145061435144689054323663186676 594456794479618908118733412169450636882478080 1742342753273145061435144689054323679963892 ⟨24, of_decide_eq_true rfl⟩ cert121 cert134 (by decide +kernel) checked121 checked134
/-- The coverage subtree at node 135; `checked135` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert135 : Certificate 149 598 1126 := (.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨93, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨94, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨330, of_decide_eq_true rfl⟩)
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨333, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨339, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨183, of_decide_eq_true rfl⟩)
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨110, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨65, of_decide_eq_true rfl⟩)
(.split ⟨144, of_decide_eq_true rfl⟩
(.reject ⟨105, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨408, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨409, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨536, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨537, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.reject ⟨431, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨434, of_decide_eq_true rfl⟩)
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨502, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨541, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.reject ⟨197, of_decide_eq_true rfl⟩)
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨542, of_decide_eq_true rfl⟩)
(.split ⟨24, of_decide_eq_true rfl⟩
(.reject ⟨545, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨636, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨696, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨435, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨66, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨134, of_decide_eq_true rfl⟩
(.split ⟨101, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.accept ⟨590, of_decide_eq_true rfl⟩)
(.accept ⟨592, of_decide_eq_true rfl⟩))
(.reject ⟨763, of_decide_eq_true rfl⟩))
(.reject ⟨855, of_decide_eq_true rfl⟩))
(.reject ⟨100, of_decide_eq_true rfl⟩))
(.reject ⟨573, of_decide_eq_true rfl⟩))
(.reject ⟨489, of_decide_eq_true rfl⟩)))
(.reject ⟨142, of_decide_eq_true rfl⟩))
(.split ⟨83, of_decide_eq_true rfl⟩
(.reject ⟨119, of_decide_eq_true rfl⟩)
(.accept ⟨594, of_decide_eq_true rfl⟩)))
(.reject ⟨720, of_decide_eq_true rfl⟩))))))))))))))))
(.reject ⟨357, of_decide_eq_true rfl⟩))
(.reject ⟨361, of_decide_eq_true rfl⟩)))
(.reject ⟨172, of_decide_eq_true rfl⟩)))))))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked135 : Certificate.checkMask projection candidates clauses 594456794479618909356673451454830911764825088 1742342753273143823495105403674048764062452 cert135 = true := by
  decide +kernel
/-- The coverage subtree at node 119; `checked119` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert119 : Certificate 149 598 1126 := .split ⟨90, of_decide_eq_true rfl⟩ cert120 cert135
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked119 : Certificate.checkMask projection candidates clauses 594456794479618908118733412169450636865700864 1742342753273143823495105403674048764062452 cert119 = true := by
  exact Certificate.checkMask_split projection candidates clauses 594456794479618908118733412169450636865700864 1742342753273143823495105403674048764062452 594456794479618909356673451454830911764825088 1742342753273145061435144689054323663186676 ⟨90, of_decide_eq_true rfl⟩ cert120 cert135 (by decide +kernel) checked120 checked135
/-- The coverage subtree at node 136; `checked136` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert136 : Certificate 149 598 1126 := (.reject ⟨877, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked136 : Certificate.checkMask projection candidates clauses 595850591054527072065079394561491159459824640 348546178364979877149123011633526169938676 cert136 = true := by
  decide +kernel
/-- The coverage subtree at node 118; `checked118` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert118 : Certificate 149 598 1126 := .split ⟨140, of_decide_eq_true rfl⟩ cert119 cert136
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked118 : Certificate.checkMask projection candidates clauses 594456794479618908118733412169450636865700864 348546178364979877149123011633526169938676 cert118 = true := by
  exact Certificate.checkMask_split projection candidates clauses 594456794479618908118733412169450636865700864 348546178364979877149123011633526169938676 595850591054527072065079394561491159459824640 1742342753273143823495105403674048764062452 ⟨140, of_decide_eq_true rfl⟩ cert119 cert136 (by decide +kernel) checked119 checked136
/-- The coverage subtree at node 137; `checked137` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert137 : Certificate 149 598 1126 := (.reject ⟨745, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked137 : Certificate.checkMask projection candidates clauses 594456795808846903903649285073257697146045440 348544849136984092233250107826465889594100 cert137 = true := by
  decide +kernel
/-- The coverage subtree at node 117; `checked117` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert117 : Certificate 149 598 1126 := .split ⟨120, of_decide_eq_true rfl⟩ cert118 cert137
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked117 : Certificate.checkMask projection candidates clauses 594456794479618908118733412169450636865700864 348544849136984092233250107826465889594100 cert117 = true := by
  exact Certificate.checkMask_split projection candidates clauses 594456794479618908118733412169450636865700864 348544849136984092233250107826465889594100 594456795808846903903649285073257697146045440 348546178364979877149123011633526169938676 ⟨120, of_decide_eq_true rfl⟩ cert118 cert137 (by decide +kernel) checked118 checked137
/-- The coverage subtree at node 138; `checked138` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert138 : Certificate 149 598 1126 := (.reject ⟨638, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked138 : Certificate.checkMask projection candidates clauses 594456794479639190528337063839874584116986880 348544849116701682629598437402518638308084 cert138 = true := by
  decide +kernel
/-- The coverage subtree at node 116; `checked116` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert116 : Certificate 149 598 1126 := .split ⟨104, of_decide_eq_true rfl⟩ cert117 cert138
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked116 : Certificate.checkMask projection candidates clauses 594456794479618908118733412169450636865700864 348544849116701682629598437402518638308084 cert116 = true := by
  exact Certificate.checkMask_split projection candidates clauses 594456794479618908118733412169450636865700864 348544849116701682629598437402518638308084 594456794479639190528337063839874584116986880 348544849136984092233250107826465889594100 ⟨104, of_decide_eq_true rfl⟩ cert117 cert138 (by decide +kernel) checked117 checked138
/-- The coverage subtree at node 139; `checked139` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert139 : Certificate 149 598 1126 := (.reject ⟨32, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked139 : Certificate.checkMask projection candidates clauses 594456794479618908118733412169450636865700992 348544849116701682629598437402518638307956 cert139 = true := by
  decide +kernel
/-- The coverage subtree at node 115; `checked115` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert115 : Certificate 149 598 1126 := .split ⟨7, of_decide_eq_true rfl⟩ cert116 cert139
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked115 : Certificate.checkMask projection candidates clauses 594456794479618908118733412169450636865700864 348544849116701682629598437402518638307956 cert115 = true := by
  exact Certificate.checkMask_split projection candidates clauses 594456794479618908118733412169450636865700864 348544849116701682629598437402518638307956 594456794479618908118733412169450636865700992 348544849116701682629598437402518638308084 ⟨7, of_decide_eq_true rfl⟩ cert116 cert139 (by decide +kernel) checked116 checked139
/-- The coverage subtree at node 140; `checked140` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert140 : Certificate 149 598 1126 := (.reject ⟨621, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked140 : Certificate.checkMask projection candidates clauses 594456794479619225031383469226801011041502208 348544849116384769979541380052144462506612 cert140 = true := by
  decide +kernel
/-- The coverage subtree at node 114; `checked114` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert114 : Certificate 149 598 1126 := .split ⟨98, of_decide_eq_true rfl⟩ cert115 cert140
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked114 : Certificate.checkMask projection candidates clauses 594456794479618908118733412169450636865700864 348544849116384769979541380052144462506612 cert114 = true := by
  exact Certificate.checkMask_split projection candidates clauses 594456794479618908118733412169450636865700864 348544849116384769979541380052144462506612 594456794479619225031383469226801011041502208 348544849116701682629598437402518638307956 ⟨98, of_decide_eq_true rfl⟩ cert115 cert140 (by decide +kernel) checked115 checked140
/-- The coverage subtree at node 141; `checked141` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert141 : Certificate 149 598 1126 := (.reject ⟨406, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked141 : Certificate.checkMask projection candidates clauses 594456794479618908118733414475293646079394816 348544849116384769979539074209135248812660 cert141 = true := by
  decide +kernel
/-- The coverage subtree at node 113; `checked113` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert113 : Certificate 149 598 1126 := .split ⟨61, of_decide_eq_true rfl⟩ cert114 cert141
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked113 : Certificate.checkMask projection candidates clauses 594456794479618908118733412169450636865700864 348544849116384769979539074209135248812660 cert113 = true := by
  exact Certificate.checkMask_split projection candidates clauses 594456794479618908118733412169450636865700864 348544849116384769979539074209135248812660 594456794479618908118733414475293646079394816 348544849116384769979541380052144462506612 ⟨61, of_decide_eq_true rfl⟩ cert114 cert141 (by decide +kernel) checked114 checked141
/-- The coverage subtree at node 142; `checked142` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert142 : Certificate 149 598 1126 := (.reject ⟨176, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked142 : Certificate.checkMask projection candidates clauses 594456794479618908118733412169450637402571776 348544849116384769979539074209134711941748 cert142 = true := by
  decide +kernel
/-- The coverage subtree at node 112; `checked112` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert112 : Certificate 149 598 1126 := .split ⟨29, of_decide_eq_true rfl⟩ cert113 cert142
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked112 : Certificate.checkMask projection candidates clauses 594456794479618908118733412169450636865700864 348544849116384769979539074209134711941748 cert112 = true := by
  exact Certificate.checkMask_split projection candidates clauses 594456794479618908118733412169450636865700864 348544849116384769979539074209134711941748 594456794479618908118733412169450637402571776 348544849116384769979539074209135248812660 ⟨29, of_decide_eq_true rfl⟩ cert113 cert142 (by decide +kernel) checked113 checked142
/-- The coverage subtree at node 143; `checked143` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert143 : Certificate 149 598 1126 := (.reject ⟨0, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked143 : Certificate.checkMask projection candidates clauses 594456794479618908118733412169450636865700868 348544849116384769979539074209134711941744 cert143 = true := by
  decide +kernel
/-- The coverage subtree at node 111; `checked111` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert111 : Certificate 149 598 1126 := .split ⟨2, of_decide_eq_true rfl⟩ cert112 cert143
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked111 : Certificate.checkMask projection candidates clauses 594456794479618908118733412169450636865700864 348544849116384769979539074209134711941744 cert111 = true := by
  exact Certificate.checkMask_split projection candidates clauses 594456794479618908118733412169450636865700864 348544849116384769979539074209134711941744 594456794479618908118733412169450636865700868 348544849116384769979539074209134711941748 ⟨2, of_decide_eq_true rfl⟩ cert112 cert143 (by decide +kernel) checked112 checked143
/-- The coverage subtree at node 155; `checked155` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert155 : Certificate 149 598 1126 := (.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨23, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨583, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨114, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨135, of_decide_eq_true rfl⟩
(.reject ⟨725, of_decide_eq_true rfl⟩)
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨58, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨844, of_decide_eq_true rfl⟩)
(.split ⟨8, of_decide_eq_true rfl⟩
(.reject ⟨845, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨846, of_decide_eq_true rfl⟩)
(.split ⟨57, of_decide_eq_true rfl⟩
(.reject ⟨368, of_decide_eq_true rfl⟩)
(.split ⟨131, of_decide_eq_true rfl⟩
(.reject ⟨848, of_decide_eq_true rfl⟩)
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨849, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨850, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1, of_decide_eq_true rfl⟩)
(.accept ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨43, of_decide_eq_true rfl⟩)
(.accept ⟨46, of_decide_eq_true rfl⟩)))
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨884, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨109, of_decide_eq_true rfl⟩)
(.accept ⟨112, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨146, of_decide_eq_true rfl⟩)
(.accept ⟨149, of_decide_eq_true rfl⟩)))))
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨7, of_decide_eq_true rfl⟩)
(.accept ⟨9, of_decide_eq_true rfl⟩))
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨884, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨115, of_decide_eq_true rfl⟩)
(.accept ⟨117, of_decide_eq_true rfl⟩))))
(.reject ⟨174, of_decide_eq_true rfl⟩))
(.reject ⟨173, of_decide_eq_true rfl⟩)))
(.reject ⟨748, of_decide_eq_true rfl⟩))
(.reject ⟨32, of_decide_eq_true rfl⟩))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.reject ⟨851, of_decide_eq_true rfl⟩)))
(.reject ⟨640, of_decide_eq_true rfl⟩))))))))
(.reject ⟨176, of_decide_eq_true rfl⟩))
(.reject ⟨1, of_decide_eq_true rfl⟩))
(.reject ⟨843, of_decide_eq_true rfl⟩))
(.reject ⟨567, of_decide_eq_true rfl⟩))))
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨14, of_decide_eq_true rfl⟩)
(.accept ⟨17, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨49, of_decide_eq_true rfl⟩)
(.accept ⟨52, of_decide_eq_true rfl⟩)))
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨884, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨122, of_decide_eq_true rfl⟩)
(.accept ⟨125, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨152, of_decide_eq_true rfl⟩)
(.accept ⟨155, of_decide_eq_true rfl⟩)))))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.accept ⟨20, of_decide_eq_true rfl⟩)
(.accept ⟨128, of_decide_eq_true rfl⟩))
(.reject ⟨174, of_decide_eq_true rfl⟩))
(.reject ⟨173, of_decide_eq_true rfl⟩)))
(.reject ⟨724, of_decide_eq_true rfl⟩))
(.reject ⟨362, of_decide_eq_true rfl⟩)))
(.reject ⟨636, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨722, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨23, of_decide_eq_true rfl⟩)
(.accept ⟨27, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨31, of_decide_eq_true rfl⟩)
(.accept ⟨35, of_decide_eq_true rfl⟩)))
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨55, of_decide_eq_true rfl⟩)
(.accept ⟨59, of_decide_eq_true rfl⟩))
(.reject ⟨637, of_decide_eq_true rfl⟩)))
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨884, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨131, of_decide_eq_true rfl⟩)
(.accept ⟨134, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨137, of_decide_eq_true rfl⟩)
(.accept ⟨140, of_decide_eq_true rfl⟩)))
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨158, of_decide_eq_true rfl⟩)
(.accept ⟨161, of_decide_eq_true rfl⟩))
(.reject ⟨637, of_decide_eq_true rfl⟩)))))
(.reject ⟨724, of_decide_eq_true rfl⟩)))
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.reject ⟨175, of_decide_eq_true rfl⟩)))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨718, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨719, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨144, of_decide_eq_true rfl⟩
(.accept ⟨63, of_decide_eq_true rfl⟩)
(.reject ⟨835, of_decide_eq_true rfl⟩)))
(.reject ⟨720, of_decide_eq_true rfl⟩))
(.reject ⟨637, of_decide_eq_true rfl⟩)))
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.reject ⟨175, of_decide_eq_true rfl⟩)))
(.reject ⟨107, of_decide_eq_true rfl⟩)))
(.reject ⟨339, of_decide_eq_true rfl⟩))
(.reject ⟨183, of_decide_eq_true rfl⟩))
(.reject ⟨111, of_decide_eq_true rfl⟩))
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨408, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨409, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨636, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨719, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨67, of_decide_eq_true rfl⟩)
(.accept ⟨69, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨78, of_decide_eq_true rfl⟩)
(.accept ⟨80, of_decide_eq_true rfl⟩)))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨339, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨71, of_decide_eq_true rfl⟩)
(.accept ⟨82, of_decide_eq_true rfl⟩))))
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨434, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨89, of_decide_eq_true rfl⟩)
(.accept ⟨91, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨339, of_decide_eq_true rfl⟩)
(.accept ⟨93, of_decide_eq_true rfl⟩)))))
(.reject ⟨835, of_decide_eq_true rfl⟩)))
(.reject ⟨720, of_decide_eq_true rfl⟩)))
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.reject ⟨175, of_decide_eq_true rfl⟩))))))
(.reject ⟨330, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨106, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨114, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.accept ⟨99, of_decide_eq_true rfl⟩)
(.reject ⟨333, of_decide_eq_true rfl⟩))
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.accept ⟨103, of_decide_eq_true rfl⟩)
(.accept ⟨105, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩)))
(.reject ⟨718, of_decide_eq_true rfl⟩))
(.reject ⟨173, of_decide_eq_true rfl⟩))
(.reject ⟨123, of_decide_eq_true rfl⟩))
(.reject ⟨109, of_decide_eq_true rfl⟩)))
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨114, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨884, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨135, of_decide_eq_true rfl⟩
(.reject ⟨725, of_decide_eq_true rfl⟩)
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨58, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨844, of_decide_eq_true rfl⟩)
(.split ⟨8, of_decide_eq_true rfl⟩
(.reject ⟨845, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨846, of_decide_eq_true rfl⟩)
(.split ⟨57, of_decide_eq_true rfl⟩
(.reject ⟨368, of_decide_eq_true rfl⟩)
(.split ⟨131, of_decide_eq_true rfl⟩
(.reject ⟨848, of_decide_eq_true rfl⟩)
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨849, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨850, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨164, of_decide_eq_true rfl⟩)
(.accept ⟨167, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨189, of_decide_eq_true rfl⟩)
(.accept ⟨192, of_decide_eq_true rfl⟩)))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.accept ⟨170, of_decide_eq_true rfl⟩)
(.reject ⟨174, of_decide_eq_true rfl⟩))
(.reject ⟨173, of_decide_eq_true rfl⟩)))
(.reject ⟨748, of_decide_eq_true rfl⟩))
(.reject ⟨32, of_decide_eq_true rfl⟩))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.reject ⟨851, of_decide_eq_true rfl⟩)))
(.reject ⟨640, of_decide_eq_true rfl⟩))))))))
(.reject ⟨176, of_decide_eq_true rfl⟩))
(.reject ⟨1, of_decide_eq_true rfl⟩))
(.reject ⟨843, of_decide_eq_true rfl⟩))
(.reject ⟨567, of_decide_eq_true rfl⟩))))
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨174, of_decide_eq_true rfl⟩)
(.accept ⟨177, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨195, of_decide_eq_true rfl⟩)
(.accept ⟨198, of_decide_eq_true rfl⟩)))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.accept ⟨180, of_decide_eq_true rfl⟩)
(.reject ⟨174, of_decide_eq_true rfl⟩))
(.reject ⟨173, of_decide_eq_true rfl⟩)))
(.reject ⟨724, of_decide_eq_true rfl⟩)))
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨722, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨183, of_decide_eq_true rfl⟩)
(.accept ⟨186, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨201, of_decide_eq_true rfl⟩)
(.accept ⟨204, of_decide_eq_true rfl⟩)))
(.reject ⟨724, of_decide_eq_true rfl⟩)))
(.reject ⟨175, of_decide_eq_true rfl⟩))))
(.reject ⟨835, of_decide_eq_true rfl⟩))
(.reject ⟨337, of_decide_eq_true rfl⟩)))
(.reject ⟨338, of_decide_eq_true rfl⟩))
(.reject ⟨183, of_decide_eq_true rfl⟩))
(.reject ⟨140, of_decide_eq_true rfl⟩))
(.reject ⟨120, of_decide_eq_true rfl⟩))
(.reject ⟨111, of_decide_eq_true rfl⟩))
(.reject ⟨110, of_decide_eq_true rfl⟩))))
(.reject ⟨436, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨711, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.reject ⟨715, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨717, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.reject ⟨725, of_decide_eq_true rfl⟩)
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨58, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨844, of_decide_eq_true rfl⟩)
(.split ⟨8, of_decide_eq_true rfl⟩
(.reject ⟨845, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨846, of_decide_eq_true rfl⟩)
(.split ⟨57, of_decide_eq_true rfl⟩
(.reject ⟨368, of_decide_eq_true rfl⟩)
(.split ⟨131, of_decide_eq_true rfl⟩
(.reject ⟨848, of_decide_eq_true rfl⟩)
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨849, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨850, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨207, of_decide_eq_true rfl⟩)
(.accept ⟨210, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨213, of_decide_eq_true rfl⟩)
(.reject ⟨173, of_decide_eq_true rfl⟩)))
(.reject ⟨435, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨241, of_decide_eq_true rfl⟩)
(.accept ⟨244, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨247, of_decide_eq_true rfl⟩)
(.accept ⟨250, of_decide_eq_true rfl⟩)))
(.reject ⟨174, of_decide_eq_true rfl⟩)))
(.reject ⟨748, of_decide_eq_true rfl⟩))
(.reject ⟨32, of_decide_eq_true rfl⟩))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.reject ⟨851, of_decide_eq_true rfl⟩)))
(.reject ⟨640, of_decide_eq_true rfl⟩))))))))
(.reject ⟨176, of_decide_eq_true rfl⟩))
(.reject ⟨1, of_decide_eq_true rfl⟩))
(.reject ⟨843, of_decide_eq_true rfl⟩))
(.reject ⟨567, of_decide_eq_true rfl⟩)))
(.reject ⟨722, of_decide_eq_true rfl⟩)))
(.reject ⟨333, of_decide_eq_true rfl⟩))
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.accept ⟨217, of_decide_eq_true rfl⟩)
(.accept ⟨219, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.accept ⟨232, of_decide_eq_true rfl⟩)
(.accept ⟨234, of_decide_eq_true rfl⟩)))
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.accept ⟨223, of_decide_eq_true rfl⟩)
(.accept ⟨238, of_decide_eq_true rfl⟩))
(.reject ⟨327, of_decide_eq_true rfl⟩)))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.accept ⟨226, of_decide_eq_true rfl⟩)
(.accept ⟨228, of_decide_eq_true rfl⟩))
(.reject ⟨175, of_decide_eq_true rfl⟩))
(.reject ⟨173, of_decide_eq_true rfl⟩)))
(.reject ⟨435, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨253, of_decide_eq_true rfl⟩)
(.accept ⟨256, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨259, of_decide_eq_true rfl⟩)
(.accept ⟨262, of_decide_eq_true rfl⟩)))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨265, of_decide_eq_true rfl⟩)
(.accept ⟨268, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨271, of_decide_eq_true rfl⟩)
(.accept ⟨274, of_decide_eq_true rfl⟩))))
(.reject ⟨328, of_decide_eq_true rfl⟩))
(.reject ⟨174, of_decide_eq_true rfl⟩)))
(.reject ⟨724, of_decide_eq_true rfl⟩)))
(.reject ⟨835, of_decide_eq_true rfl⟩))))
(.reject ⟨140, of_decide_eq_true rfl⟩))
(.reject ⟨120, of_decide_eq_true rfl⟩))
(.reject ⟨111, of_decide_eq_true rfl⟩))
(.reject ⟨110, of_decide_eq_true rfl⟩)))
(.reject ⟨339, of_decide_eq_true rfl⟩))
(.reject ⟨187, of_decide_eq_true rfl⟩)))
(.reject ⟨644, of_decide_eq_true rfl⟩))
(.reject ⟨241, of_decide_eq_true rfl⟩))
(.reject ⟨68, of_decide_eq_true rfl⟩))
(.reject ⟨35, of_decide_eq_true rfl⟩))
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨65, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨66, of_decide_eq_true rfl⟩)
(.split ⟨144, of_decide_eq_true rfl⟩
(.reject ⟨105, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨583, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨114, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨135, of_decide_eq_true rfl⟩
(.reject ⟨725, of_decide_eq_true rfl⟩)
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨58, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨844, of_decide_eq_true rfl⟩)
(.split ⟨8, of_decide_eq_true rfl⟩
(.reject ⟨845, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨846, of_decide_eq_true rfl⟩)
(.split ⟨57, of_decide_eq_true rfl⟩
(.reject ⟨368, of_decide_eq_true rfl⟩)
(.split ⟨131, of_decide_eq_true rfl⟩
(.reject ⟨848, of_decide_eq_true rfl⟩)
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨849, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨850, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨277, of_decide_eq_true rfl⟩)
(.accept ⟨280, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨309, of_decide_eq_true rfl⟩)
(.accept ⟨312, of_decide_eq_true rfl⟩)))
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨395, of_decide_eq_true rfl⟩)
(.accept ⟨398, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨419, of_decide_eq_true rfl⟩)
(.accept ⟨422, of_decide_eq_true rfl⟩))))
(.reject ⟨748, of_decide_eq_true rfl⟩))
(.reject ⟨32, of_decide_eq_true rfl⟩))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.reject ⟨851, of_decide_eq_true rfl⟩)))
(.reject ⟨640, of_decide_eq_true rfl⟩))))))))
(.reject ⟨176, of_decide_eq_true rfl⟩))
(.reject ⟨1, of_decide_eq_true rfl⟩))
(.reject ⟨843, of_decide_eq_true rfl⟩))
(.reject ⟨567, of_decide_eq_true rfl⟩))))
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨283, of_decide_eq_true rfl⟩)
(.accept ⟨286, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨315, of_decide_eq_true rfl⟩)
(.accept ⟨318, of_decide_eq_true rfl⟩)))
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨401, of_decide_eq_true rfl⟩)
(.accept ⟨404, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨425, of_decide_eq_true rfl⟩)
(.accept ⟨428, of_decide_eq_true rfl⟩))))
(.reject ⟨724, of_decide_eq_true rfl⟩)))
(.reject ⟨636, of_decide_eq_true rfl⟩))
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨722, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨289, of_decide_eq_true rfl⟩)
(.accept ⟨293, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨297, of_decide_eq_true rfl⟩)
(.accept ⟨301, of_decide_eq_true rfl⟩)))
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨407, of_decide_eq_true rfl⟩)
(.accept ⟨410, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨413, of_decide_eq_true rfl⟩)
(.accept ⟨416, of_decide_eq_true rfl⟩))))
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨321, of_decide_eq_true rfl⟩)
(.accept ⟨325, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨431, of_decide_eq_true rfl⟩)
(.accept ⟨434, of_decide_eq_true rfl⟩)))
(.reject ⟨637, of_decide_eq_true rfl⟩)))
(.reject ⟨724, of_decide_eq_true rfl⟩))))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨718, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨719, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.accept ⟨329, of_decide_eq_true rfl⟩)
(.accept ⟨437, of_decide_eq_true rfl⟩)))
(.reject ⟨720, of_decide_eq_true rfl⟩))
(.reject ⟨637, of_decide_eq_true rfl⟩))))
(.reject ⟨107, of_decide_eq_true rfl⟩)))
(.reject ⟨429, of_decide_eq_true rfl⟩))
(.reject ⟨241, of_decide_eq_true rfl⟩))
(.reject ⟨397, of_decide_eq_true rfl⟩))
(.reject ⟨339, of_decide_eq_true rfl⟩))
(.reject ⟨183, of_decide_eq_true rfl⟩))
(.reject ⟨111, of_decide_eq_true rfl⟩))
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨408, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨409, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨636, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨719, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨333, of_decide_eq_true rfl⟩)
(.accept ⟨335, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨344, of_decide_eq_true rfl⟩)
(.accept ⟨346, of_decide_eq_true rfl⟩)))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨339, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨337, of_decide_eq_true rfl⟩)
(.accept ⟨348, of_decide_eq_true rfl⟩))))
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨434, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨355, of_decide_eq_true rfl⟩)
(.accept ⟨357, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨339, of_decide_eq_true rfl⟩)
(.accept ⟨359, of_decide_eq_true rfl⟩)))))
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨365, of_decide_eq_true rfl⟩)
(.accept ⟨367, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨374, of_decide_eq_true rfl⟩)
(.accept ⟨376, of_decide_eq_true rfl⟩)))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨339, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨369, of_decide_eq_true rfl⟩)
(.accept ⟨378, of_decide_eq_true rfl⟩))))
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨434, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨383, of_decide_eq_true rfl⟩)
(.accept ⟨385, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨339, of_decide_eq_true rfl⟩)
(.accept ⟨387, of_decide_eq_true rfl⟩)))))
(.reject ⟨398, of_decide_eq_true rfl⟩)))
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨440, of_decide_eq_true rfl⟩)
(.accept ⟨442, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨446, of_decide_eq_true rfl⟩)
(.accept ⟨448, of_decide_eq_true rfl⟩)))
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨452, of_decide_eq_true rfl⟩)
(.accept ⟨454, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨458, of_decide_eq_true rfl⟩)
(.accept ⟨460, of_decide_eq_true rfl⟩)))
(.reject ⟨398, of_decide_eq_true rfl⟩)))
(.reject ⟨431, of_decide_eq_true rfl⟩))
(.reject ⟨338, of_decide_eq_true rfl⟩)))
(.reject ⟨644, of_decide_eq_true rfl⟩))
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨241, of_decide_eq_true rfl⟩)
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨502, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨427, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨429, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨434, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨464, of_decide_eq_true rfl⟩)
(.accept ⟨466, of_decide_eq_true rfl⟩))))
(.reject ⟨338, of_decide_eq_true rfl⟩))))
(.reject ⟨398, of_decide_eq_true rfl⟩)))))
(.reject ⟨720, of_decide_eq_true rfl⟩))))))))
(.reject ⟨436, of_decide_eq_true rfl⟩))
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨711, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨114, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨135, of_decide_eq_true rfl⟩
(.reject ⟨725, of_decide_eq_true rfl⟩)
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨58, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨844, of_decide_eq_true rfl⟩)
(.split ⟨8, of_decide_eq_true rfl⟩
(.reject ⟨845, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨846, of_decide_eq_true rfl⟩)
(.split ⟨57, of_decide_eq_true rfl⟩
(.reject ⟨368, of_decide_eq_true rfl⟩)
(.split ⟨131, of_decide_eq_true rfl⟩
(.reject ⟨848, of_decide_eq_true rfl⟩)
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨849, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨850, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨473, of_decide_eq_true rfl⟩)
(.accept ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨435, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨507, of_decide_eq_true rfl⟩)
(.accept ⟨510, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨513, of_decide_eq_true rfl⟩)
(.accept ⟨516, of_decide_eq_true rfl⟩))))
(.reject ⟨748, of_decide_eq_true rfl⟩))
(.reject ⟨32, of_decide_eq_true rfl⟩))
(.reject ⟨852, of_decide_eq_true rfl⟩))
(.reject ⟨515, of_decide_eq_true rfl⟩))
(.reject ⟨851, of_decide_eq_true rfl⟩)))
(.reject ⟨640, of_decide_eq_true rfl⟩))))))))
(.reject ⟨176, of_decide_eq_true rfl⟩))
(.reject ⟨1, of_decide_eq_true rfl⟩))
(.reject ⟨843, of_decide_eq_true rfl⟩))
(.reject ⟨567, of_decide_eq_true rfl⟩)))
(.reject ⟨636, of_decide_eq_true rfl⟩))
(.reject ⟨722, of_decide_eq_true rfl⟩)))
(.reject ⟨333, of_decide_eq_true rfl⟩))
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.accept ⟨479, of_decide_eq_true rfl⟩)
(.accept ⟨481, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.accept ⟨488, of_decide_eq_true rfl⟩)
(.accept ⟨490, of_decide_eq_true rfl⟩)))
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.accept ⟨485, of_decide_eq_true rfl⟩)
(.accept ⟨495, of_decide_eq_true rfl⟩))
(.reject ⟨327, of_decide_eq_true rfl⟩)))
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨636, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨499, of_decide_eq_true rfl⟩)
(.accept ⟨503, of_decide_eq_true rfl⟩)))
(.reject ⟨335, of_decide_eq_true rfl⟩)))
(.reject ⟨435, of_decide_eq_true rfl⟩))
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨519, of_decide_eq_true rfl⟩)
(.accept ⟨522, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨525, of_decide_eq_true rfl⟩)
(.accept ⟨528, of_decide_eq_true rfl⟩)))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨531, of_decide_eq_true rfl⟩)
(.accept ⟨535, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨539, of_decide_eq_true rfl⟩)
(.accept ⟨543, of_decide_eq_true rfl⟩))))
(.reject ⟨637, of_decide_eq_true rfl⟩))
(.reject ⟨328, of_decide_eq_true rfl⟩)))
(.reject ⟨724, of_decide_eq_true rfl⟩)))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨718, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨719, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨547, of_decide_eq_true rfl⟩)
(.accept ⟨551, of_decide_eq_true rfl⟩)))
(.reject ⟨720, of_decide_eq_true rfl⟩))
(.reject ⟨637, of_decide_eq_true rfl⟩))
(.reject ⟨328, of_decide_eq_true rfl⟩))))
(.reject ⟨107, of_decide_eq_true rfl⟩)))
(.reject ⟨397, of_decide_eq_true rfl⟩))
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨408, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨409, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨636, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨719, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨555, of_decide_eq_true rfl⟩)
(.accept ⟨559, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨563, of_decide_eq_true rfl⟩)
(.accept ⟨567, of_decide_eq_true rfl⟩)))
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨571, of_decide_eq_true rfl⟩)
(.accept ⟨574, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨577, of_decide_eq_true rfl⟩)
(.accept ⟨580, of_decide_eq_true rfl⟩)))
(.reject ⟨398, of_decide_eq_true rfl⟩))))
(.reject ⟨720, of_decide_eq_true rfl⟩)))))
(.reject ⟨335, of_decide_eq_true rfl⟩))))
(.reject ⟨429, of_decide_eq_true rfl⟩))
(.reject ⟨431, of_decide_eq_true rfl⟩))
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨241, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨397, of_decide_eq_true rfl⟩)
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨408, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨409, of_decide_eq_true rfl⟩)
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨502, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨429, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨434, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨636, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨719, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨581, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨583, of_decide_eq_true rfl⟩)
(.accept ⟨586, of_decide_eq_true rfl⟩)))
(.reject ⟨720, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨398, of_decide_eq_true rfl⟩)))
(.reject ⟨329, of_decide_eq_true rfl⟩)))))
(.reject ⟨339, of_decide_eq_true rfl⟩))
(.reject ⟨187, of_decide_eq_true rfl⟩)))
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.reject ⟨172, of_decide_eq_true rfl⟩))))))
(.reject ⟨132, of_decide_eq_true rfl⟩))
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨91, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨131, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨147, of_decide_eq_true rfl⟩)
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨407, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.reject ⟨506, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨509, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨510, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨511, of_decide_eq_true rfl⟩)
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨583, of_decide_eq_true rfl⟩)
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨722, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨140, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨114, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.accept ⟨37, of_decide_eq_true rfl⟩)
(.accept ⟨142, of_decide_eq_true rfl⟩))
(.reject ⟨68, of_decide_eq_true rfl⟩))
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨65, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨66, of_decide_eq_true rfl⟩)
(.split ⟨144, of_decide_eq_true rfl⟩
(.reject ⟨105, of_decide_eq_true rfl⟩)
(.accept ⟨303, of_decide_eq_true rfl⟩)))))
(.reject ⟨409, of_decide_eq_true rfl⟩))
(.reject ⟨719, of_decide_eq_true rfl⟩))
(.reject ⟨508, of_decide_eq_true rfl⟩))
(.reject ⟨504, of_decide_eq_true rfl⟩))
(.reject ⟨429, of_decide_eq_true rfl⟩))
(.reject ⟨241, of_decide_eq_true rfl⟩))
(.reject ⟨90, of_decide_eq_true rfl⟩))
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨35, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨65, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨66, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨89, of_decide_eq_true rfl⟩)
(.split ⟨144, of_decide_eq_true rfl⟩
(.reject ⟨105, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨111, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨409, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨719, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.accept ⟨389, of_decide_eq_true rfl⟩)
(.reject ⟨502, of_decide_eq_true rfl⟩))
(.reject ⟨427, of_decide_eq_true rfl⟩))
(.split ⟨99, of_decide_eq_true rfl⟩
(.reject ⟨431, of_decide_eq_true rfl⟩)
(.accept ⟨468, of_decide_eq_true rfl⟩))))))))))))
(.reject ⟨875, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩)))))
(.reject ⟨327, of_decide_eq_true rfl⟩)))
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.reject ⟨175, of_decide_eq_true rfl⟩))))
(.reject ⟨436, of_decide_eq_true rfl⟩)))
(.reject ⟨339, of_decide_eq_true rfl⟩))
(.reject ⟨181, of_decide_eq_true rfl⟩))
(.reject ⟨157, of_decide_eq_true rfl⟩))
(.reject ⟨8, of_decide_eq_true rfl⟩))))))
(.reject ⟨773, of_decide_eq_true rfl⟩))
(.reject ⟨657, of_decide_eq_true rfl⟩))
(.reject ⟨656, of_decide_eq_true rfl⟩))
(.reject ⟨349, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked155 : Certificate.checkMask projection candidates clauses 594456794479618908118733412169450636999918592 89660416000656114183572368376115030117460592 cert155 = true := by
  decide +kernel
/-- The coverage subtree at node 156; `checked156` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert156 : Certificate 149 598 1126 := (.reject ⟨263, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked156 : Certificate.checkMask projection candidates clauses 594456794479618908118733412169455035046429696 89660416000656114183572368376110632070949488 cert156 = true := by
  decide +kernel
/-- The coverage subtree at node 154; `checked154` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert154 : Certificate 149 598 1126 := .split ⟨42, of_decide_eq_true rfl⟩ cert155 cert156
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked154 : Certificate.checkMask projection candidates clauses 594456794479618908118733412169450636999918592 89660416000656114183572368376110632070949488 cert154 = true := by
  exact Certificate.checkMask_split projection candidates clauses 594456794479618908118733412169450636999918592 89660416000656114183572368376110632070949488 594456794479618908118733412169455035046429696 89660416000656114183572368376115030117460592 ⟨42, of_decide_eq_true rfl⟩ cert155 cert156 (by decide +kernel) checked155 checked156
/-- The coverage subtree at node 157; `checked157` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert157 : Certificate 149 598 1126 := (.reject ⟨135, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked157 : Certificate.checkMask projection candidates clauses 594456794479618908118733412169450637016695808 89660416000656114183572368376110632054172272 cert157 = true := by
  decide +kernel
/-- The coverage subtree at node 153; `checked153` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert153 : Certificate 149 598 1126 := .split ⟨24, of_decide_eq_true rfl⟩ cert154 cert157
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked153 : Certificate.checkMask projection candidates clauses 594456794479618908118733412169450636999918592 89660416000656114183572368376110632054172272 cert153 = true := by
  exact Certificate.checkMask_split projection candidates clauses 594456794479618908118733412169450636999918592 89660416000656114183572368376110632054172272 594456794479618908118733412169450637016695808 89660416000656114183572368376110632070949488 ⟨24, of_decide_eq_true rfl⟩ cert154 cert157 (by decide +kernel) checked154 checked157
/-- The coverage subtree at node 158; `checked158` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert158 : Certificate 149 598 1126 := (.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨93, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨94, of_decide_eq_true rfl⟩)
(.split ⟨140, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨330, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨333, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨339, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨183, of_decide_eq_true rfl⟩)
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨110, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨65, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨66, of_decide_eq_true rfl⟩)
(.split ⟨144, of_decide_eq_true rfl⟩
(.reject ⟨105, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨408, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨409, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨536, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨537, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.reject ⟨431, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨434, of_decide_eq_true rfl⟩)
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨502, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨541, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.reject ⟨197, of_decide_eq_true rfl⟩)
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨542, of_decide_eq_true rfl⟩)
(.split ⟨24, of_decide_eq_true rfl⟩
(.reject ⟨545, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨636, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨696, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨435, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.accept ⟨591, of_decide_eq_true rfl⟩)
(.accept ⟨593, of_decide_eq_true rfl⟩))
(.reject ⟨720, of_decide_eq_true rfl⟩)))))))))))))))))
(.reject ⟨172, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨140, of_decide_eq_true rfl⟩)))
(.reject ⟨96, of_decide_eq_true rfl⟩))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked158 : Certificate.checkMask projection candidates clauses 594456794479618909356673451454830911899042816 89660416000656112945632329090730357155048048 cert158 = true := by
  decide +kernel
/-- The coverage subtree at node 152; `checked152` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert152 : Certificate 149 598 1126 := .split ⟨90, of_decide_eq_true rfl⟩ cert153 cert158
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked152 : Certificate.checkMask projection candidates clauses 594456794479618908118733412169450636999918592 89660416000656112945632329090730357155048048 cert152 = true := by
  exact Certificate.checkMask_split projection candidates clauses 594456794479618908118733412169450636999918592 89660416000656112945632329090730357155048048 594456794479618909356673451454830911899042816 89660416000656114183572368376110632054172272 ⟨90, of_decide_eq_true rfl⟩ cert153 cert158 (by decide +kernel) checked153 checked158
/-- The coverage subtree at node 159; `checked159` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert159 : Certificate 149 598 1126 := (.reject ⟨855, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked159 : Certificate.checkMask projection candidates clauses 594543906765550668365380036068953169662051328 89573303714724352698985705191227824492915312 cert159 = true := by
  decide +kernel
/-- The coverage subtree at node 151; `checked151` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert151 : Certificate 149 598 1126 := .split ⟨136, of_decide_eq_true rfl⟩ cert152 cert159
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked151 : Certificate.checkMask projection candidates clauses 594456794479618908118733412169450636999918592 89573303714724352698985705191227824492915312 cert151 = true := by
  exact Certificate.checkMask_split projection candidates clauses 594456794479618908118733412169450636999918592 89573303714724352698985705191227824492915312 594543906765550668365380036068953169662051328 89660416000656112945632329090730357155048048 ⟨136, of_decide_eq_true rfl⟩ cert152 cert159 (by decide +kernel) checked152 checked159
/-- The coverage subtree at node 160; `checked160` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert160 : Certificate 149 598 1126 := (.reject ⟨489, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked160 : Certificate.checkMask projection candidates clauses 594456794479618908118733412169450637000967168 89573303714724352698985705191227824491866736 cert160 = true := by
  decide +kernel
/-- The coverage subtree at node 150; `checked150` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert150 : Certificate 149 598 1126 := .split ⟨20, of_decide_eq_true rfl⟩ cert151 cert160
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked150 : Certificate.checkMask projection candidates clauses 594456794479618908118733412169450636999918592 89573303714724352698985705191227824491866736 cert150 = true := by
  exact Certificate.checkMask_split projection candidates clauses 594456794479618908118733412169450636999918592 89573303714724352698985705191227824491866736 594456794479618908118733412169450637000967168 89573303714724352698985705191227824492915312 ⟨20, of_decide_eq_true rfl⟩ cert151 cert160 (by decide +kernel) checked151 checked160
/-- The coverage subtree at node 161; `checked161` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert161 : Certificate 149 598 1126 := (.reject ⟨356, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked161 : Certificate.checkMask projection candidates clauses 594456794479618908118733412170576536906761216 89573303714724352698985705190101924585024112 cert161 = true := by
  decide +kernel
/-- The coverage subtree at node 149; `checked149` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert149 : Certificate 149 598 1126 := .split ⟨50, of_decide_eq_true rfl⟩ cert150 cert161
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked149 : Certificate.checkMask projection candidates clauses 594456794479618908118733412169450636999918592 89573303714724352698985705190101924585024112 cert149 = true := by
  exact Certificate.checkMask_split projection candidates clauses 594456794479618908118733412169450636999918592 89573303714724352698985705190101924585024112 594456794479618908118733412170576536906761216 89573303714724352698985705191227824491866736 ⟨50, of_decide_eq_true rfl⟩ cert150 cert161 (by decide +kernel) checked150 checked161
/-- The coverage subtree at node 162; `checked162` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert162 : Certificate 149 598 1126 := (.reject ⟨171, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked162 : Certificate.checkMask projection candidates clauses 683659775273741400684876285260044083023840256 370322920601860132842832099508478561102448 cert162 = true := by
  decide +kernel
/-- The coverage subtree at node 148; `checked148` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert148 : Certificate 149 598 1126 := .split ⟨146, of_decide_eq_true rfl⟩ cert149 cert162
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked148 : Certificate.checkMask projection candidates clauses 594456794479618908118733412169450636999918592 370322920601860132842832099508478561102448 cert148 = true := by
  exact Certificate.checkMask_split projection candidates clauses 594456794479618908118733412169450636999918592 370322920601860132842832099508478561102448 683659775273741400684876285260044083023840256 89573303714724352698985705190101924585024112 ⟨146, of_decide_eq_true rfl⟩ cert149 cert162 (by decide +kernel) checked149 checked162
/-- The coverage subtree at node 163; `checked163` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert163 : Certificate 149 598 1126 := (.reject ⟨169, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked163 : Certificate.checkMask projection candidates clauses 594478572551101848180395068144326270165451776 348544849118920071181176124632845395569264 cert163 = true := by
  decide +kernel
/-- The coverage subtree at node 147; `checked147` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert147 : Certificate 149 598 1126 := .split ⟨134, of_decide_eq_true rfl⟩ cert148 cert163
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked147 : Certificate.checkMask projection candidates clauses 594456794479618908118733412169450636999918592 348544849118920071181176124632845395569264 cert147 = true := by
  exact Certificate.checkMask_split projection candidates clauses 594456794479618908118733412169450636999918592 348544849118920071181176124632845395569264 594478572551101848180395068144326270165451776 370322920601860132842832099508478561102448 ⟨134, of_decide_eq_true rfl⟩ cert148 cert163 (by decide +kernel) checked148 checked163
/-- The coverage subtree at node 164; `checked164` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert164 : Certificate 149 598 1126 := (.reject ⟨168, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked164 : Certificate.checkMask projection candidates clauses 594456794479621443419933868628253630406329344 348544849116384769980719665829851989158512 cert164 = true := by
  decide +kernel
/-- The coverage subtree at node 146; `checked146` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert146 : Certificate 149 598 1126 := .split ⟨101, of_decide_eq_true rfl⟩ cert147 cert164
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked146 : Certificate.checkMask projection candidates clauses 594456794479618908118733412169450636999918592 348544849116384769980719665829851989158512 cert146 = true := by
  exact Certificate.checkMask_split projection candidates clauses 594456794479618908118733412169450636999918592 348544849116384769980719665829851989158512 594456794479621443419933868628253630406329344 348544849118920071181176124632845395569264 ⟨101, of_decide_eq_true rfl⟩ cert147 cert164 (by decide +kernel) checked147 checked164
/-- The coverage subtree at node 165; `checked165` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert165 : Certificate 149 598 1126 := (.reject ⟨167, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked165 : Certificate.checkMask projection candidates clauses 594456794479618908118734592761071354411222016 348544849116384769979539074209134577855088 cert165 = true := by
  decide +kernel
/-- The coverage subtree at node 145; `checked145` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert145 : Certificate 149 598 1126 := .split ⟨70, of_decide_eq_true rfl⟩ cert146 cert165
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked145 : Certificate.checkMask projection candidates clauses 594456794479618908118733412169450636999918592 348544849116384769979539074209134577855088 cert145 = true := by
  exact Certificate.checkMask_split projection candidates clauses 594456794479618908118733412169450636999918592 348544849116384769979539074209134577855088 594456794479618908118734592761071354411222016 348544849116384769980719665829851989158512 ⟨70, of_decide_eq_true rfl⟩ cert146 cert165 (by decide +kernel) checked146 checked165
/-- The coverage subtree at node 166; `checked166` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert166 : Certificate 149 598 1126 := (.reject ⟨156, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked166 : Certificate.checkMask projection candidates clauses 594456794479618908118733412169450637000049664 348544849116384769979539074209134577724016 cert166 = true := by
  decide +kernel
/-- The coverage subtree at node 144; `checked144` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert144 : Certificate 149 598 1126 := .split ⟨17, of_decide_eq_true rfl⟩ cert145 cert166
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked144 : Certificate.checkMask projection candidates clauses 594456794479618908118733412169450636999918592 348544849116384769979539074209134577724016 cert144 = true := by
  exact Certificate.checkMask_split projection candidates clauses 594456794479618908118733412169450636999918592 348544849116384769979539074209134577724016 594456794479618908118733412169450637000049664 348544849116384769979539074209134577855088 ⟨17, of_decide_eq_true rfl⟩ cert145 cert166 (by decide +kernel) checked145 checked166
/-- The coverage subtree at node 110; `checked110` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert110 : Certificate 149 598 1126 := .split ⟨27, of_decide_eq_true rfl⟩ cert111 cert144
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked110 : Certificate.checkMask projection candidates clauses 594456794479618908118733412169450636865700864 348544849116384769979539074209134577724016 cert110 = true := by
  exact Certificate.checkMask_split projection candidates clauses 594456794479618908118733412169450636865700864 348544849116384769979539074209134577724016 594456794479618908118733412169450636999918592 348544849116384769979539074209134711941744 ⟨27, of_decide_eq_true rfl⟩ cert111 cert144 (by decide +kernel) checked111 checked144
/-- The coverage subtree at node 167; `checked167` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert167 : Certificate 149 598 1126 := (.reject ⟨365, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked167 : Certificate.checkMask projection candidates clauses 594456794479618908118733412173954236493071360 348544849116384769979539069705534950353520 cert167 = true := by
  decide +kernel
/-- The coverage subtree at node 109; `checked109` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert109 : Certificate 149 598 1126 := .split ⟨52, of_decide_eq_true rfl⟩ cert110 cert167
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked109 : Certificate.checkMask projection candidates clauses 594456794479618908118733412169450636865700864 348544849116384769979539069705534950353520 cert109 = true := by
  exact Certificate.checkMask_split projection candidates clauses 594456794479618908118733412169450636865700864 348544849116384769979539069705534950353520 594456794479618908118733412173954236493071360 348544849116384769979539074209134577724016 ⟨52, of_decide_eq_true rfl⟩ cert110 cert167 (by decide +kernel) checked110 checked167
/-- The coverage subtree at node 168; `checked168` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert168 : Certificate 149 598 1126 := (.reject ⟨24, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked168 : Certificate.checkMask projection candidates clauses 594456794479618908118733412169450636865700896 348544849116384769979539069705534950353488 cert168 = true := by
  decide +kernel
/-- The coverage subtree at node 108; `checked108` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert108 : Certificate 149 598 1126 := .split ⟨5, of_decide_eq_true rfl⟩ cert109 cert168
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked108 : Certificate.checkMask projection candidates clauses 594456794479618908118733412169450636865700864 348544849116384769979539069705534950353488 cert108 = true := by
  exact Certificate.checkMask_split projection candidates clauses 594456794479618908118733412169450636865700864 348544849116384769979539069705534950353488 594456794479618908118733412169450636865700896 348544849116384769979539069705534950353520 ⟨5, of_decide_eq_true rfl⟩ cert109 cert168 (by decide +kernel) checked109 checked168
/-- The coverage subtree at node 169; `checked169` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert169 : Certificate 149 598 1126 := (.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨101, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨46, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨73, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨87, of_decide_eq_true rfl⟩
(.split ⟨146, of_decide_eq_true rfl⟩
(.reject ⟨618, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.reject ⟨679, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨134, of_decide_eq_true rfl⟩
(.reject ⟨689, of_decide_eq_true rfl⟩)
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨722, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨66, of_decide_eq_true rfl⟩
(.reject ⟨826, of_decide_eq_true rfl⟩)
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨838, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨729, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.reject ⟨290, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨572, of_decide_eq_true rfl⟩)
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨840, of_decide_eq_true rfl⟩)
(.split ⟨135, of_decide_eq_true rfl⟩
(.reject ⟨634, of_decide_eq_true rfl⟩)
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨58, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨844, of_decide_eq_true rfl⟩)
(.split ⟨8, of_decide_eq_true rfl⟩
(.reject ⟨845, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨846, of_decide_eq_true rfl⟩)
(.split ⟨57, of_decide_eq_true rfl⟩
(.reject ⟨368, of_decide_eq_true rfl⟩)
(.split ⟨131, of_decide_eq_true rfl⟩
(.reject ⟨848, of_decide_eq_true rfl⟩)
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨849, of_decide_eq_true rfl⟩)
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨850, of_decide_eq_true rfl⟩)
(.split ⟨140, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨891, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨893, of_decide_eq_true rfl⟩)
(.split ⟨136, of_decide_eq_true rfl⟩
(.reject ⟨896, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨583, of_decide_eq_true rfl⟩)
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨23, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨114, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.accept ⟨25, of_decide_eq_true rfl⟩)
(.accept ⟨33, of_decide_eq_true rfl⟩))
(.reject ⟨19, of_decide_eq_true rfl⟩))
(.split ⟨103, of_decide_eq_true rfl⟩
(.accept ⟨29, of_decide_eq_true rfl⟩)
(.accept ⟨40, of_decide_eq_true rfl⟩)))
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨57, of_decide_eq_true rfl⟩)
(.accept ⟨61, of_decide_eq_true rfl⟩))
(.reject ⟨637, of_decide_eq_true rfl⟩)))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨719, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.accept ⟨65, of_decide_eq_true rfl⟩)
(.reject ⟨637, of_decide_eq_true rfl⟩)))
(.reject ⟨19, of_decide_eq_true rfl⟩))
(.reject ⟨107, of_decide_eq_true rfl⟩)))
(.reject ⟨339, of_decide_eq_true rfl⟩))
(.reject ⟨183, of_decide_eq_true rfl⟩))
(.reject ⟨111, of_decide_eq_true rfl⟩))
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨408, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨409, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨719, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨75, of_decide_eq_true rfl⟩)
(.accept ⟨86, of_decide_eq_true rfl⟩))
(.reject ⟨186, of_decide_eq_true rfl⟩))
(.reject ⟨112, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨339, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.accept ⟨76, of_decide_eq_true rfl⟩)
(.reject ⟨434, of_decide_eq_true rfl⟩))
(.reject ⟨19, of_decide_eq_true rfl⟩))
(.split ⟨74, of_decide_eq_true rfl⟩
(.accept ⟨87, of_decide_eq_true rfl⟩)
(.accept ⟨97, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨132, of_decide_eq_true rfl⟩))
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨91, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨510, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨511, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.accept ⟨41, of_decide_eq_true rfl⟩)
(.reject ⟨409, of_decide_eq_true rfl⟩))
(.reject ⟨719, of_decide_eq_true rfl⟩))))
(.reject ⟨508, of_decide_eq_true rfl⟩))
(.reject ⟨339, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩)))
(.reject ⟨90, of_decide_eq_true rfl⟩)))
(.reject ⟨692, of_decide_eq_true rfl⟩))
(.reject ⟨71, of_decide_eq_true rfl⟩))
(.reject ⟨68, of_decide_eq_true rfl⟩))
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨65, of_decide_eq_true rfl⟩)
(.split ⟨144, of_decide_eq_true rfl⟩
(.reject ⟨105, of_decide_eq_true rfl⟩)
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨23, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨114, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.accept ⟨291, of_decide_eq_true rfl⟩)
(.accept ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨19, of_decide_eq_true rfl⟩))
(.split ⟨103, of_decide_eq_true rfl⟩
(.accept ⟨295, of_decide_eq_true rfl⟩)
(.accept ⟨306, of_decide_eq_true rfl⟩)))
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨323, of_decide_eq_true rfl⟩)
(.accept ⟨327, of_decide_eq_true rfl⟩))
(.reject ⟨637, of_decide_eq_true rfl⟩)))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨719, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.accept ⟨331, of_decide_eq_true rfl⟩)
(.reject ⟨637, of_decide_eq_true rfl⟩)))
(.reject ⟨19, of_decide_eq_true rfl⟩))
(.reject ⟨107, of_decide_eq_true rfl⟩)))
(.reject ⟨339, of_decide_eq_true rfl⟩))
(.reject ⟨183, of_decide_eq_true rfl⟩))
(.reject ⟨111, of_decide_eq_true rfl⟩))
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨408, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨409, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨719, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨341, of_decide_eq_true rfl⟩)
(.accept ⟨352, of_decide_eq_true rfl⟩))
(.reject ⟨186, of_decide_eq_true rfl⟩))
(.reject ⟨112, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨339, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.accept ⟨342, of_decide_eq_true rfl⟩)
(.reject ⟨434, of_decide_eq_true rfl⟩))
(.reject ⟨19, of_decide_eq_true rfl⟩))
(.split ⟨74, of_decide_eq_true rfl⟩
(.accept ⟨353, of_decide_eq_true rfl⟩)
(.accept ⟨363, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨132, of_decide_eq_true rfl⟩))
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨91, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨510, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨511, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.accept ⟨307, of_decide_eq_true rfl⟩)
(.reject ⟨409, of_decide_eq_true rfl⟩))
(.reject ⟨719, of_decide_eq_true rfl⟩))))
(.reject ⟨508, of_decide_eq_true rfl⟩))
(.reject ⟨339, of_decide_eq_true rfl⟩))
(.reject ⟨185, of_decide_eq_true rfl⟩)))
(.reject ⟨90, of_decide_eq_true rfl⟩)))))))
(.reject ⟨436, of_decide_eq_true rfl⟩))
(.reject ⟨711, of_decide_eq_true rfl⟩))
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨144, of_decide_eq_true rfl⟩
(.reject ⟨106, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨83, of_decide_eq_true rfl⟩
(.split ⟨23, of_decide_eq_true rfl⟩
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨669, of_decide_eq_true rfl⟩)
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨692, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨65, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨114, of_decide_eq_true rfl⟩
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨493, of_decide_eq_true rfl⟩)
(.accept ⟨497, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨501, of_decide_eq_true rfl⟩)
(.accept ⟨505, of_decide_eq_true rfl⟩)))
(.reject ⟨719, of_decide_eq_true rfl⟩))
(.reject ⟨435, of_decide_eq_true rfl⟩))
(.split ⟨103, of_decide_eq_true rfl⟩
(.split ⟨114, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨533, of_decide_eq_true rfl⟩)
(.accept ⟨537, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨541, of_decide_eq_true rfl⟩)
(.accept ⟨545, of_decide_eq_true rfl⟩)))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨549, of_decide_eq_true rfl⟩)
(.accept ⟨553, of_decide_eq_true rfl⟩))
(.reject ⟨107, of_decide_eq_true rfl⟩)))
(.reject ⟨637, of_decide_eq_true rfl⟩)))
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨408, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨409, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨719, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨557, of_decide_eq_true rfl⟩)
(.accept ⟨561, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨565, of_decide_eq_true rfl⟩)
(.accept ⟨569, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨132, of_decide_eq_true rfl⟩))
(.reject ⟨504, of_decide_eq_true rfl⟩))
(.reject ⟨186, of_decide_eq_true rfl⟩))
(.reject ⟨112, of_decide_eq_true rfl⟩))
(.reject ⟨338, of_decide_eq_true rfl⟩)))
(.reject ⟨18, of_decide_eq_true rfl⟩))))))
(.reject ⟨876, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨843, of_decide_eq_true rfl⟩))
(.reject ⟨567, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨773, of_decide_eq_true rfl⟩))
(.reject ⟨762, of_decide_eq_true rfl⟩))
(.reject ⟨752, of_decide_eq_true rfl⟩))
(.reject ⟨745, of_decide_eq_true rfl⟩))
(.reject ⟨724, of_decide_eq_true rfl⟩))))
(.reject ⟨687, of_decide_eq_true rfl⟩))
(.reject ⟨681, of_decide_eq_true rfl⟩)))
(.reject ⟨664, of_decide_eq_true rfl⟩))
(.reject ⟨657, of_decide_eq_true rfl⟩))
(.reject ⟨653, of_decide_eq_true rfl⟩))
(.reject ⟨370, of_decide_eq_true rfl⟩))
(.reject ⟨652, of_decide_eq_true rfl⟩))
(.reject ⟨650, of_decide_eq_true rfl⟩))
(.reject ⟨638, of_decide_eq_true rfl⟩))
(.reject ⟨527, of_decide_eq_true rfl⟩)))
(.reject ⟨419, of_decide_eq_true rfl⟩))
(.reject ⟨517, of_decide_eq_true rfl⟩))
(.reject ⟨9, of_decide_eq_true rfl⟩))
(.reject ⟨60, of_decide_eq_true rfl⟩))
(.reject ⟨447, of_decide_eq_true rfl⟩))
(.reject ⟨430, of_decide_eq_true rfl⟩))
(.reject ⟨420, of_decide_eq_true rfl⟩))
(.reject ⟨406, of_decide_eq_true rfl⟩))
(.reject ⟨357, of_decide_eq_true rfl⟩))
(.reject ⟨361, of_decide_eq_true rfl⟩))
(.reject ⟨349, of_decide_eq_true rfl⟩))
(.reject ⟨135, of_decide_eq_true rfl⟩))
(.reject ⟨93, of_decide_eq_true rfl⟩))
(.reject ⟨336, of_decide_eq_true rfl⟩))
(.reject ⟨277, of_decide_eq_true rfl⟩))
(.reject ⟨241, of_decide_eq_true rfl⟩))
(.reject ⟨176, of_decide_eq_true rfl⟩))
(.reject ⟨175, of_decide_eq_true rfl⟩))
(.reject ⟨121, of_decide_eq_true rfl⟩)))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨74, of_decide_eq_true rfl⟩))
(.reject ⟨34, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked169 : Certificate.checkMask projection candidates clauses 594456794479943426672391838896233792886277120 348544848791866216321112342922378929777232 cert169 = true := by
  decide +kernel
/-- The coverage subtree at node 107; `checked107` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert107 : Certificate 149 598 1126 := .split ⟨108, of_decide_eq_true rfl⟩ cert108 cert169
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked107 : Certificate.checkMask projection candidates clauses 594456794479618908118733412169450636865700864 348544848791866216321112342922378929777232 cert107 = true := by
  exact Certificate.checkMask_split projection candidates clauses 594456794479618908118733412169450636865700864 348544848791866216321112342922378929777232 594456794479943426672391838896233792886277120 348544849116384769979539069705534950353488 ⟨108, of_decide_eq_true rfl⟩ cert108 cert169 (by decide +kernel) checked108 checked169
/-- The coverage subtree at node 105; `checked105` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert105 : Certificate 149 598 1126 := .split ⟨148, of_decide_eq_true rfl⟩ cert106 cert107
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked105 : Certificate.checkMask projection candidates clauses 237644871303128937854161919807076852770014208 348544848791866216321112342922378929777232 cert105 = true := by
  exact Certificate.checkMask_split projection candidates clauses 237644871303128937854161919807076852770014208 348544848791866216321112342922378929777232 594456794479618908118733412169450636865700864 357160468025281836480892604705296163025463888 ⟨148, of_decide_eq_true rfl⟩ cert106 cert107 (by decide +kernel) checked106 checked107
/-- The coverage subtree at node 103; `checked103` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert103 : Certificate 149 598 1126 := .split ⟨67, of_decide_eq_true rfl⟩ cert104 cert105
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked103 : Certificate.checkMask projection candidates clauses 237644871303128937854161772233124263093601280 348544848791866216321112342922378929777232 cert103 = true := by
  exact Certificate.checkMask_split projection candidates clauses 237644871303128937854161772233124263093601280 348544848791866216321112342922378929777232 237644871303128937854161919807076852770014208 348544848791866216321259916874968606190160 ⟨67, of_decide_eq_true rfl⟩ cert104 cert105 (by decide +kernel) checked104 checked105
/-- The coverage subtree at node 101; `checked101` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert101 : Certificate 149 598 1126 := .split ⟨147, of_decide_eq_true rfl⟩ cert102 cert103
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked101 : Certificate.checkMask projection candidates clauses 59238909714883952721876026051937371045757952 348544848791866216321112342922378929777232 cert101 = true := by
  exact Certificate.checkMask_split projection candidates clauses 59238909714883952721876026051937371045757952 348544848791866216321112342922378929777232 237644871303128937854161772233124263093601280 178754506437036851348606858524109270977620560 ⟨147, of_decide_eq_true rfl⟩ cert102 cert103 (by decide +kernel) checked102 checked103
/-- The coverage subtree at node 170; `checked170` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert170 : Certificate 149 598 1126 := (.reject ⟨868, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked170 : Certificate.checkMask projection candidates clauses 59587358858610993708462521649947501694288896 95705064825229734616744912248281246288 cert170 = true := by
  decide +kernel
/-- The coverage subtree at node 100; `checked100` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert100 : Certificate 149 598 1126 := .split ⟨138, of_decide_eq_true rfl⟩ cert101 cert170
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked100 : Certificate.checkMask projection candidates clauses 59238909714883952721876026051937371045757952 95705064825229734616744912248281246288 cert100 = true := by
  exact Certificate.checkMask_split projection candidates clauses 59238909714883952721876026051937371045757952 95705064825229734616744912248281246288 59587358858610993708462521649947501694288896 348544848791866216321112342922378929777232 ⟨138, of_decide_eq_true rfl⟩ cert101 cert170 (by decide +kernel) checked101 checked170
/-- The coverage subtree at node 171; `checked171` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert171 : Certificate 149 598 1126 := (.reject ⟨807, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked171 : Certificate.checkMask projection candidates clauses 59238909715532989829192879505503683086910464 95704415788122417763291345936240093776 cert171 = true := by
  decide +kernel
/-- The coverage subtree at node 99; `checked99` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert99 : Certificate 149 598 1126 := .split ⟨109, of_decide_eq_true rfl⟩ cert100 cert171
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked99 : Certificate.checkMask projection candidates clauses 59238909714883952721876026051937371045757952 95704415788122417763291345936240093776 cert99 = true := by
  exact Certificate.checkMask_split projection candidates clauses 59238909714883952721876026051937371045757952 95704415788122417763291345936240093776 59238909715532989829192879505503683086910464 95705064825229734616744912248281246288 ⟨109, of_decide_eq_true rfl⟩ cert100 cert171 (by decide +kernel) checked100 checked171
/-- The coverage subtree at node 172; `checked172` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert172 : Certificate 149 598 1126 := (.reject ⟨36, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked172 : Certificate.checkMask projection candidates clauses 59238909714883952721876026051937371045758464 95704415788122417763291345936240093264 cert172 = true := by
  decide +kernel
/-- The coverage subtree at node 98; `checked98` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert98 : Certificate 149 598 1126 := .split ⟨9, of_decide_eq_true rfl⟩ cert99 cert172
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked98 : Certificate.checkMask projection candidates clauses 59238909714883952721876026051937371045757952 95704415788122417763291345936240093264 cert98 = true := by
  exact Certificate.checkMask_split projection candidates clauses 59238909714883952721876026051937371045757952 95704415788122417763291345936240093264 59238909714883952721876026051937371045758464 95704415788122417763291345936240093776 ⟨9, of_decide_eq_true rfl⟩ cert99 cert172 (by decide +kernel) checked99 checked172
/-- The coverage subtree at node 173; `checked173` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert173 : Certificate 149 598 1126 := (.reject ⟨805, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked173 : Certificate.checkMask projection candidates clauses 59238909714883952721876026051937371045766144 95704415788122417763291345936240085072 cert173 = true := by
  decide +kernel
/-- The coverage subtree at node 97; `checked97` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert97 : Certificate 149 598 1126 := .split ⟨13, of_decide_eq_true rfl⟩ cert98 cert173
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked97 : Certificate.checkMask projection candidates clauses 59238909714883952721876026051937371045757952 95704415788122417763291345936240085072 cert97 = true := by
  exact Certificate.checkMask_split projection candidates clauses 59238909714883952721876026051937371045757952 95704415788122417763291345936240085072 59238909714883952721876026051937371045766144 95704415788122417763291345936240093264 ⟨13, of_decide_eq_true rfl⟩ cert98 cert173 (by decide +kernel) checked98 checked173
/-- The coverage subtree at node 174; `checked174` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert174 : Certificate 149 598 1126 := (.reject ⟨728, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked174 : Certificate.checkMask projection candidates clauses 59238909714883962625396340334979570238751744 95704415778218897449008303737047091280 cert174 = true := by
  decide +kernel
/-- The coverage subtree at node 96; `checked96` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert96 : Certificate 149 598 1126 := .split ⟨93, of_decide_eq_true rfl⟩ cert97 cert174
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked96 : Certificate.checkMask projection candidates clauses 59238909714883952721876026051937371045757952 95704415778218897449008303737047091280 cert96 = true := by
  exact Certificate.checkMask_split projection candidates clauses 59238909714883952721876026051937371045757952 95704415778218897449008303737047091280 59238909714883962625396340334979570238751744 95704415788122417763291345936240085072 ⟨93, of_decide_eq_true rfl⟩ cert97 cert174 (by decide +kernel) checked97 checked174
/-- The coverage subtree at node 94; `checked94` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert94 : Certificate 149 598 1126 := .split ⟨110, of_decide_eq_true rfl⟩ cert95 cert96
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked94 : Certificate.checkMask projection candidates clauses 59238909713585878507242319144804746963452928 95704415778218897449008303737047091280 cert94 = true := by
  exact Certificate.checkMask_split projection candidates clauses 59238909713585878507242319144804746963452928 95704415778218897449008303737047091280 59238909714883952721876026051937371045757952 95705713852433531155915436361129396304 ⟨110, of_decide_eq_true rfl⟩ cert95 cert96 (by decide +kernel) checked95 checked96
/-- The coverage subtree at node 175; `checked175` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert175 : Certificate 149 598 1126 := (.reject ⟨784, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked175 : Certificate.checkMask projection candidates clauses 59238994784177608741858184988456604905505792 10633824047984281583164651879105038416 cert175 = true := by
  decide +kernel
/-- The coverage subtree at node 93; `checked93` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert93 : Certificate 149 598 1126 := .split ⟨126, of_decide_eq_true rfl⟩ cert94 cert175
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked93 : Certificate.checkMask projection candidates clauses 59238909713585878507242319144804746963452928 10633824047984281583164651879105038416 cert93 = true := by
  exact Certificate.checkMask_split projection candidates clauses 59238909713585878507242319144804746963452928 10633824047984281583164651879105038416 59238994784177608741858184988456604905505792 95704415778218897449008303737047091280 ⟨126, of_decide_eq_true rfl⟩ cert94 cert175 (by decide +kernel) checked94 checked175
/-- The coverage subtree at node 176; `checked176` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert176 : Certificate 149 598 1126 := (.reject ⟨321, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked176 : Certificate.checkMask projection candidates clauses 59238909713585878507242909440615105669104640 10633824047984280992868841520399386704 cert176 = true := by
  decide +kernel
/-- The coverage subtree at node 92; `checked92` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert92 : Certificate 149 598 1126 := .split ⟨69, of_decide_eq_true rfl⟩ cert93 cert176
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked92 : Certificate.checkMask projection candidates clauses 59238909713585878507242319144804746963452928 10633824047984280992868841520399386704 cert92 = true := by
  exact Certificate.checkMask_split projection candidates clauses 59238909713585878507242319144804746963452928 10633824047984280992868841520399386704 59238909713585878507242909440615105669104640 10633824047984281583164651879105038416 ⟨69, of_decide_eq_true rfl⟩ cert93 cert176 (by decide +kernel) checked93 checked176
/-- The coverage subtree at node 177; `checked177` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert177 : Certificate 149 598 1126 := (.reject ⟨97, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked177 : Certificate.checkMask projection candidates clauses 59238909713585878507242319144804746963454976 10633824047984280992868841520399384656 cert177 = true := by
  decide +kernel
/-- The coverage subtree at node 91; `checked91` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert91 : Certificate 149 598 1126 := .split ⟨11, of_decide_eq_true rfl⟩ cert92 cert177
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked91 : Certificate.checkMask projection candidates clauses 59238909713585878507242319144804746963452928 10633824047984280992868841520399384656 cert91 = true := by
  exact Certificate.checkMask_split projection candidates clauses 59238909713585878507242319144804746963452928 10633824047984280992868841520399384656 59238909713585878507242319144804746963454976 10633824047984280992868841520399386704 ⟨11, of_decide_eq_true rfl⟩ cert92 cert177 (by decide +kernel) checked92 checked177
/-- The coverage subtree at node 178; `checked178` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert178 : Certificate 149 598 1126 := (.reject ⟨766, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked178 : Certificate.checkMask projection candidates clauses 59238920347409844786569302375261229206209536 81704954009638385038156628048 cert178 = true := by
  decide +kernel
/-- The coverage subtree at node 90; `checked90` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert90 : Certificate 149 598 1126 := .split ⟨123, of_decide_eq_true rfl⟩ cert91 cert178
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked90 : Certificate.checkMask projection candidates clauses 59238909713585878507242319144804746963452928 81704954009638385038156628048 cert90 = true := by
  exact Certificate.checkMask_split projection candidates clauses 59238909713585878507242319144804746963452928 81704954009638385038156628048 59238920347409844786569302375261229206209536 10633824047984280992868841520399384656 ⟨123, of_decide_eq_true rfl⟩ cert91 cert178 (by decide +kernel) checked91 checked178
/-- The coverage subtree at node 179; `checked179` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert179 : Certificate 149 598 1126 := (.reject ⟨601, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked179 : Certificate.checkMask projection candidates clauses 59238909713585957735404833409142340507403264 2476791495374047444612677712 cert179 = true := by
  decide +kernel
/-- The coverage subtree at node 89; `checked89` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert89 : Certificate 149 598 1126 := .split ⟨96, of_decide_eq_true rfl⟩ cert90 cert179
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked89 : Certificate.checkMask projection candidates clauses 59238909713585878507242319144804746963452928 2476791495374047444612677712 cert89 = true := by
  exact Certificate.checkMask_split projection candidates clauses 59238909713585878507242319144804746963452928 2476791495374047444612677712 59238909713585957735404833409142340507403264 81704954009638385038156628048 ⟨96, of_decide_eq_true rfl⟩ cert90 cert179 (by decide +kernel) checked90 checked179
/-- The coverage subtree at node 180; `checked180` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert180 : Certificate 149 598 1126 := (.reject ⟨424, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked180 : Certificate.checkMask projection candidates clauses 59238909713585878507247041511287616608666624 2476786773007564574967464016 cert180 = true := by
  decide +kernel
/-- The coverage subtree at node 88; `checked88` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert88 : Certificate 149 598 1126 := .split ⟨72, of_decide_eq_true rfl⟩ cert89 cert180
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked88 : Certificate.checkMask projection candidates clauses 59238909713585878507242319144804746963452928 2476786773007564574967464016 cert88 = true := by
  exact Certificate.checkMask_split projection candidates clauses 59238909713585878507242319144804746963452928 2476786773007564574967464016 59238909713585878507247041511287616608666624 2476791495374047444612677712 ⟨72, of_decide_eq_true rfl⟩ cert89 cert180 (by decide +kernel) checked89 checked180
/-- The coverage subtree at node 181; `checked181` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert181 : Certificate 149 598 1126 := (.reject ⟨462, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked181 : Certificate.checkMask projection candidates clauses 59238909713585878507544550599708404257129472 2476484541552660917673787472 cert181 = true := by
  decide +kernel
/-- The coverage subtree at node 87; `checked87` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert87 : Certificate 149 598 1126 := .split ⟨78, of_decide_eq_true rfl⟩ cert88 cert181
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked87 : Certificate.checkMask projection candidates clauses 59238909713585878507242319144804746963452928 2476484541552660917673787472 cert87 = true := by
  exact Certificate.checkMask_split projection candidates clauses 59238909713585878507242319144804746963452928 2476484541552660917673787472 59238909713585878507544550599708404257129472 2476786773007564574967464016 ⟨78, of_decide_eq_true rfl⟩ cert88 cert181 (by decide +kernel) checked88 checked181
/-- The coverage subtree at node 182; `checked182` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert182 : Certificate 149 598 1126 := (.reject ⟨473, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked182 : Certificate.checkMask projection candidates clauses 59238909713585878507846782054612061550806016 2475880078642853603086434384 cert182 = true := by
  decide +kernel
/-- The coverage subtree at node 86; `checked86` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert86 : Certificate 149 598 1126 := .split ⟨79, of_decide_eq_true rfl⟩ cert87 cert182
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked86 : Certificate.checkMask projection candidates clauses 59238909713585878507242319144804746963452928 2475880078642853603086434384 cert86 = true := by
  exact Certificate.checkMask_split projection candidates clauses 59238909713585878507242319144804746963452928 2475880078642853603086434384 59238909713585878507846782054612061550806016 2476484541552660917673787472 ⟨79, of_decide_eq_true rfl⟩ cert87 cert182 (by decide +kernel) checked87 checked182
/-- The coverage subtree at node 183; `checked183` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert183 : Certificate 149 598 1126 := (.reject ⟨556, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked183 : Certificate.checkMask projection candidates clauses 59238909713585880983122397715565296761701376 72093053288185936 cert183 = true := by
  decide +kernel
/-- The coverage subtree at node 85; `checked85` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert85 : Certificate 149 598 1126 := .split ⟨91, of_decide_eq_true rfl⟩ cert86 cert183
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked85 : Certificate.checkMask projection candidates clauses 59238909713585878507242319144804746963452928 72093053288185936 cert85 = true := by
  exact Certificate.checkMask_split projection candidates clauses 59238909713585878507242319144804746963452928 72093053288185936 59238909713585880983122397715565296761701376 2475880078642853603086434384 ⟨91, of_decide_eq_true rfl⟩ cert86 cert183 (by decide +kernel) checked86 checked183
/-- The coverage subtree at node 184; `checked184` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert184 : Certificate 149 598 1126 := (.reject ⟨374, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked184 : Certificate.checkMask projection candidates clauses 59238909713585878507242319216862341001380864 35459250258000 cert184 = true := by
  decide +kernel
/-- The coverage subtree at node 84; `checked84` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert84 : Certificate 149 598 1126 := .split ⟨56, of_decide_eq_true rfl⟩ cert85 cert184
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked84 : Certificate.checkMask projection candidates clauses 59238909713585878507242319144804746963452928 35459250258000 cert84 = true := by
  exact Certificate.checkMask_split projection candidates clauses 59238909713585878507242319144804746963452928 35459250258000 59238909713585878507242319216862341001380864 72093053288185936 ⟨56, of_decide_eq_true rfl⟩ cert85 cert184 (by decide +kernel) checked85 checked184
/-- The coverage subtree at node 185; `checked185` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert185 : Certificate 149 598 1126 := (.reject ⟨17, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked185 : Certificate.checkMask projection candidates clauses 59238909713585878507242319144804746963452944 35459250257984 cert185 = true := by
  decide +kernel
/-- The coverage subtree at node 83; `checked83` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert83 : Certificate 149 598 1126 := .split ⟨4, of_decide_eq_true rfl⟩ cert84 cert185
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked83 : Certificate.checkMask projection candidates clauses 59238909713585878507242319144804746963452928 35459250257984 cert83 = true := by
  exact Certificate.checkMask_split projection candidates clauses 59238909713585878507242319144804746963452928 35459250257984 59238909713585878507242319144804746963452944 35459250258000 ⟨4, of_decide_eq_true rfl⟩ cert84 cert185 (by decide +kernel) checked84 checked185
/-- The coverage subtree at node 186; `checked186` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert186 : Certificate 149 598 1126 := (.reject ⟨295, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked186 : Certificate.checkMask projection candidates clauses 59238909713585878507242319144839931335541760 274878169152 cert186 = true := by
  decide +kernel
/-- The coverage subtree at node 82; `checked82` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert82 : Certificate 149 598 1126 := .split ⟨45, of_decide_eq_true rfl⟩ cert83 cert186
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked82 : Certificate.checkMask projection candidates clauses 59238909713585878507242319144804746963452928 274878169152 cert82 = true := by
  exact Certificate.checkMask_split projection candidates clauses 59238909713585878507242319144804746963452928 274878169152 59238909713585878507242319144839931335541760 35459250257984 ⟨45, of_decide_eq_true rfl⟩ cert83 cert186 (by decide +kernel) checked83 checked186
/-- The coverage subtree at node 187; `checked187` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert187 : Certificate 149 598 1126 := (.reject ⟨28, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked187 : Certificate.checkMask projection candidates clauses 59238909713585878507242319144804746963452992 274878169088 cert187 = true := by
  decide +kernel
/-- The coverage subtree at node 81; `checked81` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert81 : Certificate 149 598 1126 := .split ⟨6, of_decide_eq_true rfl⟩ cert82 cert187
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked81 : Certificate.checkMask projection candidates clauses 59238909713585878507242319144804746963452928 274878169088 cert81 = true := by
  exact Certificate.checkMask_split projection candidates clauses 59238909713585878507242319144804746963452928 274878169088 59238909713585878507242319144804746963452992 274878169152 ⟨6, of_decide_eq_true rfl⟩ cert82 cert187 (by decide +kernel) checked82 checked187
/-- The coverage subtree at node 188; `checked188` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert188 : Certificate 149 598 1126 := (.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨76, of_decide_eq_true rfl⟩)
(.split ⟨108, of_decide_eq_true rfl⟩
(.reject ⟨108, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨198, of_decide_eq_true rfl⟩)
(.split ⟨146, of_decide_eq_true rfl⟩
(.reject ⟨200, of_decide_eq_true rfl⟩)
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨207, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨212, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨70, of_decide_eq_true rfl⟩)
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨71, of_decide_eq_true rfl⟩)
(.split ⟨144, of_decide_eq_true rfl⟩
(.reject ⟨105, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨213, of_decide_eq_true rfl⟩)
(.split ⟨68, of_decide_eq_true rfl⟩
(.reject ⟨214, of_decide_eq_true rfl⟩)
(.split ⟨73, of_decide_eq_true rfl⟩
(.reject ⟨215, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨216, of_decide_eq_true rfl⟩)
(.split ⟨113, of_decide_eq_true rfl⟩
(.reject ⟨218, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.reject ⟨221, of_decide_eq_true rfl⟩)
(.split ⟨135, of_decide_eq_true rfl⟩
(.reject ⟨228, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.reject ⟨230, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨236, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨397, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨408, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨409, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨427, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨429, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨112, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.reject ⟨338, of_decide_eq_true rfl⟩)
(.split ⟨46, of_decide_eq_true rfl⟩
(.reject ⟨93, of_decide_eq_true rfl⟩)
(.split ⟨83, of_decide_eq_true rfl⟩
(.reject ⟨119, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨339, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨434, of_decide_eq_true rfl⟩)
(.split ⟨142, of_decide_eq_true rfl⟩
(.reject ⟨204, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨435, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨541, of_decide_eq_true rfl⟩)
(.split ⟨24, of_decide_eq_true rfl⟩
(.reject ⟨545, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨574, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.reject ⟨290, of_decide_eq_true rfl⟩)
(.split ⟨134, of_decide_eq_true rfl⟩
(.reject ⟨689, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨701, of_decide_eq_true rfl⟩)
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨840, of_decide_eq_true rfl⟩)
(.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨844, of_decide_eq_true rfl⟩)
(.split ⟨8, of_decide_eq_true rfl⟩
(.reject ⟨845, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨846, of_decide_eq_true rfl⟩)
(.split ⟨57, of_decide_eq_true rfl⟩
(.reject ⟨368, of_decide_eq_true rfl⟩)
(.split ⟨131, of_decide_eq_true rfl⟩
(.reject ⟨848, of_decide_eq_true rfl⟩)
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨849, of_decide_eq_true rfl⟩)
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨850, of_decide_eq_true rfl⟩)
(.split ⟨136, of_decide_eq_true rfl⟩
(.reject ⟨896, of_decide_eq_true rfl⟩)
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨140, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨69, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨333, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨50, of_decide_eq_true rfl⟩
(.accept ⟨595, of_decide_eq_true rfl⟩)
(.reject ⟨357, of_decide_eq_true rfl⟩))
(.reject ⟨361, of_decide_eq_true rfl⟩)))
(.reject ⟨321, of_decide_eq_true rfl⟩))
(.reject ⟨223, of_decide_eq_true rfl⟩))
(.reject ⟨190, of_decide_eq_true rfl⟩))
(.reject ⟨176, of_decide_eq_true rfl⟩))
(.reject ⟨46, of_decide_eq_true rfl⟩))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨169, of_decide_eq_true rfl⟩))
(.reject ⟨96, of_decide_eq_true rfl⟩))
(.reject ⟨17, of_decide_eq_true rfl⟩))
(.reject ⟨293, of_decide_eq_true rfl⟩))
(.reject ⟨229, of_decide_eq_true rfl⟩))
(.reject ⟨193, of_decide_eq_true rfl⟩))
(.reject ⟨192, of_decide_eq_true rfl⟩))
(.reject ⟨27, of_decide_eq_true rfl⟩))
(.split ⟨4, of_decide_eq_true rfl⟩
(.reject ⟨374, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨10, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.reject ⟨13, of_decide_eq_true rfl⟩)
(.split ⟨96, of_decide_eq_true rfl⟩
(.reject ⟨14, of_decide_eq_true rfl⟩)
(.split ⟨45, of_decide_eq_true rfl⟩
(.reject ⟨17, of_decide_eq_true rfl⟩)
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨36, of_decide_eq_true rfl⟩)
(.split ⟨109, of_decide_eq_true rfl⟩
(.reject ⟨62, of_decide_eq_true rfl⟩)
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨300, of_decide_eq_true rfl⟩)
(.split ⟨42, of_decide_eq_true rfl⟩
(.reject ⟨301, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.reject ⟨257, of_decide_eq_true rfl⟩)
(.split ⟨58, of_decide_eq_true rfl⟩
(.reject ⟨259, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.reject ⟨274, of_decide_eq_true rfl⟩)
(.split ⟨50, of_decide_eq_true rfl⟩
(.reject ⟨302, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.reject ⟨303, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.reject ⟨306, of_decide_eq_true rfl⟩)
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨312, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.reject ⟨313, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨357, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨359, of_decide_eq_true rfl⟩)
(.split ⟨71, of_decide_eq_true rfl⟩
(.split ⟨55, of_decide_eq_true rfl⟩
(.reject ⟨379, of_decide_eq_true rfl⟩)
(.split ⟨36, of_decide_eq_true rfl⟩
(.reject ⟨370, of_decide_eq_true rfl⟩)
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨371, of_decide_eq_true rfl⟩)
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨382, of_decide_eq_true rfl⟩)
(.split ⟨6, of_decide_eq_true rfl⟩
(.reject ⟨608, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.reject ⟨693, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨762, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨60, of_decide_eq_true rfl⟩)
(.split ⟨27, of_decide_eq_true rfl⟩
(.accept ⟨596, of_decide_eq_true rfl⟩)
(.accept ⟨597, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨362, of_decide_eq_true rfl⟩))))))))))))))))
(.reject ⟨22, of_decide_eq_true rfl⟩))))))))))))))))))))))))))))))))))))))))))))))))
(.reject ⟨69, of_decide_eq_true rfl⟩))))))
(.reject ⟨175, of_decide_eq_true rfl⟩))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked188 : Certificate.checkMask projection candidates clauses 59238909713585878507242319144805021841359872 262144 cert188 = true := by
  decide +kernel
/-- The coverage subtree at node 80; `checked80` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert80 : Certificate 149 598 1126 := .split ⟨38, of_decide_eq_true rfl⟩ cert81 cert188
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked80 : Certificate.checkMask projection candidates clauses 59238909713585878507242319144804746963452928 262144 cert80 = true := by
  exact Certificate.checkMask_split projection candidates clauses 59238909713585878507242319144804746963452928 262144 59238909713585878507242319144805021841359872 274878169088 ⟨38, of_decide_eq_true rfl⟩ cert81 cert188 (by decide +kernel) checked81 checked188
/-- The coverage subtree at node 78; `checked78` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert78 : Certificate 149 598 1126 := .split ⟨127, of_decide_eq_true rfl⟩ cert79 cert80
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked78 : Certificate.checkMask projection candidates clauses 59238739572402418038010587457501031079347200 262144 cert78 = true := by
  exact Certificate.checkMask_split projection candidates clauses 59238739572402418038010587457501031079347200 262144 59238909713585878507242319144804746963452928 170141183460469231731687303715884367872 ⟨127, of_decide_eq_true rfl⟩ cert79 cert80 (by decide +kernel) checked79 checked80
/-- The coverage subtree at node 76; `checked76` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert76 : Certificate 149 598 1126 := .split ⟨43, of_decide_eq_true rfl⟩ cert77 cert78
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked76 : Certificate.checkMask projection candidates clauses 59238739572402418038010587457492234986324992 262144 cert76 = true := by
  exact Certificate.checkMask_split projection candidates clauses 59238739572402418038010587457492234986324992 262144 59238739572402418038010587457501031079347200 8796093284352 ⟨43, of_decide_eq_true rfl⟩ cert77 cert78 (by decide +kernel) checked77 checked78
/-- The coverage subtree at node 74; `checked74` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert74 : Certificate 149 598 1126 := .split ⟨63, of_decide_eq_true rfl⟩ cert75 cert76
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked74 : Certificate.checkMask projection candidates clauses 59238739572402418038010578234120198131549184 262144 cert74 = true := by
  exact Certificate.checkMask_split projection candidates clauses 59238739572402418038010578234120198131549184 262144 59238739572402418038010587457492234986324992 9223372036855037952 ⟨63, of_decide_eq_true rfl⟩ cert75 cert76 (by decide +kernel) checked75 checked76
/-- The coverage subtree at node 72; `checked72` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert72 : Certificate 149 598 1126 := .split ⟨129, of_decide_eq_true rfl⟩ cert73 cert74
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked72 : Certificate.checkMask projection candidates clauses 59238059007668576161083651484905334595126272 262144 cert72 = true := by
  exact Certificate.checkMask_split projection candidates clauses 59238059007668576161083651484905334595126272 262144 59238739572402418038010578234120198131549184 680564733841876926926749214863536685056 ⟨129, of_decide_eq_true rfl⟩ cert73 cert74 (by decide +kernel) checked73 checked74
/-- The coverage subtree at node 70; `checked70` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert70 : Certificate 149 598 1126 := .split ⟨141, of_decide_eq_true rfl⟩ cert71 cert72
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked70 : Certificate.checkMask projection candidates clauses 56450465857852248268391686700824289406878720 262144 cert70 = true := by
  exact Certificate.checkMask_split projection candidates clauses 56450465857852248268391686700824289406878720 262144 59238059007668576161083651484905334595126272 2787593149816327892691964784081045188509696 ⟨141, of_decide_eq_true rfl⟩ cert71 cert72 (by decide +kernel) checked71 checked72
/-- The coverage subtree at node 68; `checked68` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert68 : Certificate 149 598 1126 := .split ⟨65, of_decide_eq_true rfl⟩ cert69 cert70
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked68 : Certificate.checkMask projection candidates clauses 56450465857852248268391649807336141987775488 262144 cert68 = true := by
  exact Certificate.checkMask_split projection candidates clauses 56450465857852248268391649807336141987775488 262144 56450465857852248268391686700824289406878720 36893488147419365376 ⟨65, of_decide_eq_true rfl⟩ cert69 cert70 (by decide +kernel) checked69 checked70
/-- The coverage subtree at node 66; `checked66` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert66 : Certificate 149 598 1126 := .split ⟨128, of_decide_eq_true rfl⟩ cert67 cert68
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked66 : Certificate.checkMask projection candidates clauses 56450125575485327329928186432728710219564032 262144 cert66 = true := by
  exact Certificate.checkMask_split projection candidates clauses 56450125575485327329928186432728710219564032 262144 56450465857852248268391649807336141987775488 340282366920938463463374607431768473600 ⟨128, of_decide_eq_true rfl⟩ cert67 cert68 (by decide +kernel) checked67 checked68
/-- The coverage subtree at node 64; `checked64` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert64 : Certificate 149 598 1126 := .split ⟨121, of_decide_eq_true rfl⟩ cert65 cert66
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked64 : Certificate.checkMask projection candidates clauses 56450122917029335760096440625114589658874880 262144 cert64 = true := by
  exact Certificate.checkMask_split projection candidates clauses 56450122917029335760096440625114589658874880 262144 56450125575485327329928186432728710219564032 2658455991569831745807614120560951296 ⟨121, of_decide_eq_true rfl⟩ cert65 cert66 (by decide +kernel) checked65 checked66
/-- The coverage subtree at node 62; `checked62` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert62 : Certificate 149 598 1126 := .split ⟨145, of_decide_eq_true rfl⟩ cert63 cert64
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked62 : Certificate.checkMask projection candidates clauses 11848632519968089477025004079817866646914048 262144 cert62 = true := by
  exact Certificate.checkMask_split projection candidates clauses 11848632519968089477025004079817866646914048 262144 56450122917029335760096440625114589658874880 44601490397061246283071436545296723012222976 ⟨145, of_decide_eq_true rfl⟩ cert63 cert64 (by decide +kernel) checked63 checked64
/-- The coverage subtree at node 60; `checked60` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert60 : Certificate 149 598 1126 := .split ⟨139, of_decide_eq_true rfl⟩ cert61 cert62
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked60 : Certificate.checkMask projection candidates clauses 11151734232514007503852012883797605349852160 262144 cert60 = true := by
  exact Certificate.checkMask_split projection candidates clauses 11151734232514007503852012883797605349852160 262144 11848632519968089477025004079817866646914048 696898287454081973172991196020261297324032 ⟨139, of_decide_eq_true rfl⟩ cert61 cert62 (by decide +kernel) checked61 checked62
/-- The coverage subtree at node 58; `checked58` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert58 : Certificate 149 598 1126 := .split ⟨19, of_decide_eq_true rfl⟩ cert59 cert60
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked58 : Certificate.checkMask projection candidates clauses 11151734232514007503852012883797605349327872 262144 cert58 = true := by
  exact Certificate.checkMask_split projection candidates clauses 11151734232514007503852012883797605349327872 262144 11151734232514007503852012883797605349852160 786432 ⟨19, of_decide_eq_true rfl⟩ cert59 cert60 (by decide +kernel) checked59 checked60
/-- The coverage subtree at node 56; `checked56` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert56 : Certificate 149 598 1126 := .split ⟨80, of_decide_eq_true rfl⟩ cert57 cert58
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked56 : Certificate.checkMask projection candidates clauses 11151734232514007502643087064182976174621696 262144 cert56 = true := by
  exact Certificate.checkMask_split projection candidates clauses 11151734232514007502643087064182976174621696 262144 11151734232514007503852012883797605349327872 1208925819614629174968320 ⟨80, of_decide_eq_true rfl⟩ cert57 cert58 (by decide +kernel) checked57 checked58
/-- The coverage subtree at node 54; `checked54` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert54 : Certificate 149 598 1126 := .split ⟨30, of_decide_eq_true rfl⟩ cert55 cert56
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked54 : Certificate.checkMask projection candidates clauses 11151734232514007502643087064182975100879872 262144 cert54 = true := by
  exact Certificate.checkMask_split projection candidates clauses 11151734232514007502643087064182975100879872 262144 11151734232514007502643087064182976174621696 1074003968 ⟨30, of_decide_eq_true rfl⟩ cert55 cert56 (by decide +kernel) checked55 checked56
/-- The coverage subtree at node 52; `checked52` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert52 : Certificate 149 598 1126 := .split ⟨85, of_decide_eq_true rfl⟩ cert53 cert54
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked52 : Certificate.checkMask projection candidates clauses 11151734232514007463957460836514841510282240 262144 cert52 = true := by
  exact Certificate.checkMask_split projection candidates clauses 11151734232514007463957460836514841510282240 262144 11151734232514007502643087064182975100879872 38685626227668133590859776 ⟨85, of_decide_eq_true rfl⟩ cert53 cert54 (by decide +kernel) checked53 checked54
/-- The coverage subtree at node 50; `checked50` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert50 : Certificate 149 598 1126 := .split ⟨112, of_decide_eq_true rfl⟩ cert51 cert52
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked50 : Certificate.checkMask projection candidates clauses 11151734227321710605422633207984345181062144 262144 cert50 = true := by
  exact Certificate.checkMask_split projection candidates clauses 11151734227321710605422633207984345181062144 262144 11151734232514007463957460836514841510282240 5192296858534827628530496329482240 ⟨112, of_decide_eq_true rfl⟩ cert51 cert52 (by decide +kernel) checked51 checked52
/-- The coverage subtree at node 48; `checked48` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert48 : Certificate 149 598 1126 := .split ⟨102, of_decide_eq_true rfl⟩ cert49 cert50
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked48 : Certificate.checkMask projection candidates clauses 11151734227316640003021720290378358368240640 262144 cert48 = true := by
  exact Certificate.checkMask_split projection candidates clauses 11151734227316640003021720290378358368240640 262144 11151734227321710605422633207984345181062144 5070602400912917605986813083648 ⟨102, of_decide_eq_true rfl⟩ cert49 cert50 (by decide +kernel) checked49 checked50
/-- The coverage subtree at node 46; `checked46` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert46 : Certificate 149 598 1126 := .split ⟨10, of_decide_eq_true rfl⟩ cert47 cert48
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked46 : Certificate.checkMask projection candidates clauses 11151734227316640003021720290378358368239616 262144 cert46 = true := by
  exact Certificate.checkMask_split projection candidates clauses 11151734227316640003021720290378358368239616 262144 11151734227316640003021720290378358368240640 263168 ⟨10, of_decide_eq_true rfl⟩ cert47 cert48 (by decide +kernel) checked47 checked48
/-- The coverage subtree at node 44; `checked44` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert44 : Certificate 149 598 1126 := .split ⟨106, of_decide_eq_true rfl⟩ cert45 cert46
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked44 : Certificate.checkMask projection candidates clauses 11151734227235510364607113608682569363095552 262144 cert44 = true := by
  exact Certificate.checkMask_split projection candidates clauses 11151734227235510364607113608682569363095552 262144 11151734227316640003021720290378358368239616 81129638414606681695789005406208 ⟨106, of_decide_eq_true rfl⟩ cert45 cert46 (by decide +kernel) checked45 checked46
/-- The coverage subtree at node 42; `checked42` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert42 : Certificate 149 598 1126 := .split ⟨26, of_decide_eq_true rfl⟩ cert43 cert44
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked42 : Certificate.checkMask projection candidates clauses 11151734227235510364607113608682569295986688 262144 cert42 = true := by
  exact Certificate.checkMask_split projection candidates clauses 11151734227235510364607113608682569295986688 262144 11151734227235510364607113608682569363095552 67371008 ⟨26, of_decide_eq_true rfl⟩ cert43 cert44 (by decide +kernel) checked43 checked44
/-- The coverage subtree at node 40; `checked40` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert40 : Certificate 149 598 1126 := .split ⟨64, of_decide_eq_true rfl⟩ cert41 cert42
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked40 : Certificate.checkMask projection candidates clauses 11151734227235510364607095161938495586435072 262144 cert40 = true := by
  exact Certificate.checkMask_split projection candidates clauses 11151734227235510364607095161938495586435072 262144 11151734227235510364607113608682569295986688 18446744073709813760 ⟨64, of_decide_eq_true rfl⟩ cert41 cert42 (by decide +kernel) checked41 checked42
/-- The coverage subtree at node 38; `checked38` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert38 : Certificate 149 598 1126 := .split ⟨92, of_decide_eq_true rfl⟩ cert39 cert40
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked38 : Certificate.checkMask projection candidates clauses 11151734227235505412846938020417395989938176 262144 cert38 = true := by
  exact Certificate.checkMask_split projection candidates clauses 11151734227235505412846938020417395989938176 262144 11151734227235510364607095161938495586435072 4951760157141521099596759040 ⟨92, of_decide_eq_true rfl⟩ cert39 cert40 (by decide +kernel) checked39 checked40
/-- The coverage subtree at node 36; `checked36` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert36 : Certificate 149 598 1126 := .split ⟨21, of_decide_eq_true rfl⟩ cert37 cert38
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked36 : Certificate.checkMask projection candidates clauses 11151734227235505412846938020417395987841024 262144 cert36 = true := by
  exact Certificate.checkMask_split projection candidates clauses 11151734227235505412846938020417395987841024 262144 11151734227235505412846938020417395989938176 2359296 ⟨21, of_decide_eq_true rfl⟩ cert37 cert38 (by decide +kernel) checked37 checked38
/-- The coverage subtree at node 34; `checked34` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert34 : Certificate 149 598 1126 := .split ⟨105, of_decide_eq_true rfl⟩ cert35 cert36
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked34 : Certificate.checkMask projection candidates clauses 11151734227194940593639634679569501485268992 262144 cert34 = true := by
  exact Certificate.checkMask_split projection candidates clauses 11151734227194940593639634679569501485268992 262144 11151734227235505412846938020417395987841024 40564819207303340847894502834176 ⟨105, of_decide_eq_true rfl⟩ cert35 cert36 (by decide +kernel) checked35 checked36
/-- The coverage subtree at node 32; `checked32` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert32 : Certificate 149 598 1126 := .split ⟨130, of_decide_eq_true rfl⟩ cert33 cert34
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked32 : Certificate.checkMask projection candidates clauses 11150373097727256839785781181139774412423168 262144 cert32 = true := by
  exact Certificate.checkMask_split projection candidates clauses 11150373097727256839785781181139774412423168 262144 11151734227194940593639634679569501485268992 1361129467683753853853498429727073107968 ⟨130, of_decide_eq_true rfl⟩ cert33 cert34 (by decide +kernel) checked33 checked34
/-- The coverage subtree at node 30; `checked30` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert30 : Certificate 149 598 1126 := .split ⟨118, of_decide_eq_true rfl⟩ cert31 cert32
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked30 : Certificate.checkMask projection candidates clauses 11150372765420257893556812955188009342337024 262144 cert30 = true := by
  exact Certificate.checkMask_split projection candidates clauses 11150372765420257893556812955188009342337024 262144 11150373097727256839785781181139774412423168 332306998946228968225951765070348288 ⟨118, of_decide_eq_true rfl⟩ cert31 cert32 (by decide +kernel) checked31 checked32
/-- The coverage subtree at node 28; `checked28` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert28 : Certificate 149 598 1126 := .split ⟨82, of_decide_eq_true rfl⟩ cert29 cert30
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked28 : Certificate.checkMask projection candidates clauses 11150372765420257888721109676729492643512320 262144 cert28 = true := by
  exact Certificate.checkMask_split projection candidates clauses 11150372765420257888721109676729492643512320 262144 11150372765420257893556812955188009342337024 4835703278458516699086848 ⟨82, of_decide_eq_true rfl⟩ cert29 cert30 (by decide +kernel) checked29 checked30
/-- The coverage subtree at node 26; `checked26` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert26 : Certificate 149 598 1126 := .split ⟨89, of_decide_eq_true rfl⟩ cert27 cert28
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked26 : Certificate.checkMask projection candidates clauses 11150372765420257269751090034039355193950208 262144 cert26 = true := by
  exact Certificate.checkMask_split projection candidates clauses 11150372765420257269751090034039355193950208 262144 11150372765420257888721109676729492643512320 618970019642690137449824256 ⟨89, of_decide_eq_true rfl⟩ cert27 cert28 (by decide +kernel) checked27 checked28
/-- The coverage subtree at node 189; `checked189` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert189 : Certificate 149 598 1126 := (.reject ⟨73, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked189 : Certificate.checkMask projection candidates clauses 11150372765420257269751090034039355194212352 0 cert189 = true := by
  decide +kernel
/-- The coverage subtree at node 25; `checked25` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert25 : Certificate 149 598 1126 := .split ⟨18, of_decide_eq_true rfl⟩ cert26 cert189
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked25 : Certificate.checkMask projection candidates clauses 11150372765420257269751090034039355193950208 0 cert25 = true := by
  exact Certificate.checkMask_split projection candidates clauses 11150372765420257269751090034039355193950208 0 11150372765420257269751090034039355194212352 262144 ⟨18, of_decide_eq_true rfl⟩ cert26 cert189 (by decide +kernel) checked26 checked189
/-- The coverage subtree at node 23; `checked23` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert23 : Certificate 149 598 1126 := .split ⟨35, of_decide_eq_true rfl⟩ cert24 cert25
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked23 : Certificate.checkMask projection candidates clauses 11150372765420257269751090034039320834211840 0 cert23 = true := by
  exact Certificate.checkMask_split projection candidates clauses 11150372765420257269751090034039320834211840 0 11150372765420257269751090034039355193950208 34359738368 ⟨35, of_decide_eq_true rfl⟩ cert24 cert25 (by decide +kernel) checked24 checked25
/-- The coverage subtree at node 21; `checked21` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert21 : Certificate 149 598 1126 := .split ⟨40, of_decide_eq_true rfl⟩ cert22 cert23
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked21 : Certificate.checkMask projection candidates clauses 11150372765420257269751090034038221322584064 0 cert21 = true := by
  exact Certificate.checkMask_split projection candidates clauses 11150372765420257269751090034038221322584064 0 11150372765420257269751090034039320834211840 1099511627776 ⟨40, of_decide_eq_true rfl⟩ cert22 cert23 (by decide +kernel) checked22 checked23
/-- The coverage subtree at node 19; `checked19` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert19 : Certificate 149 598 1126 := .split ⟨100, of_decide_eq_true rfl⟩ cert20 cert21
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked19 : Certificate.checkMask projection candidates clauses 11150372765418989619150861804636724619378688 0 cert19 = true := by
  exact Certificate.checkMask_split projection candidates clauses 11150372765418989619150861804636724619378688 0 11150372765420257269751090034038221322584064 1267650600228229401496703205376 ⟨100, of_decide_eq_true rfl⟩ cert20 cert21 (by decide +kernel) checked20 checked21
/-- The coverage subtree at node 17; `checked17` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert17 : Certificate 149 598 1126 := .split ⟨81, of_decide_eq_true rfl⟩ cert18 cert19
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked17 : Certificate.checkMask projection candidates clauses 11150372765418989616733010165407466269966336 0 cert17 = true := by
  exact Certificate.checkMask_split projection candidates clauses 11150372765418989616733010165407466269966336 0 11150372765418989619150861804636724619378688 2417851639229258349412352 ⟨81, of_decide_eq_true rfl⟩ cert18 cert19 (by decide +kernel) checked18 checked19
/-- The coverage subtree at node 15; `checked15` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert15 : Certificate 149 598 1126 := .split ⟨41, of_decide_eq_true rfl⟩ cert16 cert17
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked15 : Certificate.checkMask projection candidates clauses 11150372765418989616733010165405267246710784 0 cert15 = true := by
  exact Certificate.checkMask_split projection candidates clauses 11150372765418989616733010165405267246710784 0 11150372765418989616733010165407466269966336 2199023255552 ⟨41, of_decide_eq_true rfl⟩ cert16 cert17 (by decide +kernel) checked16 checked17
/-- The coverage subtree at node 13; `checked13` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert13 : Certificate 149 598 1126 := .split ⟨143, of_decide_eq_true rfl⟩ cert14 cert15
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked13 : Certificate.checkMask projection candidates clauses 166153678045965151029081086493720576 0 cert13 = true := by
  exact Certificate.checkMask_split projection candidates clauses 166153678045965151029081086493720576 0 11150372765418989616733010165405267246710784 11150372599265311570767859136324180752990208 ⟨143, of_decide_eq_true rfl⟩ cert14 cert15 (by decide +kernel) checked14 checked15
/-- The coverage subtree at node 11; `checked11` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert11 : Certificate 149 598 1126 := .split ⟨117, of_decide_eq_true rfl⟩ cert12 cert13
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked11 : Certificate.checkMask projection candidates clauses 178572850666916105203958677504 0 cert11 = true := by
  exact Certificate.checkMask_split projection candidates clauses 178572850666916105203958677504 0 166153678045965151029081086493720576 166153499473114484112975882535043072 ⟨117, of_decide_eq_true rfl⟩ cert12 cert13 (by decide +kernel) checked12 checked13
/-- The coverage subtree at node 9; `checked9` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert9 : Certificate 149 598 1126 := .split ⟨97, of_decide_eq_true rfl⟩ cert10 cert11
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked9 : Certificate.checkMask projection candidates clauses 20116525638387430016870776832 0 cert9 = true := by
  exact Certificate.checkMask_split projection candidates clauses 20116525638387430016870776832 0 178572850666916105203958677504 158456325028528675187087900672 ⟨97, of_decide_eq_true rfl⟩ cert10 cert11 (by decide +kernel) checked10 checked11
/-- The coverage subtree at node 7; `checked7` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert7 : Certificate 149 598 1126 := .split ⟨94, of_decide_eq_true rfl⟩ cert8 cert9
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked7 : Certificate.checkMask projection candidates clauses 309485009821345618484789248 0 cert7 = true := by
  exact Certificate.checkMask_split projection candidates clauses 309485009821345618484789248 0 20116525638387430016870776832 19807040628566084398385987584 ⟨94, of_decide_eq_true rfl⟩ cert8 cert9 (by decide +kernel) checked8 checked9
/-- The coverage subtree at node 5; `checked5` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert5 : Certificate 149 598 1126 := .split ⟨88, of_decide_eq_true rfl⟩ cert6 cert7
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked5 : Certificate.checkMask projection candidates clauses 549760008192 0 cert5 = true := by
  exact Certificate.checkMask_split projection candidates clauses 549760008192 0 309485009821345618484789248 309485009821345068724781056 ⟨88, of_decide_eq_true rfl⟩ cert6 cert7 (by decide +kernel) checked6 checked7
/-- The coverage subtree at node 3; `checked3` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert3 : Certificate 149 598 1126 := .split ⟨39, of_decide_eq_true rfl⟩ cert4 cert5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked3 : Certificate.checkMask projection candidates clauses 4194304 0 cert3 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4194304 0 549760008192 549755813888 ⟨39, of_decide_eq_true rfl⟩ cert4 cert5 (by decide +kernel) checked4 checked5
/-- The coverage subtree at node 1; `checked1` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert1 : Certificate 149 598 1126 := .split ⟨22, of_decide_eq_true rfl⟩ cert2 cert3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked1 : Certificate.checkMask projection candidates clauses 0 0 cert1 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 0 4194304 4194304 ⟨22, of_decide_eq_true rfl⟩ cert2 cert3 (by decide +kernel) checked2 checked3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem coverage (r : Row 149) (h : ∀ i, Satisfies (clauses i) r) :
    ∃ j, (fun i ↦ r (projection i)) = candidates j :=
  Certificate.coversMask projection candidates clauses cert1 checked1 r h
end TopologyByExample.Slices.CompactHausdorff.Candidates
