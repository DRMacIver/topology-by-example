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
def projection (i : Fin 28) : Fin 152 := (if i.val < 14 then (if i.val < 7 then (if i.val < 3 then (if i.val < 1 then ⟨57, of_decide_eq_true rfl⟩ else (if i.val < 2 then ⟨38, of_decide_eq_true rfl⟩ else ⟨15, of_decide_eq_true rfl⟩)) else (if i.val < 5 then (if i.val < 4 then ⟨147, of_decide_eq_true rfl⟩ else ⟨92, of_decide_eq_true rfl⟩) else (if i.val < 6 then ⟨116, of_decide_eq_true rfl⟩ else ⟨32, of_decide_eq_true rfl⟩))) else (if i.val < 10 then (if i.val < 8 then ⟨61, of_decide_eq_true rfl⟩ else (if i.val < 9 then ⟨63, of_decide_eq_true rfl⟩ else ⟨117, of_decide_eq_true rfl⟩)) else (if i.val < 12 then (if i.val < 11 then ⟨37, of_decide_eq_true rfl⟩ else ⟨106, of_decide_eq_true rfl⟩) else (if i.val < 13 then ⟨118, of_decide_eq_true rfl⟩ else ⟨72, of_decide_eq_true rfl⟩)))) else (if i.val < 21 then (if i.val < 17 then (if i.val < 15 then ⟨28, of_decide_eq_true rfl⟩ else (if i.val < 16 then ⟨102, of_decide_eq_true rfl⟩ else ⟨75, of_decide_eq_true rfl⟩)) else (if i.val < 19 then (if i.val < 18 then ⟨25, of_decide_eq_true rfl⟩ else ⟨76, of_decide_eq_true rfl⟩) else (if i.val < 20 then ⟨111, of_decide_eq_true rfl⟩ else ⟨149, of_decide_eq_true rfl⟩))) else (if i.val < 24 then (if i.val < 22 then ⟨51, of_decide_eq_true rfl⟩ else (if i.val < 23 then ⟨52, of_decide_eq_true rfl⟩ else ⟨85, of_decide_eq_true rfl⟩)) else (if i.val < 26 then (if i.val < 25 then ⟨47, of_decide_eq_true rfl⟩ else ⟨48, of_decide_eq_true rfl⟩) else (if i.val < 27 then ⟨31, of_decide_eq_true rfl⟩ else ⟨27, of_decide_eq_true rfl⟩)))))
end
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The clauses of the encoded Boolean theory, indexed in certificate order. -/
@[expose]
noncomputable def clauses (i : Fin 1161) : List (Literal 152) := (if i.val < 580 then (if i.val < 290 then (if i.val < 145 then (if i.val < 72 then (if i.val < 36 then (if i.val < 18 then (if i.val < 9 then (if i.val < 4 then (if i.val < 2 then (if i.val < 1 then [(⟨2, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)] else [(⟨2, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)]) else (if i.val < 3 then [(⟨2, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else [(⟨2, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)])) else (if i.val < 6 then (if i.val < 5 then [(⟨2, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)] else [(⟨3, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)]) else (if i.val < 7 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)] else (if i.val < 8 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true)] else [(⟨3, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 13 then (if i.val < 11 then (if i.val < 10 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)]) else (if i.val < 12 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)])) else (if i.val < 15 then (if i.val < 14 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)]) else (if i.val < 16 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] else (if i.val < 17 then [(⟨131, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 27 then (if i.val < 22 then (if i.val < 20 then (if i.val < 19 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨5, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)]) else (if i.val < 21 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] else [(⟨5, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)])) else (if i.val < 24 then (if i.val < 23 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false)] else [(⟨5, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false)]) else (if i.val < 25 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] else (if i.val < 26 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true), (⟨51, of_decide_eq_true rfl⟩, true)] else [(⟨5, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 31 then (if i.val < 29 then (if i.val < 28 then [(⟨6, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨6, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)]) else (if i.val < 30 then [(⟨6, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, false)] else [(⟨6, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)])) else (if i.val < 33 then (if i.val < 32 then [(⟨6, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨6, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)]) else (if i.val < 34 then [(⟨132, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else (if i.val < 35 then [(⟨6, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else [(⟨6, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 54 then (if i.val < 45 then (if i.val < 40 then (if i.val < 38 then (if i.val < 37 then [(⟨6, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)] else [(⟨7, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 39 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨7, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)])) else (if i.val < 42 then (if i.val < 41 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨9, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)]) else (if i.val < 43 then [(⟨9, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else (if i.val < 44 then [(⟨10, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] else [(⟨10, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 49 then (if i.val < 47 then (if i.val < 46 then [(⟨10, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, false)] else [(⟨10, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)]) else (if i.val < 48 then [(⟨10, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, false)] else [(⟨10, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, false)])) else (if i.val < 51 then (if i.val < 50 then [(⟨10, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨11, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)]) else (if i.val < 52 then [(⟨11, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)] else (if i.val < 53 then [(⟨11, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨11, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 63 then (if i.val < 58 then (if i.val < 56 then (if i.val < 55 then [(⟨11, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨11, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨111, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)]) else (if i.val < 57 then [(⟨11, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true), (⟨25, of_decide_eq_true rfl⟩, true)] else [(⟨11, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true), (⟨57, of_decide_eq_true rfl⟩, true)])) else (if i.val < 60 then (if i.val < 59 then [(⟨11, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨11, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)]) else (if i.val < 61 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else (if i.val < 62 then [(⟨11, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else [(⟨11, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 67 then (if i.val < 65 then (if i.val < 64 then [(⟨11, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else [(⟨12, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)]) else (if i.val < 66 then [(⟨12, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)] else [(⟨13, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)])) else (if i.val < 69 then (if i.val < 68 then [(⟨13, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨13, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)]) else (if i.val < 70 then [(⟨13, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else (if i.val < 71 then [(⟨15, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else [(⟨15, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true), (⟨16, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 108 then (if i.val < 90 then (if i.val < 81 then (if i.val < 76 then (if i.val < 74 then (if i.val < 73 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else [(⟨16, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)]) else (if i.val < 75 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false)] else [(⟨17, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)])) else (if i.val < 78 then (if i.val < 77 then [(⟨17, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨33, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)]) else (if i.val < 79 then [(⟨18, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, false)] else (if i.val < 80 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 85 then (if i.val < 83 then (if i.val < 82 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)]) else (if i.val < 84 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)])) else (if i.val < 87 then (if i.val < 86 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)]) else (if i.val < 88 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)] else (if i.val < 89 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 99 then (if i.val < 94 then (if i.val < 92 then (if i.val < 91 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)]) else (if i.val < 93 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)])) else (if i.val < 96 then (if i.val < 95 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)]) else (if i.val < 97 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] else (if i.val < 98 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, false)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 103 then (if i.val < 101 then (if i.val < 100 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)]) else (if i.val < 102 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])) else (if i.val < 105 then (if i.val < 104 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨20, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)]) else (if i.val < 106 then [(⟨20, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)] else (if i.val < 107 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 126 then (if i.val < 117 then (if i.val < 112 then (if i.val < 110 then (if i.val < 109 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, false)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)]) else (if i.val < 111 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)])) else (if i.val < 114 then (if i.val < 113 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)]) else (if i.val < 115 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] else (if i.val < 116 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 121 then (if i.val < 119 then (if i.val < 118 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)]) else (if i.val < 120 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, false)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)])) else (if i.val < 123 then (if i.val < 122 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)]) else (if i.val < 124 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else (if i.val < 125 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 135 then (if i.val < 130 then (if i.val < 128 then (if i.val < 127 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)]) else (if i.val < 129 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)])) else (if i.val < 132 then (if i.val < 131 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)]) else (if i.val < 133 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, false)] else (if i.val < 134 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true), (⟨33, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, false)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true), (⟨3, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 140 then (if i.val < 137 then (if i.val < 136 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true), (⟨110, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨23, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]) else (if i.val < 138 then [(⟨23, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true)] else (if i.val < 139 then [(⟨23, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 142 then (if i.val < 141 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)]) else (if i.val < 143 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else (if i.val < 144 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true)] else [(⟨25, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 217 then (if i.val < 181 then (if i.val < 163 then (if i.val < 154 then (if i.val < 149 then (if i.val < 147 then (if i.val < 146 then [(⟨25, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨25, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)]) else (if i.val < 148 then [(⟨26, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, true)] else [(⟨26, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)])) else (if i.val < 151 then (if i.val < 150 then [(⟨26, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] else [(⟨26, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)]) else (if i.val < 152 then [(⟨26, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else (if i.val < 153 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 158 then (if i.val < 156 then (if i.val < 155 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)]) else (if i.val < 157 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)])) else (if i.val < 160 then (if i.val < 159 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true)]) else (if i.val < 161 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] else (if i.val < 162 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 172 then (if i.val < 167 then (if i.val < 165 then (if i.val < 164 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)]) else (if i.val < 166 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)])) else (if i.val < 169 then (if i.val < 168 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)]) else (if i.val < 170 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else (if i.val < 171 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 176 then (if i.val < 174 then (if i.val < 173 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, false)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)]) else (if i.val < 175 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true), (⟨129, of_decide_eq_true rfl⟩, true)])) else (if i.val < 178 then (if i.val < 177 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)]) else (if i.val < 179 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else (if i.val < 180 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false)] else [(⟨28, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false)])))))) else (if i.val < 199 then (if i.val < 190 then (if i.val < 185 then (if i.val < 183 then (if i.val < 182 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, false)] else [(⟨28, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false)]) else (if i.val < 184 then [(⟨29, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] else [(⟨29, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, true)])) else (if i.val < 187 then (if i.val < 186 then [(⟨29, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨29, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)]) else (if i.val < 188 then [(⟨29, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)] else (if i.val < 189 then [(⟨31, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] else [(⟨31, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 194 then (if i.val < 192 then (if i.val < 191 then [(⟨31, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)] else [(⟨31, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)]) else (if i.val < 193 then [(⟨31, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else [(⟨31, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)])) else (if i.val < 196 then (if i.val < 195 then [(⟨31, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else [(⟨31, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)]) else (if i.val < 197 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else (if i.val < 198 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 208 then (if i.val < 203 then (if i.val < 201 then (if i.val < 200 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)]) else (if i.val < 202 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)])) else (if i.val < 205 then (if i.val < 204 then [(⟨32, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨32, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)]) else (if i.val < 206 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else (if i.val < 207 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 212 then (if i.val < 210 then (if i.val < 209 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)]) else (if i.val < 211 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)] else [(⟨114, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)])) else (if i.val < 214 then (if i.val < 213 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)]) else (if i.val < 215 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else (if i.val < 216 then [(⟨36, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨36, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 253 then (if i.val < 235 then (if i.val < 226 then (if i.val < 221 then (if i.val < 219 then (if i.val < 218 then [(⟨36, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)]) else (if i.val < 220 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)])) else (if i.val < 223 then (if i.val < 222 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)]) else (if i.val < 224 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)] else (if i.val < 225 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 230 then (if i.val < 228 then (if i.val < 227 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)]) else (if i.val < 229 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true), (⟨33, of_decide_eq_true rfl⟩, false)])) else (if i.val < 232 then (if i.val < 231 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)]) else (if i.val < 233 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else (if i.val < 234 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 244 then (if i.val < 239 then (if i.val < 237 then (if i.val < 236 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)]) else (if i.val < 238 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)])) else (if i.val < 241 then (if i.val < 240 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨38, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, true)]) else (if i.val < 242 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else (if i.val < 243 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] else [(⟨39, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 248 then (if i.val < 246 then (if i.val < 245 then [(⟨39, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨39, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 247 then [(⟨39, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else [(⟨39, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)])) else (if i.val < 250 then (if i.val < 249 then [(⟨39, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)] else [(⟨39, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)]) else (if i.val < 251 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else (if i.val < 252 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 271 then (if i.val < 262 then (if i.val < 257 then (if i.val < 255 then (if i.val < 254 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false)]) else (if i.val < 256 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true), (⟨3, of_decide_eq_true rfl⟩, true)])) else (if i.val < 259 then (if i.val < 258 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true), (⟨123, of_decide_eq_true rfl⟩, false)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, true)]) else (if i.val < 260 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else (if i.val < 261 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true), (⟨129, of_decide_eq_true rfl⟩, true), (⟨62, of_decide_eq_true rfl⟩, false)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true), (⟨29, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 266 then (if i.val < 264 then (if i.val < 263 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)]) else (if i.val < 265 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)])) else (if i.val < 268 then (if i.val < 267 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)]) else (if i.val < 269 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else (if i.val < 270 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 280 then (if i.val < 275 then (if i.val < 273 then (if i.val < 272 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true), (⟨110, of_decide_eq_true rfl⟩, false)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 274 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true), (⟨62, of_decide_eq_true rfl⟩, false)])) else (if i.val < 277 then (if i.val < 276 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)]) else (if i.val < 278 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)] else (if i.val < 279 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 285 then (if i.val < 282 then (if i.val < 281 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)]) else (if i.val < 283 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 284 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 287 then (if i.val < 286 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)]) else (if i.val < 288 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)] else (if i.val < 289 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true), (⟨58, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)]))))))))) else (if i.val < 435 then (if i.val < 362 then (if i.val < 326 then (if i.val < 308 then (if i.val < 299 then (if i.val < 294 then (if i.val < 292 then (if i.val < 291 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true), (⟨123, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true), (⟨140, of_decide_eq_true rfl⟩, true)]) else (if i.val < 293 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true), (⟨123, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)])) else (if i.val < 296 then (if i.val < 295 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)]) else (if i.val < 297 then [(⟨44, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)] else (if i.val < 298 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 303 then (if i.val < 301 then (if i.val < 300 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)]) else (if i.val < 302 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)])) else (if i.val < 305 then (if i.val < 304 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)]) else (if i.val < 306 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)] else (if i.val < 307 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 317 then (if i.val < 312 then (if i.val < 310 then (if i.val < 309 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)]) else (if i.val < 311 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)])) else (if i.val < 314 then (if i.val < 313 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)]) else (if i.val < 315 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else (if i.val < 316 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 321 then (if i.val < 319 then (if i.val < 318 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)]) else (if i.val < 320 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)])) else (if i.val < 323 then (if i.val < 322 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)]) else (if i.val < 324 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, false)] else (if i.val < 325 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 344 then (if i.val < 335 then (if i.val < 330 then (if i.val < 328 then (if i.val < 327 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨46, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false)]) else (if i.val < 329 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)])) else (if i.val < 332 then (if i.val < 331 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 333 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else (if i.val < 334 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true), (⟨80, of_decide_eq_true rfl⟩, true)] else [(⟨47, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 339 then (if i.val < 337 then (if i.val < 336 then [(⟨47, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else [(⟨47, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)]) else (if i.val < 338 then [(⟨47, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else [(⟨47, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)])) else (if i.val < 341 then (if i.val < 340 then [(⟨47, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨47, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true), (⟨72, of_decide_eq_true rfl⟩, true)]) else (if i.val < 342 then [(⟨47, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true), (⟨28, of_decide_eq_true rfl⟩, true)] else (if i.val < 343 then [(⟨47, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else [(⟨47, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 353 then (if i.val < 348 then (if i.val < 346 then (if i.val < 345 then [(⟨47, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)]) else (if i.val < 347 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨31, of_decide_eq_true rfl⟩, true)] else [(⟨49, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true), (⟨33, of_decide_eq_true rfl⟩, true)])) else (if i.val < 350 then (if i.val < 349 then [(⟨49, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true), (⟨3, of_decide_eq_true rfl⟩, true)] else [(⟨49, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true), (⟨85, of_decide_eq_true rfl⟩, true)]) else (if i.val < 351 then [(⟨49, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true), (⟨87, of_decide_eq_true rfl⟩, true)] else (if i.val < 352 then [(⟨49, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true), (⟨88, of_decide_eq_true rfl⟩, true)] else [(⟨49, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true), (⟨22, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 357 then (if i.val < 355 then (if i.val < 354 then [(⟨49, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)] else [(⟨49, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)]) else (if i.val < 356 then [(⟨49, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] else [(⟨49, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)])) else (if i.val < 359 then (if i.val < 358 then [(⟨49, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)] else [(⟨49, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true), (⟨110, of_decide_eq_true rfl⟩, false)]) else (if i.val < 360 then [(⟨49, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] else (if i.val < 361 then [(⟨49, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] else [(⟨49, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 398 then (if i.val < 380 then (if i.val < 371 then (if i.val < 366 then (if i.val < 364 then (if i.val < 363 then [(⟨49, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] else [(⟨51, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)]) else (if i.val < 365 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)] else [(⟨51, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)])) else (if i.val < 368 then (if i.val < 367 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else [(⟨51, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)]) else (if i.val < 369 then [(⟨52, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true), (⟨28, of_decide_eq_true rfl⟩, true)] else (if i.val < 370 then [(⟨52, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, false)] else [(⟨53, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 375 then (if i.val < 373 then (if i.val < 372 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)] else [(⟨53, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)]) else (if i.val < 374 then [(⟨54, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)] else [(⟨54, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)])) else (if i.val < 377 then (if i.val < 376 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else [(⟨56, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)]) else (if i.val < 378 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, true)] else (if i.val < 379 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] else [(⟨56, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 389 then (if i.val < 384 then (if i.val < 382 then (if i.val < 381 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨57, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)]) else (if i.val < 383 then [(⟨57, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, true)] else [(⟨57, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)])) else (if i.val < 386 then (if i.val < 385 then [(⟨57, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨57, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)]) else (if i.val < 387 then [(⟨57, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)] else (if i.val < 388 then [(⟨57, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨57, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 393 then (if i.val < 391 then (if i.val < 390 then [(⟨57, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else [(⟨57, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true)]) else (if i.val < 392 then [(⟨57, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, false)] else [(⟨57, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)])) else (if i.val < 395 then (if i.val < 394 then [(⟨57, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)] else [(⟨57, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 396 then [(⟨57, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else (if i.val < 397 then [(⟨57, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨57, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 416 then (if i.val < 407 then (if i.val < 402 then (if i.val < 400 then (if i.val < 399 then [(⟨57, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] else [(⟨57, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)]) else (if i.val < 401 then [(⟨57, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨57, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)])) else (if i.val < 404 then (if i.val < 403 then [(⟨60, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨61, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)]) else (if i.val < 405 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else (if i.val < 406 then [(⟨61, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else [(⟨61, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 411 then (if i.val < 409 then (if i.val < 408 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨61, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)]) else (if i.val < 410 then [(⟨61, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else [(⟨132, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)])) else (if i.val < 413 then (if i.val < 412 then [(⟨61, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)] else [(⟨61, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)]) else (if i.val < 414 then [(⟨61, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else (if i.val < 415 then [(⟨131, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)] else [(⟨61, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, false)]))))) else (if i.val < 425 then (if i.val < 420 then (if i.val < 418 then (if i.val < 417 then [(⟨62, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨62, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)]) else (if i.val < 419 then [(⟨62, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)] else [(⟨63, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)])) else (if i.val < 422 then (if i.val < 421 then [(⟨63, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)] else [(⟨64, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)]) else (if i.val < 423 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else (if i.val < 424 then [(⟨65, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨65, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 430 then (if i.val < 427 then (if i.val < 426 then [(⟨65, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else [(⟨66, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)]) else (if i.val < 428 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else (if i.val < 429 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 432 then (if i.val < 431 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)] else [(⟨133, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)]) else (if i.val < 433 then [(⟨73, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else (if i.val < 434 then [(⟨73, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨73, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 507 then (if i.val < 471 then (if i.val < 453 then (if i.val < 444 then (if i.val < 439 then (if i.val < 437 then (if i.val < 436 then [(⟨73, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)] else [(⟨73, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)]) else (if i.val < 438 then [(⟨73, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)] else [(⟨74, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)])) else (if i.val < 441 then (if i.val < 440 then [(⟨74, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)] else [(⟨74, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)]) else (if i.val < 442 then [(⟨74, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else (if i.val < 443 then [(⟨75, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)] else [(⟨75, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 448 then (if i.val < 446 then (if i.val < 445 then [(⟨75, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨75, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)]) else (if i.val < 447 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] else [(⟨76, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)])) else (if i.val < 450 then (if i.val < 449 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)] else [(⟨133, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true), (⟨88, of_decide_eq_true rfl⟩, true)]) else (if i.val < 451 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else (if i.val < 452 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨78, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 462 then (if i.val < 457 then (if i.val < 455 then (if i.val < 454 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨78, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)]) else (if i.val < 456 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else [(⟨78, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true), (⟨96, of_decide_eq_true rfl⟩, true)])) else (if i.val < 459 then (if i.val < 458 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨78, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 460 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else (if i.val < 461 then [(⟨139, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨139, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 466 then (if i.val < 464 then (if i.val < 463 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, false)] else [(⟨79, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)]) else (if i.val < 465 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else [(⟨79, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, true)])) else (if i.val < 468 then (if i.val < 467 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨79, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)]) else (if i.val < 469 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else (if i.val < 470 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else [(⟨79, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 489 then (if i.val < 480 then (if i.val < 475 then (if i.val < 473 then (if i.val < 472 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] else [(⟨79, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]) else (if i.val < 474 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else [(⟨79, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)])) else (if i.val < 477 then (if i.val < 476 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else [(⟨79, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)]) else (if i.val < 478 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else (if i.val < 479 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨80, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 484 then (if i.val < 482 then (if i.val < 481 then [(⟨80, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)] else [(⟨80, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]) else (if i.val < 483 then [(⟨80, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)] else [(⟨80, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)])) else (if i.val < 486 then (if i.val < 485 then [(⟨80, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true)] else [(⟨80, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 487 then [(⟨80, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)] else (if i.val < 488 then [(⟨80, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else [(⟨80, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 498 then (if i.val < 493 then (if i.val < 491 then (if i.val < 490 then [(⟨80, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)] else [(⟨80, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)]) else (if i.val < 492 then [(⟨80, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] else [(⟨80, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)])) else (if i.val < 495 then (if i.val < 494 then [(⟨80, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, false)] else [(⟨80, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true), (⟨68, of_decide_eq_true rfl⟩, false)]) else (if i.val < 496 then [(⟨80, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)] else (if i.val < 497 then [(⟨80, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 502 then (if i.val < 500 then (if i.val < 499 then [(⟨116, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false)] else [(⟨116, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false)]) else (if i.val < 501 then [(⟨81, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] else [(⟨81, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)])) else (if i.val < 504 then (if i.val < 503 then [(⟨81, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, true)] else [(⟨81, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, true)]) else (if i.val < 505 then [(⟨82, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)] else (if i.val < 506 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true), (⟨33, of_decide_eq_true rfl⟩, true)] else [(⟨87, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true), (⟨3, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 543 then (if i.val < 525 then (if i.val < 516 then (if i.val < 511 then (if i.val < 509 then (if i.val < 508 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true), (⟨149, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true), (⟨110, of_decide_eq_true rfl⟩, false)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)]) else (if i.val < 510 then [(⟨84, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨84, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)])) else (if i.val < 513 then (if i.val < 512 then [(⟨84, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨84, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)]) else (if i.val < 514 then [(⟨92, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] else (if i.val < 515 then [(⟨84, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else [(⟨84, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 520 then (if i.val < 518 then (if i.val < 517 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] else [(⟨85, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)]) else (if i.val < 519 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)])) else (if i.val < 522 then (if i.val < 521 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] else [(⟨85, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)]) else (if i.val < 523 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else (if i.val < 524 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨85, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 534 then (if i.val < 529 then (if i.val < 527 then (if i.val < 526 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else [(⟨85, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)]) else (if i.val < 528 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else [(⟨86, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])) else (if i.val < 531 then (if i.val < 530 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨87, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)]) else (if i.val < 532 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else (if i.val < 533 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨87, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 538 then (if i.val < 536 then (if i.val < 535 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 537 then [(⟨88, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true), (⟨78, of_decide_eq_true rfl⟩, true)] else [(⟨88, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)])) else (if i.val < 540 then (if i.val < 539 then [(⟨88, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] else [(⟨88, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 541 then [(⟨88, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)] else (if i.val < 542 then [(⟨88, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else [(⟨88, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 561 then (if i.val < 552 then (if i.val < 547 then (if i.val < 545 then (if i.val < 544 then [(⟨88, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)] else [(⟨88, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)]) else (if i.val < 546 then [(⟨88, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)] else [(⟨89, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)])) else (if i.val < 549 then (if i.val < 548 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)]) else (if i.val < 550 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else (if i.val < 551 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else [(⟨92, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 556 then (if i.val < 554 then (if i.val < 553 then [(⟨92, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else [(⟨92, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)]) else (if i.val < 555 then [(⟨92, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)] else [(⟨92, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)])) else (if i.val < 558 then (if i.val < 557 then [(⟨92, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)] else [(⟨92, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)]) else (if i.val < 559 then [(⟨92, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else (if i.val < 560 then [(⟨92, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨92, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 570 then (if i.val < 565 then (if i.val < 563 then (if i.val < 562 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, false)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, false)]) else (if i.val < 564 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨93, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)])) else (if i.val < 567 then (if i.val < 566 then [(⟨131, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)] else [(⟨93, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)]) else (if i.val < 568 then [(⟨93, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else (if i.val < 569 then [(⟨93, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)] else [(⟨93, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 575 then (if i.val < 572 then (if i.val < 571 then [(⟨93, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨93, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)]) else (if i.val < 573 then [(⟨93, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else (if i.val < 574 then [(⟨131, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨93, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 577 then (if i.val < 576 then [(⟨93, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨93, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)]) else (if i.val < 578 then [(⟨93, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else (if i.val < 579 then [(⟨94, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, false)])))))))))) else (if i.val < 870 then (if i.val < 725 then (if i.val < 652 then (if i.val < 616 then (if i.val < 598 then (if i.val < 589 then (if i.val < 584 then (if i.val < 582 then (if i.val < 581 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, false)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, false)]) else (if i.val < 583 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, false)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, false)])) else (if i.val < 586 then (if i.val < 585 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, false)] else [(⟨146, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, false)]) else (if i.val < 587 then [(⟨113, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else (if i.val < 588 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨95, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 593 then (if i.val < 591 then (if i.val < 590 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)] else [(⟨95, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)]) else (if i.val < 592 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)] else [(⟨95, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)])) else (if i.val < 595 then (if i.val < 594 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨95, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)]) else (if i.val < 596 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 597 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)] else [(⟨95, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 607 then (if i.val < 602 then (if i.val < 600 then (if i.val < 599 then [(⟨70, of_decide_eq_true rfl⟩, true), (⟨46, of_decide_eq_true rfl⟩, true)] else [(⟨132, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, true), (⟨119, of_decide_eq_true rfl⟩, true)]) else (if i.val < 601 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true), (⟨85, of_decide_eq_true rfl⟩, true)] else [(⟨116, of_decide_eq_true rfl⟩, true), (⟨33, of_decide_eq_true rfl⟩, true)])) else (if i.val < 604 then (if i.val < 603 then [(⟨129, of_decide_eq_true rfl⟩, true), (⟨94, of_decide_eq_true rfl⟩, true)] else [(⟨132, of_decide_eq_true rfl⟩, true), (⟨11, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨25, of_decide_eq_true rfl⟩, true)]) else (if i.val < 605 then [(⟨132, of_decide_eq_true rfl⟩, true), (⟨11, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨57, of_decide_eq_true rfl⟩, true)] else (if i.val < 606 then [(⟨132, of_decide_eq_true rfl⟩, true), (⟨11, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨88, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else [(⟨132, of_decide_eq_true rfl⟩, true), (⟨11, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨88, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 611 then (if i.val < 609 then (if i.val < 608 then [(⟨132, of_decide_eq_true rfl⟩, true), (⟨11, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨101, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else [(⟨132, of_decide_eq_true rfl⟩, true), (⟨11, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨101, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)]) else (if i.val < 610 then [(⟨116, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)])) else (if i.val < 613 then (if i.val < 612 then [(⟨98, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨98, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)]) else (if i.val < 614 then [(⟨98, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)] else (if i.val < 615 then [(⟨98, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨98, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 634 then (if i.val < 625 then (if i.val < 620 then (if i.val < 618 then (if i.val < 617 then [(⟨149, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)] else [(⟨79, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)]) else (if i.val < 619 then [(⟨99, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨99, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])) else (if i.val < 622 then (if i.val < 621 then [(⟨99, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨99, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 623 then [(⟨99, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)] else (if i.val < 624 then [(⟨99, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨99, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 629 then (if i.val < 627 then (if i.val < 626 then [(⟨99, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] else [(⟨99, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)]) else (if i.val < 628 then [(⟨99, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, true)] else [(⟨99, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])) else (if i.val < 631 then (if i.val < 630 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]) else (if i.val < 632 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else (if i.val < 633 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 643 then (if i.val < 638 then (if i.val < 636 then (if i.val < 635 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]) else (if i.val < 637 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)])) else (if i.val < 640 then (if i.val < 639 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, false)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)]) else (if i.val < 641 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)] else (if i.val < 642 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true), (⟨141, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 647 then (if i.val < 645 then (if i.val < 644 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true), (⟨141, of_decide_eq_true rfl⟩, true)] else [(⟨102, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)]) else (if i.val < 646 then [(⟨102, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨102, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)])) else (if i.val < 649 then (if i.val < 648 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)]) else (if i.val < 650 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else (if i.val < 651 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true), (⟨62, of_decide_eq_true rfl⟩, false)]))))))) else (if i.val < 688 then (if i.val < 670 then (if i.val < 661 then (if i.val < 656 then (if i.val < 654 then (if i.val < 653 then [(⟨26, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else [(⟨104, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)]) else (if i.val < 655 then [(⟨105, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)])) else (if i.val < 658 then (if i.val < 657 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)] else [(⟨107, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)]) else (if i.val < 659 then [(⟨107, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false)] else (if i.val < 660 then [(⟨107, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] else [(⟨108, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 665 then (if i.val < 663 then (if i.val < 662 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨108, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]) else (if i.val < 664 then [(⟨109, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)] else [(⟨109, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)])) else (if i.val < 667 then (if i.val < 666 then [(⟨109, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨109, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)]) else (if i.val < 668 then [(⟨109, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 669 then [(⟨109, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] else [(⟨109, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 679 then (if i.val < 674 then (if i.val < 672 then (if i.val < 671 then [(⟨109, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨109, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)]) else (if i.val < 673 then [(⟨109, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨109, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)])) else (if i.val < 676 then (if i.val < 675 then [(⟨109, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨109, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)]) else (if i.val < 677 then [(⟨109, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else (if i.val < 678 then [(⟨109, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)] else [(⟨109, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 683 then (if i.val < 681 then (if i.val < 680 then [(⟨109, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else [(⟨109, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)]) else (if i.val < 682 then [(⟨110, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else [(⟨110, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)])) else (if i.val < 685 then (if i.val < 684 then [(⟨110, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨110, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)]) else (if i.val < 686 then [(⟨110, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true), (⟨3, of_decide_eq_true rfl⟩, false)] else (if i.val < 687 then [(⟨110, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 706 then (if i.val < 697 then (if i.val < 692 then (if i.val < 690 then (if i.val < 689 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)]) else (if i.val < 691 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)])) else (if i.val < 694 then (if i.val < 693 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)]) else (if i.val < 695 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true), (⟨29, of_decide_eq_true rfl⟩, false)] else (if i.val < 696 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true), (⟨70, of_decide_eq_true rfl⟩, false)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true), (⟨62, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 701 then (if i.val < 699 then (if i.val < 698 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true), (⟨3, of_decide_eq_true rfl⟩, false)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true), (⟨96, of_decide_eq_true rfl⟩, true)]) else (if i.val < 700 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])) else (if i.val < 703 then (if i.val < 702 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨114, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 704 then [(⟨114, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else (if i.val < 705 then [(⟨114, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 715 then (if i.val < 710 then (if i.val < 708 then (if i.val < 707 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)]) else (if i.val < 709 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])) else (if i.val < 712 then (if i.val < 711 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)]) else (if i.val < 713 then [(⟨114, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else (if i.val < 714 then [(⟨114, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] else [(⟨114, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 720 then (if i.val < 717 then (if i.val < 716 then [(⟨114, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else [(⟨114, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)]) else (if i.val < 718 then [(⟨114, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] else (if i.val < 719 then [(⟨114, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)] else [(⟨114, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 722 then (if i.val < 721 then [(⟨114, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] else [(⟨114, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)]) else (if i.val < 723 then [(⟨114, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else (if i.val < 724 then [(⟨114, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨114, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true), (⟨16, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 797 then (if i.val < 761 then (if i.val < 743 then (if i.val < 734 then (if i.val < 729 then (if i.val < 727 then (if i.val < 726 then [(⟨116, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨116, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)]) else (if i.val < 728 then [(⟨116, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)] else [(⟨116, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])) else (if i.val < 731 then (if i.val < 730 then [(⟨116, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)] else [(⟨116, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)]) else (if i.val < 732 then [(⟨116, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else (if i.val < 733 then [(⟨116, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false)] else [(⟨116, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 738 then (if i.val < 736 then (if i.val < 735 then [(⟨116, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false)] else [(⟨116, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)]) else (if i.val < 737 then [(⟨116, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] else [(⟨116, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false)])) else (if i.val < 740 then (if i.val < 739 then [(⟨116, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)] else [(⟨92, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)]) else (if i.val < 741 then [(⟨116, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else (if i.val < 742 then [(⟨116, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨116, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 752 then (if i.val < 747 then (if i.val < 745 then (if i.val < 744 then [(⟨116, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else [(⟨117, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)]) else (if i.val < 746 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] else [(⟨117, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, true)])) else (if i.val < 749 then (if i.val < 748 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨117, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)]) else (if i.val < 750 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else (if i.val < 751 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true), (⟨72, of_decide_eq_true rfl⟩, true)] else [(⟨119, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 756 then (if i.val < 754 then (if i.val < 753 then [(⟨119, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, false)] else [(⟨119, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)]) else (if i.val < 755 then [(⟨119, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, true)] else [(⟨119, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)])) else (if i.val < 758 then (if i.val < 757 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)] else [(⟨120, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false)]) else (if i.val < 759 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)] else (if i.val < 760 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] else [(⟨120, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 779 then (if i.val < 770 then (if i.val < 765 then (if i.val < 763 then (if i.val < 762 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else [(⟨133, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false)]) else (if i.val < 764 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false)] else [(⟨133, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, false)])) else (if i.val < 767 then (if i.val < 766 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false)] else [(⟨133, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)]) else (if i.val < 768 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else (if i.val < 769 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨120, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 774 then (if i.val < 772 then (if i.val < 771 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)] else [(⟨121, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)]) else (if i.val < 773 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] else [(⟨123, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)])) else (if i.val < 776 then (if i.val < 775 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)] else [(⟨123, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)]) else (if i.val < 777 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else (if i.val < 778 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨123, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 788 then (if i.val < 783 then (if i.val < 781 then (if i.val < 780 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)] else [(⟨127, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 782 then [(⟨127, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else [(⟨127, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true), (⟨101, of_decide_eq_true rfl⟩, true)])) else (if i.val < 785 then (if i.val < 784 then [(⟨127, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨124, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)]) else (if i.val < 786 then [(⟨124, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)] else (if i.val < 787 then [(⟨124, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, false)] else [(⟨124, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 792 then (if i.val < 790 then (if i.val < 789 then [(⟨124, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)] else [(⟨124, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, true)]) else (if i.val < 791 then [(⟨125, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨125, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)])) else (if i.val < 794 then (if i.val < 793 then [(⟨125, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true), (⟨139, of_decide_eq_true rfl⟩, true)] else [(⟨125, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true), (⟨138, of_decide_eq_true rfl⟩, true)]) else (if i.val < 795 then [(⟨125, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else (if i.val < 796 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 833 then (if i.val < 815 then (if i.val < 806 then (if i.val < 801 then (if i.val < 799 then (if i.val < 798 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)]) else (if i.val < 800 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else [(⟨127, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)])) else (if i.val < 803 then (if i.val < 802 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)]) else (if i.val < 804 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)] else (if i.val < 805 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 810 then (if i.val < 808 then (if i.val < 807 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true)]) else (if i.val < 809 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)])) else (if i.val < 812 then (if i.val < 811 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)]) else (if i.val < 813 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, true)] else (if i.val < 814 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 824 then (if i.val < 819 then (if i.val < 817 then (if i.val < 816 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 818 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)])) else (if i.val < 821 then (if i.val < 820 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)]) else (if i.val < 822 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] else (if i.val < 823 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 828 then (if i.val < 826 then (if i.val < 825 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)]) else (if i.val < 827 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)])) else (if i.val < 830 then (if i.val < 829 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)]) else (if i.val < 831 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)] else (if i.val < 832 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 851 then (if i.val < 842 then (if i.val < 837 then (if i.val < 835 then (if i.val < 834 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨130, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)]) else (if i.val < 836 then [(⟨130, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)] else [(⟨130, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)])) else (if i.val < 839 then (if i.val < 838 then [(⟨131, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨131, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)]) else (if i.val < 840 then [(⟨131, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else (if i.val < 841 then [(⟨131, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨131, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 846 then (if i.val < 844 then (if i.val < 843 then [(⟨131, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else [(⟨131, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)]) else (if i.val < 845 then [(⟨131, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨131, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)])) else (if i.val < 848 then (if i.val < 847 then [(⟨132, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else [(⟨132, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)]) else (if i.val < 849 then [(⟨132, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else (if i.val < 850 then [(⟨132, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)] else [(⟨132, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 860 then (if i.val < 855 then (if i.val < 853 then (if i.val < 852 then [(⟨132, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨132, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)]) else (if i.val < 854 then [(⟨132, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨132, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)])) else (if i.val < 857 then (if i.val < 856 then [(⟨132, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true)] else [(⟨132, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)]) else (if i.val < 858 then [(⟨132, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)] else (if i.val < 859 then [(⟨132, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, false)] else [(⟨132, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 865 then (if i.val < 862 then (if i.val < 861 then [(⟨132, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)] else [(⟨132, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)]) else (if i.val < 863 then [(⟨132, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else (if i.val < 864 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else [(⟨133, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 867 then (if i.val < 866 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)] else [(⟨133, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)]) else (if i.val < 868 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else (if i.val < 869 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨133, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)]))))))))) else (if i.val < 1015 then (if i.val < 942 then (if i.val < 906 then (if i.val < 888 then (if i.val < 879 then (if i.val < 874 then (if i.val < 872 then (if i.val < 871 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)] else [(⟨137, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)]) else (if i.val < 873 then [(⟨137, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] else [(⟨137, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)])) else (if i.val < 876 then (if i.val < 875 then [(⟨137, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨137, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)]) else (if i.val < 877 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else (if i.val < 878 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)] else [(⟨138, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 883 then (if i.val < 881 then (if i.val < 880 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)] else [(⟨138, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)]) else (if i.val < 882 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨138, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)])) else (if i.val < 885 then (if i.val < 884 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)] else [(⟨138, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 886 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else (if i.val < 887 then [(⟨139, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)] else [(⟨139, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 897 then (if i.val < 892 then (if i.val < 890 then (if i.val < 889 then [(⟨139, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] else [(⟨139, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)]) else (if i.val < 891 then [(⟨141, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨25, of_decide_eq_true rfl⟩, true)] else [(⟨141, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨57, of_decide_eq_true rfl⟩, true)])) else (if i.val < 894 then (if i.val < 893 then [(⟨141, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] else [(⟨141, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true)]) else (if i.val < 895 then [(⟨141, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else (if i.val < 896 then [(⟨141, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨141, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 901 then (if i.val < 899 then (if i.val < 898 then [(⟨141, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)] else [(⟨141, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 900 then [(⟨141, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨141, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])) else (if i.val < 903 then (if i.val < 902 then [(⟨141, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨141, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)]) else (if i.val < 904 then [(⟨141, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else (if i.val < 905 then [(⟨141, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else [(⟨142, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 924 then (if i.val < 915 then (if i.val < 910 then (if i.val < 908 then (if i.val < 907 then [(⟨143, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨143, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)]) else (if i.val < 909 then [(⟨143, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨143, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)])) else (if i.val < 912 then (if i.val < 911 then [(⟨143, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨144, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)]) else (if i.val < 913 then [(⟨145, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else (if i.val < 914 then [(⟨146, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨146, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 919 then (if i.val < 917 then (if i.val < 916 then [(⟨146, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨146, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)]) else (if i.val < 918 then [(⟨131, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else [(⟨148, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)])) else (if i.val < 921 then (if i.val < 920 then [(⟨131, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)] else [(⟨131, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)]) else (if i.val < 922 then [(⟨131, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else (if i.val < 923 then [(⟨149, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨149, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 933 then (if i.val < 928 then (if i.val < 926 then (if i.val < 925 then [(⟨149, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)] else [(⟨84, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)]) else (if i.val < 927 then [(⟨149, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else [(⟨149, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)])) else (if i.val < 930 then (if i.val < 929 then [(⟨149, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] else [(⟨149, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)]) else (if i.val < 931 then [(⟨149, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else (if i.val < 932 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 937 then (if i.val < 935 then (if i.val < 934 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, false)]) else (if i.val < 936 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)])) else (if i.val < 939 then (if i.val < 938 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)]) else (if i.val < 940 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)] else (if i.val < 941 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 978 then (if i.val < 960 then (if i.val < 951 then (if i.val < 946 then (if i.val < 944 then (if i.val < 943 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)]) else (if i.val < 945 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, false)])) else (if i.val < 948 then (if i.val < 947 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, false)]) else (if i.val < 949 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)] else (if i.val < 950 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 955 then (if i.val < 953 then (if i.val < 952 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)]) else (if i.val < 954 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)])) else (if i.val < 957 then (if i.val < 956 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, false)]) else (if i.val < 958 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else (if i.val < 959 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨31, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 969 then (if i.val < 964 then (if i.val < 962 then (if i.val < 961 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)]) else (if i.val < 963 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, true)])) else (if i.val < 966 then (if i.val < 965 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)]) else (if i.val < 967 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else (if i.val < 968 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 973 then (if i.val < 971 then (if i.val < 970 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]) else (if i.val < 972 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])) else (if i.val < 975 then (if i.val < 974 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)]) else (if i.val < 976 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] else (if i.val < 977 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 996 then (if i.val < 987 then (if i.val < 982 then (if i.val < 980 then (if i.val < 979 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)]) else (if i.val < 981 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)])) else (if i.val < 984 then (if i.val < 983 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)]) else (if i.val < 985 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else (if i.val < 986 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 991 then (if i.val < 989 then (if i.val < 988 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)]) else (if i.val < 990 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)])) else (if i.val < 993 then (if i.val < 992 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, false)]) else (if i.val < 994 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else (if i.val < 995 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1005 then (if i.val < 1000 then (if i.val < 998 then (if i.val < 997 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)]) else (if i.val < 999 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1002 then (if i.val < 1001 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1003 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 1004 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1010 then (if i.val < 1007 then (if i.val < 1006 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1008 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)] else (if i.val < 1009 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1012 then (if i.val < 1011 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1013 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true)] else (if i.val < 1014 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 1088 then (if i.val < 1051 then (if i.val < 1033 then (if i.val < 1024 then (if i.val < 1019 then (if i.val < 1017 then (if i.val < 1016 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1018 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1021 then (if i.val < 1020 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1022 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else (if i.val < 1023 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1028 then (if i.val < 1026 then (if i.val < 1025 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1027 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1030 then (if i.val < 1029 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1031 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)] else (if i.val < 1032 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1042 then (if i.val < 1037 then (if i.val < 1035 then (if i.val < 1034 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1036 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1039 then (if i.val < 1038 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1040 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)] else (if i.val < 1041 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1046 then (if i.val < 1044 then (if i.val < 1043 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1045 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1048 then (if i.val < 1047 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1049 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else (if i.val < 1050 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1069 then (if i.val < 1060 then (if i.val < 1055 then (if i.val < 1053 then (if i.val < 1052 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1054 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1057 then (if i.val < 1056 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1058 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)] else (if i.val < 1059 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1064 then (if i.val < 1062 then (if i.val < 1061 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1063 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1066 then (if i.val < 1065 then [(⟨61, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨114, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1067 then [(⟨116, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else (if i.val < 1068 then [(⟨84, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨92, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1078 then (if i.val < 1073 then (if i.val < 1071 then (if i.val < 1070 then [(⟨133, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1072 then [(⟨120, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨39, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1075 then (if i.val < 1074 then [(⟨118, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨146, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1076 then [(⟨131, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else (if i.val < 1077 then [(⟨132, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨144, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1083 then (if i.val < 1080 then (if i.val < 1079 then [(⟨109, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨26, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1081 then [(⟨95, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else (if i.val < 1082 then [(⟨25, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨102, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1085 then (if i.val < 1084 then [(⟨27, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1086 then [(⟨88, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else (if i.val < 1087 then [(⟨89, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨137, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 1124 then (if i.val < 1106 then (if i.val < 1097 then (if i.val < 1092 then (if i.val < 1090 then (if i.val < 1089 then [(⟨139, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨149, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1091 then [(⟨83, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨32, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1094 then (if i.val < 1093 then [(⟨45, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨66, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1095 then [(⟨115, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else (if i.val < 1096 then [(⟨103, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1101 then (if i.val < 1099 then (if i.val < 1098 then [(⟨121, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1100 then [(⟨41, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨79, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1103 then (if i.val < 1102 then [(⟨141, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1104 then [(⟨138, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else (if i.val < 1105 then [(⟨51, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1115 then (if i.val < 1110 then (if i.val < 1108 then (if i.val < 1107 then [(⟨24, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨113, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1109 then [(⟨4, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨73, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1112 then (if i.val < 1111 then [(⟨6, of_decide_eq_true rfl⟩, true), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨5, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1113 then [(⟨61, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)] else (if i.val < 1114 then [(⟨114, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨116, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1119 then (if i.val < 1117 then (if i.val < 1116 then [(⟨84, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨92, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1118 then [(⟨133, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1121 then (if i.val < 1120 then [(⟨120, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨39, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1122 then [(⟨118, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)] else (if i.val < 1123 then [(⟨146, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨131, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1142 then (if i.val < 1133 then (if i.val < 1128 then (if i.val < 1126 then (if i.val < 1125 then [(⟨132, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨144, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1127 then [(⟨109, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨26, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1130 then (if i.val < 1129 then [(⟨95, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨25, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1131 then [(⟨102, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)] else (if i.val < 1132 then [(⟨27, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1137 then (if i.val < 1135 then (if i.val < 1134 then [(⟨88, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨89, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1136 then [(⟨137, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨139, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1139 then (if i.val < 1138 then [(⟨149, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1140 then [(⟨32, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)] else (if i.val < 1141 then [(⟨45, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨66, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1151 then (if i.val < 1146 then (if i.val < 1144 then (if i.val < 1143 then [(⟨115, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨103, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1145 then [(⟨90, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨121, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1148 then (if i.val < 1147 then [(⟨100, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨41, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1149 then [(⟨79, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)] else (if i.val < 1150 then [(⟨141, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1156 then (if i.val < 1153 then (if i.val < 1152 then [(⟨138, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨51, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1154 then [(⟨111, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)] else (if i.val < 1155 then [(⟨24, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1158 then (if i.val < 1157 then [(⟨73, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨6, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1159 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)] else (if i.val < 1160 then [(⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨133, of_decide_eq_true rfl⟩, true)])))))))))))
/-- The coverage subtree at node 2; `checked2` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert2 : Certificate 152 598 1161 := (.reject ⟨1159, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked2 : Certificate.checkMask projection candidates clauses 0 4194304 cert2 = true := by
  decide +kernel
/-- The coverage subtree at node 4; `checked4` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert4 : Certificate 152 598 1161 := (.reject ⟨88, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked4 : Certificate.checkMask projection candidates clauses 4194304 549755813888 cert4 = true := by
  decide +kernel
/-- The coverage subtree at node 6; `checked6` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert6 : Certificate 152 598 1161 := (.reject ⟨89, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked6 : Certificate.checkMask projection candidates clauses 549760008192 1237940039285380274899124224 cert6 = true := by
  decide +kernel
/-- The coverage subtree at node 8; `checked8` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert8 : Certificate 152 598 1161 := (.reject ⟨90, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked8 : Certificate.checkMask projection candidates clauses 1237940039285380824659132416 158456325028528675187087900672 cert8 = true := by
  decide +kernel
/-- The coverage subtree at node 10; `checked10` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert10 : Certificate 152 598 1161 := (.reject ⟨91, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked10 : Certificate.checkMask projection candidates clauses 159694265067814056011747033088 1267650600228229401496703205376 cert10 = true := by
  decide +kernel
/-- The coverage subtree at node 12; `checked12` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert12 : Certificate 152 598 1161 := (.reject ⟨92, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked12 : Certificate.checkMask projection candidates clauses 1427344865296043457508450238464 1329227995784915872903807060280344576 cert12 = true := by
  decide +kernel
/-- The coverage subtree at node 14; `checked14` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert14 : Certificate 152 598 1161 := (.reject ⟨93, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked14 : Certificate.checkMask projection candidates clauses 1329229423129781168947264568730583040 89202980794122492566142873090593446023921664 cert14 = true := by
  decide +kernel
/-- The coverage subtree at node 16; `checked16` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert16 : Certificate 152 598 1161 := (.reject ⟨244, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked16 : Certificate.checkMask projection candidates clauses 89202982123351915695924042037858014754504704 2199023255552 cert16 = true := by
  decide +kernel
/-- The coverage subtree at node 18; `checked18` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert18 : Certificate 152 598 1161 := (.reject ⟨245, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked18 : Certificate.checkMask projection candidates clauses 89202982123351915695924042037860213777760256 9671406556917033397649408 cert18 = true := by
  decide +kernel
/-- The coverage subtree at node 20; `checked20` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert20 : Certificate 152 598 1161 := (.reject ⟨246, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked20 : Certificate.checkMask projection candidates clauses 89202982123351915705595448594777247175409664 10141204801825835211973625643008 cert20 = true := by
  decide +kernel
/-- The coverage subtree at node 22; `checked22` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert22 : Certificate 152 598 1161 := (.reject ⟨251, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked22 : Certificate.checkMask projection candidates clauses 89202982123362056910397274429989220801052672 1099511627776 cert22 = true := by
  decide +kernel
/-- The coverage subtree at node 24; `checked24` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert24 : Certificate 152 598 1161 := (.reject ⟨508, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked24 : Certificate.checkMask projection candidates clauses 89202982123362056910397274429990320312680448 34359738368 cert24 = true := by
  decide +kernel
/-- The coverage subtree at node 27; `checked27` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert27 : Certificate 152 598 1161 := (.reject ⟨632, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked27 : Certificate.checkMask projection candidates clauses 89202982123362056910397274429990354672418816 2475880078570760549798510592 cert27 = true := by
  decide +kernel
/-- The coverage subtree at node 29; `checked29` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert29 : Certificate 152 598 1161 := (.reject ⟨756, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked29 : Certificate.checkMask projection candidates clauses 89202982123362059386277353000750904470667264 19342813113834066795560960 cert29 = true := by
  decide +kernel
/-- The coverage subtree at node 31; `checked31` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert31 : Certificate 152 598 1161 := (.reject ⟨769, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked31 : Certificate.checkMask projection candidates clauses 89202982123362059405620166114584971265966080 2658455991569831745807614120560951296 cert31 = true := by
  decide +kernel
/-- The coverage subtree at node 33; `checked33` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert33 : Certificate 152 598 1161 := (.reject ⟨1160, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked33 : Certificate.checkMask projection candidates clauses 89202984781818050975451911922199091826655232 10889035741470030830827987437816583028736 cert33 = true := by
  decide +kernel
/-- The coverage subtree at node 35; `checked35` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert35 : Certificate 152 598 1161 := (.reject ⟨86, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked35 : Certificate.checkMask projection candidates clauses 89213873817559521006282739909636908409421824 324518553658426726783156020838400 cert35 = true := by
  decide +kernel
/-- The coverage subtree at node 37; `checked37` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert37 : Certificate 152 598 1161 := (.reject ⟨123, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked37 : Certificate.checkMask projection candidates clauses 89213873817884039559941166636420064429998080 2359296 cert37 = true := by
  decide +kernel
/-- The coverage subtree at node 39; `checked39` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert39 : Certificate 152 598 1161 := (.reject ⟨124, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked39 : Certificate.checkMask projection candidates clauses 89213873817884039559941166636420064432095232 39614081257132168796772237312 cert39 = true := by
  decide +kernel
/-- The coverage subtree at node 41; `checked41` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert41 : Certificate 152 598 1161 := (.reject ⟨594, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked41 : Certificate.checkMask projection candidates clauses 89213873817884079174022423768588861204070400 36893488147419365376 cert41 = true := by
  decide +kernel
/-- The coverage subtree at node 43; `checked43` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert43 : Certificate 152 598 1161 := (.reject ⟨660, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked43 : Certificate.checkMask projection candidates clauses 89213873817884079174022460662077008623173632 67371008 cert43 = true := by
  decide +kernel
/-- The coverage subtree at node 45; `checked45` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert45 : Certificate 152 598 1161 := (.reject ⟨148, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked45 : Certificate.checkMask projection candidates clauses 89213873817884079174022460662077008690282496 649037107316853453566312041414656 cert45 = true := by
  decide +kernel
/-- The coverage subtree at node 47; `checked47` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert47 : Certificate 152 598 1161 := (.reject ⟨248, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked47 : Certificate.checkMask projection candidates clauses 89213873818533116281339314115643320731435008 263168 cert47 = true := by
  decide +kernel
/-- The coverage subtree at node 49; `checked49` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert49 : Certificate 152 598 1161 := (.reject ⟨664, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked49 : Certificate.checkMask projection candidates clauses 89213873818533116281339314115643320731436032 40564819207303340847894502834176 cert49 = true := by
  decide +kernel
/-- The coverage subtree at node 51; `checked51` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert51 : Certificate 152 598 1161 := (.reject ⟨665, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked51 : Certificate.checkMask projection candidates clauses 89213873818573681100546617456491215234008064 41538374868278621028243970634022912 cert51 = true := by
  decide +kernel
/-- The coverage subtree at node 53; `checked53` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert53 : Certificate 152 598 1161 := (.reject ⟨679, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked53 : Certificate.checkMask projection candidates clauses 89213873860112055968825238484735185867768832 154742504910672534362652672 cert53 = true := by
  decide +kernel
/-- The coverage subtree at node 55; `checked55` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert55 : Certificate 152 598 1161 := (.reject ⟨530, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked55 : Certificate.checkMask projection candidates clauses 89213873860112056123567743395407720230159360 1074003968 cert55 = true := by
  decide +kernel
/-- The coverage subtree at node 57; `checked57` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert57 : Certificate 152 598 1161 := (.reject ⟨863, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked57 : Certificate.checkMask projection candidates clauses 89213873860112056123567743395407721303901184 4835703278458516699086848 cert57 = true := by
  decide +kernel
/-- The coverage subtree at node 59; `checked59` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert59 : Certificate 152 598 1161 := (.reject ⟨504, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked59 : Certificate.checkMask projection candidates clauses 89213873860112056128403446673866238002725888 2417851639229258349674496 cert59 = true := by
  decide +kernel
/-- The coverage subtree at node 61; `checked61` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert61 : Certificate 152 598 1161 := (.reject ⟨501, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked61 : Certificate.checkMask projection candidates clauses 89213873860112056130821298313095496352138240 786432 cert61 = true := by
  decide +kernel
/-- The coverage subtree at node 63; `checked63` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert63 : Certificate 152 598 1161 := (.reject ⟨502, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked63 : Certificate.checkMask projection candidates clauses 89213873860112056130821298313095496352662528 5575186299632655785383929568162090376757248 cert63 = true := by
  decide +kernel
/-- The coverage subtree at node 65; `checked65` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert65 : Certificate 152 598 1161 := (.reject ⟨503, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked65 : Certificate.checkMask projection candidates clauses 94789060159744711916205227881257586729157632 356811923176489970264571492362373784095948800 cert65 = true := by
  decide +kernel
/-- The coverage subtree at node 67; `checked67` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert67 : Certificate 152 598 1161 := (.reject ⟨865, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked67 : Certificate.checkMask projection candidates clauses 451600983336234682180776720243631370824844288 21267647932558653966460912964485775360 cert67 = true := by
  decide +kernel
/-- The coverage subtree at node 69; `checked69` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert69 : Certificate 152 598 1161 := (.reject ⟨788, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked69 : Certificate.checkMask projection candidates clauses 451601004603882614739430686704544335310357504 2722258935367507707706996859454145953792 cert69 = true := by
  decide +kernel
/-- The coverage subtree at node 71; `checked71` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert71 : Certificate 152 598 1161 := (.reject ⟨150, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked71 : Certificate.checkMask projection candidates clauses 451603726862817982247138393701403789456049152 73786976294838468608 cert71 = true := by
  decide +kernel
/-- The coverage subtree at node 73; `checked73` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert73 : Certificate 152 598 1161 := (.reject ⟨426, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked73 : Certificate.checkMask projection candidates clauses 451603726862817982247138467488380084294255616 22300745198530623141535718272648361506242560 cert73 = true := by
  decide +kernel
/-- The coverage subtree at node 75; `checked75` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert75 : Certificate 152 598 1161 := (.reject ⟨654, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked75 : Certificate.checkMask projection candidates clauses 473904472061348605388674185761028445800236032 5444517870735015415413993718908291645440 cert75 = true := by
  decide +kernel
/-- The coverage subtree at node 77; `checked77` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert77 : Certificate 152 598 1161 := (.reject ⟨425, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked77 : Certificate.checkMask projection candidates clauses 473909916579219340404089599754747354091619328 18446744073709813760 cert77 = true := by
  decide +kernel
/-- The coverage subtree at node 79; `checked79` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert79 : Certificate 152 598 1161 := (.reject ⟨851, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked79 : Certificate.checkMask projection candidates clauses 473909916579219340404089618201491427801170944 8796093284352 cert79 = true := by
  decide +kernel
/-- The coverage subtree at node 81; `checked81` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert81 : Certificate 152 598 1161 := (.reject ⟨853, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked81 : Certificate.checkMask projection candidates clauses 473909916579219340404089618201500223894193152 1361129467683753853853498429727073107968 cert81 = true := by
  decide +kernel
/-- The coverage subtree at node 96; `checked96` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert96 : Certificate 152 598 1161 := (.reject ⟨598, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked96 : Certificate.checkMask projection candidates clauses 473911277708687024157943471699929950967038976 85070592373965260308439624222020733008 cert96 = true := by
  decide +kernel
/-- The coverage subtree at node 99; `checked99` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert99 : Certificate 152 598 1161 := (.reject ⟨49, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked99 : Certificate.checkMask projection candidates clauses 473911277708687024157943471700000319711216640 765645710809559256890445829709471418448 cert99 = true := by
  decide +kernel
/-- The coverage subtree at node 101; `checked101` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert101 : Certificate 152 598 1161 := (.reject ⟨602, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked101 : Certificate.checkMask projection candidates clauses 473911277719071617875013126957061312369656832 765635326235649227863754853115198965840 cert101 = true := by
  decide +kernel
/-- The coverage subtree at node 108; `checked108` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert108 : Certificate 152 598 1161 := (.reject ⟨1092, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked108 : Certificate.checkMask projection candidates clauses 473911277719071637682053755523145710755644416 1430036051496294800879862511315212988257151568 cert108 = true := by
  decide +kernel
/-- The coverage subtree at node 110; `checked110` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert110 : Certificate 152 598 1161 := (.reject ⟨108, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked110 : Certificate.checkMask projection candidates clauses 1901158970425031518740339724972640847138391040 2788358790334919821576837013623031227230800 cert110 = true := by
  decide +kernel
/-- The coverage subtree at node 112; `checked112` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert112 : Certificate 152 598 1161 := (.reject ⟨1140, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked112 : Certificate.checkMask projection candidates clauses 1901158970425031518740340020120546026491216896 2857283744202254681938148480764708124639898192 cert112 = true := by
  decide +kernel
/-- The coverage subtree at node 133; `checked133` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert133 : Certificate 152 598 1161 := (.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨137, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨139, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨601, of_decide_eq_true rfl⟩)
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨23, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨599, of_decide_eq_true rfl⟩)
(.split ⟨138, of_decide_eq_true rfl⟩
(.reject ⟨753, of_decide_eq_true rfl⟩)
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨877, of_decide_eq_true rfl⟩)
(.split ⟨8, of_decide_eq_true rfl⟩
(.reject ⟨878, of_decide_eq_true rfl⟩)
(.split ⟨55, of_decide_eq_true rfl⟩
(.reject ⟨879, of_decide_eq_true rfl⟩)
(.split ⟨58, of_decide_eq_true rfl⟩
(.reject ⟨375, of_decide_eq_true rfl⟩)
(.split ⟨134, of_decide_eq_true rfl⟩
(.reject ⟨881, of_decide_eq_true rfl⟩)
(.split ⟨135, of_decide_eq_true rfl⟩
(.reject ⟨882, of_decide_eq_true rfl⟩)
(.split ⟨140, of_decide_eq_true rfl⟩
(.reject ⟨883, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨0, of_decide_eq_true rfl⟩)
(.accept ⟨3, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨42, of_decide_eq_true rfl⟩)
(.accept ⟨45, of_decide_eq_true rfl⟩)))
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨917, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨108, of_decide_eq_true rfl⟩)
(.accept ⟨111, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨145, of_decide_eq_true rfl⟩)
(.accept ⟨148, of_decide_eq_true rfl⟩)))))
(.reject ⟨368, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.accept ⟨6, of_decide_eq_true rfl⟩)
(.accept ⟨8, of_decide_eq_true rfl⟩))
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨917, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.accept ⟨114, of_decide_eq_true rfl⟩)
(.accept ⟨116, of_decide_eq_true rfl⟩))))
(.reject ⟨181, of_decide_eq_true rfl⟩))
(.reject ⟨180, of_decide_eq_true rfl⟩)))
(.reject ⟨527, of_decide_eq_true rfl⟩))
(.reject ⟨884, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨876, of_decide_eq_true rfl⟩))
(.reject ⟨584, of_decide_eq_true rfl⟩))))
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨13, of_decide_eq_true rfl⟩)
(.accept ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨48, of_decide_eq_true rfl⟩)
(.accept ⟨51, of_decide_eq_true rfl⟩)))
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨917, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨121, of_decide_eq_true rfl⟩)
(.accept ⟨124, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨151, of_decide_eq_true rfl⟩)
(.accept ⟨154, of_decide_eq_true rfl⟩)))))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.accept ⟨19, of_decide_eq_true rfl⟩)
(.accept ⟨127, of_decide_eq_true rfl⟩))
(.reject ⟨181, of_decide_eq_true rfl⟩))
(.reject ⟨180, of_decide_eq_true rfl⟩)))
(.reject ⟨752, of_decide_eq_true rfl⟩))
(.reject ⟨369, of_decide_eq_true rfl⟩)))
(.reject ⟨655, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨750, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨22, of_decide_eq_true rfl⟩)
(.accept ⟨26, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨30, of_decide_eq_true rfl⟩)
(.accept ⟨34, of_decide_eq_true rfl⟩)))
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨54, of_decide_eq_true rfl⟩)
(.accept ⟨58, of_decide_eq_true rfl⟩))
(.reject ⟨656, of_decide_eq_true rfl⟩)))
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨917, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨130, of_decide_eq_true rfl⟩)
(.accept ⟨133, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨136, of_decide_eq_true rfl⟩)
(.accept ⟨139, of_decide_eq_true rfl⟩)))
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨157, of_decide_eq_true rfl⟩)
(.accept ⟨160, of_decide_eq_true rfl⟩))
(.reject ⟨656, of_decide_eq_true rfl⟩)))))
(.reject ⟨752, of_decide_eq_true rfl⟩)))
(.reject ⟨368, of_decide_eq_true rfl⟩))
(.reject ⟨182, of_decide_eq_true rfl⟩)))
(.reject ⟨346, of_decide_eq_true rfl⟩))
(.reject ⟨190, of_decide_eq_true rfl⟩))
(.reject ⟨117, of_decide_eq_true rfl⟩))
(.reject ⟨420, of_decide_eq_true rfl⟩))
(.split ⟨118, of_decide_eq_true rfl⟩
(.reject ⟨744, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨745, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨746, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.accept ⟨62, of_decide_eq_true rfl⟩)
(.reject ⟨656, of_decide_eq_true rfl⟩))
(.reject ⟨346, of_decide_eq_true rfl⟩))
(.reject ⟨190, of_decide_eq_true rfl⟩))
(.reject ⟨117, of_decide_eq_true rfl⟩))
(.reject ⟨113, of_decide_eq_true rfl⟩))
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨66, of_decide_eq_true rfl⟩)
(.accept ⟨68, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨77, of_decide_eq_true rfl⟩)
(.accept ⟨79, of_decide_eq_true rfl⟩)))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨346, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨70, of_decide_eq_true rfl⟩)
(.accept ⟨81, of_decide_eq_true rfl⟩))))
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨445, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨88, of_decide_eq_true rfl⟩)
(.accept ⟨90, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨346, of_decide_eq_true rfl⟩)
(.accept ⟨92, of_decide_eq_true rfl⟩)))))))
(.reject ⟨868, of_decide_eq_true rfl⟩))
(.reject ⟨747, of_decide_eq_true rfl⟩))))
(.reject ⟨368, of_decide_eq_true rfl⟩))
(.reject ⟨182, of_decide_eq_true rfl⟩))))
(.reject ⟨138, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨97, of_decide_eq_true rfl⟩)
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨137, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.reject ⟨521, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨522, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨523, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨750, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.accept ⟨36, of_decide_eq_true rfl⟩)
(.accept ⟨141, of_decide_eq_true rfl⟩))
(.reject ⟨752, of_decide_eq_true rfl⟩)))
(.reject ⟨420, of_decide_eq_true rfl⟩))
(.reject ⟨745, of_decide_eq_true rfl⟩))))
(.reject ⟨368, of_decide_eq_true rfl⟩))
(.reject ⟨182, of_decide_eq_true rfl⟩)))
(.reject ⟨520, of_decide_eq_true rfl⟩))
(.reject ⟨346, of_decide_eq_true rfl⟩))
(.reject ⟨192, of_decide_eq_true rfl⟩))))
(.reject ⟨96, of_decide_eq_true rfl⟩))))
(.reject ⟨447, of_decide_eq_true rfl⟩))
(.reject ⟨731, of_decide_eq_true rfl⟩))
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨23, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨112, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨601, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.accept ⟨98, of_decide_eq_true rfl⟩)
(.reject ⟨340, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.accept ⟨102, of_decide_eq_true rfl⟩)
(.accept ⟨104, of_decide_eq_true rfl⟩))
(.reject ⟨752, of_decide_eq_true rfl⟩)))
(.reject ⟨744, of_decide_eq_true rfl⟩)))
(.reject ⟨741, of_decide_eq_true rfl⟩))
(.reject ⟨446, of_decide_eq_true rfl⟩))
(.reject ⟨180, of_decide_eq_true rfl⟩))
(.reject ⟨129, of_decide_eq_true rfl⟩))
(.reject ⟨115, of_decide_eq_true rfl⟩)))
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨917, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨601, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨599, of_decide_eq_true rfl⟩)
(.split ⟨138, of_decide_eq_true rfl⟩
(.reject ⟨753, of_decide_eq_true rfl⟩)
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨877, of_decide_eq_true rfl⟩)
(.split ⟨8, of_decide_eq_true rfl⟩
(.reject ⟨878, of_decide_eq_true rfl⟩)
(.split ⟨55, of_decide_eq_true rfl⟩
(.reject ⟨879, of_decide_eq_true rfl⟩)
(.split ⟨58, of_decide_eq_true rfl⟩
(.reject ⟨375, of_decide_eq_true rfl⟩)
(.split ⟨134, of_decide_eq_true rfl⟩
(.reject ⟨881, of_decide_eq_true rfl⟩)
(.split ⟨135, of_decide_eq_true rfl⟩
(.reject ⟨882, of_decide_eq_true rfl⟩)
(.split ⟨140, of_decide_eq_true rfl⟩
(.reject ⟨883, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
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
(.reject ⟨181, of_decide_eq_true rfl⟩))
(.reject ⟨180, of_decide_eq_true rfl⟩)))
(.reject ⟨527, of_decide_eq_true rfl⟩))
(.reject ⟨884, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨876, of_decide_eq_true rfl⟩))
(.reject ⟨584, of_decide_eq_true rfl⟩))))
(.split ⟨119, of_decide_eq_true rfl⟩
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
(.reject ⟨181, of_decide_eq_true rfl⟩))
(.reject ⟨180, of_decide_eq_true rfl⟩)))
(.reject ⟨752, of_decide_eq_true rfl⟩)))
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨750, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨182, of_decide_eq_true rfl⟩)
(.accept ⟨185, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨200, of_decide_eq_true rfl⟩)
(.accept ⟨203, of_decide_eq_true rfl⟩)))
(.reject ⟨752, of_decide_eq_true rfl⟩)))
(.reject ⟨182, of_decide_eq_true rfl⟩))))
(.reject ⟨447, of_decide_eq_true rfl⟩))
(.reject ⟨344, of_decide_eq_true rfl⟩))
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨599, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨138, of_decide_eq_true rfl⟩
(.reject ⟨753, of_decide_eq_true rfl⟩)
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨877, of_decide_eq_true rfl⟩)
(.split ⟨8, of_decide_eq_true rfl⟩
(.reject ⟨878, of_decide_eq_true rfl⟩)
(.split ⟨55, of_decide_eq_true rfl⟩
(.reject ⟨879, of_decide_eq_true rfl⟩)
(.split ⟨58, of_decide_eq_true rfl⟩
(.reject ⟨375, of_decide_eq_true rfl⟩)
(.split ⟨134, of_decide_eq_true rfl⟩
(.reject ⟨881, of_decide_eq_true rfl⟩)
(.split ⟨135, of_decide_eq_true rfl⟩
(.reject ⟨882, of_decide_eq_true rfl⟩)
(.split ⟨140, of_decide_eq_true rfl⟩
(.reject ⟨883, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨206, of_decide_eq_true rfl⟩)
(.accept ⟨209, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨212, of_decide_eq_true rfl⟩)
(.reject ⟨180, of_decide_eq_true rfl⟩)))
(.reject ⟨446, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨240, of_decide_eq_true rfl⟩)
(.accept ⟨243, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨246, of_decide_eq_true rfl⟩)
(.accept ⟨249, of_decide_eq_true rfl⟩)))
(.reject ⟨181, of_decide_eq_true rfl⟩)))
(.reject ⟨527, of_decide_eq_true rfl⟩))
(.reject ⟨884, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨876, of_decide_eq_true rfl⟩))
(.reject ⟨584, of_decide_eq_true rfl⟩)))
(.reject ⟨750, of_decide_eq_true rfl⟩)))
(.reject ⟨340, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.accept ⟨216, of_decide_eq_true rfl⟩)
(.accept ⟨218, of_decide_eq_true rfl⟩))
(.split ⟨47, of_decide_eq_true rfl⟩
(.accept ⟨231, of_decide_eq_true rfl⟩)
(.accept ⟨233, of_decide_eq_true rfl⟩)))
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.accept ⟨222, of_decide_eq_true rfl⟩)
(.accept ⟨237, of_decide_eq_true rfl⟩))
(.reject ⟨334, of_decide_eq_true rfl⟩)))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.accept ⟨225, of_decide_eq_true rfl⟩)
(.accept ⟨227, of_decide_eq_true rfl⟩))
(.reject ⟨182, of_decide_eq_true rfl⟩))
(.reject ⟨180, of_decide_eq_true rfl⟩)))
(.reject ⟨446, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨252, of_decide_eq_true rfl⟩)
(.accept ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨258, of_decide_eq_true rfl⟩)
(.accept ⟨261, of_decide_eq_true rfl⟩)))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨264, of_decide_eq_true rfl⟩)
(.accept ⟨267, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨270, of_decide_eq_true rfl⟩)
(.accept ⟨273, of_decide_eq_true rfl⟩))))
(.reject ⟨335, of_decide_eq_true rfl⟩))
(.reject ⟨181, of_decide_eq_true rfl⟩)))
(.reject ⟨752, of_decide_eq_true rfl⟩)))))
(.reject ⟨868, of_decide_eq_true rfl⟩)))
(.reject ⟨138, of_decide_eq_true rfl⟩))
(.reject ⟨516, of_decide_eq_true rfl⟩))
(.reject ⟨345, of_decide_eq_true rfl⟩))
(.reject ⟨190, of_decide_eq_true rfl⟩))
(.reject ⟨147, of_decide_eq_true rfl⟩))
(.reject ⟨126, of_decide_eq_true rfl⟩))
(.reject ⟨117, of_decide_eq_true rfl⟩))
(.reject ⟨116, of_decide_eq_true rfl⟩)))
(.reject ⟨663, of_decide_eq_true rfl⟩))
(.reject ⟨247, of_decide_eq_true rfl⟩))
(.reject ⟨73, of_decide_eq_true rfl⟩))
(.reject ⟨40, of_decide_eq_true rfl⟩))
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨70, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨71, of_decide_eq_true rfl⟩)
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨111, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨23, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨601, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨599, of_decide_eq_true rfl⟩)
(.split ⟨138, of_decide_eq_true rfl⟩
(.reject ⟨753, of_decide_eq_true rfl⟩)
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨877, of_decide_eq_true rfl⟩)
(.split ⟨8, of_decide_eq_true rfl⟩
(.reject ⟨878, of_decide_eq_true rfl⟩)
(.split ⟨55, of_decide_eq_true rfl⟩
(.reject ⟨879, of_decide_eq_true rfl⟩)
(.split ⟨58, of_decide_eq_true rfl⟩
(.reject ⟨375, of_decide_eq_true rfl⟩)
(.split ⟨134, of_decide_eq_true rfl⟩
(.reject ⟨881, of_decide_eq_true rfl⟩)
(.split ⟨135, of_decide_eq_true rfl⟩
(.reject ⟨882, of_decide_eq_true rfl⟩)
(.split ⟨140, of_decide_eq_true rfl⟩
(.reject ⟨883, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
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
(.reject ⟨527, of_decide_eq_true rfl⟩))
(.reject ⟨884, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨876, of_decide_eq_true rfl⟩))
(.reject ⟨584, of_decide_eq_true rfl⟩))))
(.split ⟨119, of_decide_eq_true rfl⟩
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
(.reject ⟨752, of_decide_eq_true rfl⟩)))
(.reject ⟨655, of_decide_eq_true rfl⟩))
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨750, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨288, of_decide_eq_true rfl⟩)
(.accept ⟨292, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨296, of_decide_eq_true rfl⟩)
(.accept ⟨300, of_decide_eq_true rfl⟩)))
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨406, of_decide_eq_true rfl⟩)
(.accept ⟨409, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨412, of_decide_eq_true rfl⟩)
(.accept ⟨415, of_decide_eq_true rfl⟩))))
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨320, of_decide_eq_true rfl⟩)
(.accept ⟨324, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨430, of_decide_eq_true rfl⟩)
(.accept ⟨433, of_decide_eq_true rfl⟩)))
(.reject ⟨656, of_decide_eq_true rfl⟩)))
(.reject ⟨752, of_decide_eq_true rfl⟩))))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.reject ⟨744, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨745, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨746, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.accept ⟨328, of_decide_eq_true rfl⟩)
(.accept ⟨436, of_decide_eq_true rfl⟩))
(.reject ⟨747, of_decide_eq_true rfl⟩)))
(.reject ⟨656, of_decide_eq_true rfl⟩))))
(.reject ⟨113, of_decide_eq_true rfl⟩)))
(.reject ⟨440, of_decide_eq_true rfl⟩))
(.reject ⟨247, of_decide_eq_true rfl⟩))
(.reject ⟨406, of_decide_eq_true rfl⟩))
(.reject ⟨346, of_decide_eq_true rfl⟩))
(.reject ⟨190, of_decide_eq_true rfl⟩))
(.reject ⟨117, of_decide_eq_true rfl⟩))
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.reject ⟨655, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨745, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨746, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨332, of_decide_eq_true rfl⟩)
(.accept ⟨334, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨343, of_decide_eq_true rfl⟩)
(.accept ⟨345, of_decide_eq_true rfl⟩)))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨346, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨336, of_decide_eq_true rfl⟩)
(.accept ⟨347, of_decide_eq_true rfl⟩))))
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨445, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨354, of_decide_eq_true rfl⟩)
(.accept ⟨356, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨346, of_decide_eq_true rfl⟩)
(.accept ⟨358, of_decide_eq_true rfl⟩)))))
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨364, of_decide_eq_true rfl⟩)
(.accept ⟨366, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨373, of_decide_eq_true rfl⟩)
(.accept ⟨375, of_decide_eq_true rfl⟩)))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨346, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨368, of_decide_eq_true rfl⟩)
(.accept ⟨377, of_decide_eq_true rfl⟩))))
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨445, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨382, of_decide_eq_true rfl⟩)
(.accept ⟨384, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨346, of_decide_eq_true rfl⟩)
(.accept ⟨386, of_decide_eq_true rfl⟩)))))
(.reject ⟨409, of_decide_eq_true rfl⟩)))
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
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
(.reject ⟨409, of_decide_eq_true rfl⟩)))
(.reject ⟨442, of_decide_eq_true rfl⟩))
(.reject ⟨345, of_decide_eq_true rfl⟩)))
(.reject ⟨663, of_decide_eq_true rfl⟩))
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨247, of_decide_eq_true rfl⟩)
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨514, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨438, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨440, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨445, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨463, of_decide_eq_true rfl⟩)
(.accept ⟨465, of_decide_eq_true rfl⟩))))
(.reject ⟨345, of_decide_eq_true rfl⟩))))
(.reject ⟨409, of_decide_eq_true rfl⟩))))
(.reject ⟨747, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨447, of_decide_eq_true rfl⟩))
(.reject ⟨344, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨731, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨599, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨138, of_decide_eq_true rfl⟩
(.reject ⟨753, of_decide_eq_true rfl⟩)
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨877, of_decide_eq_true rfl⟩)
(.split ⟨8, of_decide_eq_true rfl⟩
(.reject ⟨878, of_decide_eq_true rfl⟩)
(.split ⟨55, of_decide_eq_true rfl⟩
(.reject ⟨879, of_decide_eq_true rfl⟩)
(.split ⟨58, of_decide_eq_true rfl⟩
(.reject ⟨375, of_decide_eq_true rfl⟩)
(.split ⟨134, of_decide_eq_true rfl⟩
(.reject ⟨881, of_decide_eq_true rfl⟩)
(.split ⟨135, of_decide_eq_true rfl⟩
(.reject ⟨882, of_decide_eq_true rfl⟩)
(.split ⟨140, of_decide_eq_true rfl⟩
(.reject ⟨883, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨472, of_decide_eq_true rfl⟩)
(.accept ⟨475, of_decide_eq_true rfl⟩))
(.reject ⟨446, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨506, of_decide_eq_true rfl⟩)
(.accept ⟨509, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨512, of_decide_eq_true rfl⟩)
(.accept ⟨515, of_decide_eq_true rfl⟩))))
(.reject ⟨527, of_decide_eq_true rfl⟩))
(.reject ⟨884, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨876, of_decide_eq_true rfl⟩))
(.reject ⟨584, of_decide_eq_true rfl⟩)))
(.reject ⟨655, of_decide_eq_true rfl⟩))
(.reject ⟨750, of_decide_eq_true rfl⟩)))
(.reject ⟨340, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.accept ⟨478, of_decide_eq_true rfl⟩)
(.accept ⟨480, of_decide_eq_true rfl⟩))
(.split ⟨47, of_decide_eq_true rfl⟩
(.accept ⟨487, of_decide_eq_true rfl⟩)
(.accept ⟨489, of_decide_eq_true rfl⟩)))
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.accept ⟨484, of_decide_eq_true rfl⟩)
(.accept ⟨494, of_decide_eq_true rfl⟩))
(.reject ⟨334, of_decide_eq_true rfl⟩)))
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.reject ⟨655, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨498, of_decide_eq_true rfl⟩)
(.accept ⟨502, of_decide_eq_true rfl⟩)))
(.reject ⟨342, of_decide_eq_true rfl⟩)))
(.reject ⟨446, of_decide_eq_true rfl⟩))
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨518, of_decide_eq_true rfl⟩)
(.accept ⟨521, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨524, of_decide_eq_true rfl⟩)
(.accept ⟨527, of_decide_eq_true rfl⟩)))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨530, of_decide_eq_true rfl⟩)
(.accept ⟨534, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨538, of_decide_eq_true rfl⟩)
(.accept ⟨542, of_decide_eq_true rfl⟩))))
(.reject ⟨656, of_decide_eq_true rfl⟩))
(.reject ⟨335, of_decide_eq_true rfl⟩)))
(.reject ⟨752, of_decide_eq_true rfl⟩)))
(.reject ⟨406, of_decide_eq_true rfl⟩))
(.reject ⟨420, of_decide_eq_true rfl⟩))
(.split ⟨118, of_decide_eq_true rfl⟩
(.reject ⟨744, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨745, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨746, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨546, of_decide_eq_true rfl⟩)
(.accept ⟨550, of_decide_eq_true rfl⟩))
(.reject ⟨656, of_decide_eq_true rfl⟩))
(.reject ⟨406, of_decide_eq_true rfl⟩))
(.reject ⟨113, of_decide_eq_true rfl⟩))
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨554, of_decide_eq_true rfl⟩)
(.accept ⟨558, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨562, of_decide_eq_true rfl⟩)
(.accept ⟨566, of_decide_eq_true rfl⟩)))
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨570, of_decide_eq_true rfl⟩)
(.accept ⟨573, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨576, of_decide_eq_true rfl⟩)
(.accept ⟨579, of_decide_eq_true rfl⟩)))
(.reject ⟨409, of_decide_eq_true rfl⟩)))))
(.reject ⟨747, of_decide_eq_true rfl⟩)))
(.reject ⟨335, of_decide_eq_true rfl⟩)))))
(.reject ⟨440, of_decide_eq_true rfl⟩))
(.reject ⟨442, of_decide_eq_true rfl⟩))
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨247, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨514, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨440, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨445, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.reject ⟨655, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨745, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨746, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨582, of_decide_eq_true rfl⟩)
(.accept ⟨585, of_decide_eq_true rfl⟩))
(.reject ⟨747, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨409, of_decide_eq_true rfl⟩)))
(.reject ⟨336, of_decide_eq_true rfl⟩)))))
(.reject ⟨346, of_decide_eq_true rfl⟩))
(.reject ⟨194, of_decide_eq_true rfl⟩)))
(.reject ⟨138, of_decide_eq_true rfl⟩))
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨97, of_decide_eq_true rfl⟩)
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨137, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.reject ⟨521, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨522, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨523, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨750, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨601, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨302, of_decide_eq_true rfl⟩)
(.reject ⟨420, of_decide_eq_true rfl⟩))
(.reject ⟨745, of_decide_eq_true rfl⟩)))
(.reject ⟨526, of_decide_eq_true rfl⟩))
(.reject ⟨446, of_decide_eq_true rfl⟩))
(.reject ⟨520, of_decide_eq_true rfl⟩))
(.reject ⟨516, of_decide_eq_true rfl⟩))
(.reject ⟨440, of_decide_eq_true rfl⟩))
(.reject ⟨247, of_decide_eq_true rfl⟩))
(.reject ⟨96, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨95, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨117, of_decide_eq_true rfl⟩)
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨745, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨601, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.accept ⟨388, of_decide_eq_true rfl⟩)
(.reject ⟨514, of_decide_eq_true rfl⟩))
(.reject ⟨438, of_decide_eq_true rfl⟩))
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨442, of_decide_eq_true rfl⟩)
(.accept ⟨467, of_decide_eq_true rfl⟩))))
(.reject ⟨447, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨526, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨731, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨442, of_decide_eq_true rfl⟩)
(.accept ⟨587, of_decide_eq_true rfl⟩)))))))
(.reject ⟨409, of_decide_eq_true rfl⟩)))))
(.reject ⟨752, of_decide_eq_true rfl⟩))))
(.reject ⟨334, of_decide_eq_true rfl⟩))))
(.reject ⟨346, of_decide_eq_true rfl⟩))
(.reject ⟨192, of_decide_eq_true rfl⟩)))))
(.reject ⟨368, of_decide_eq_true rfl⟩))
(.reject ⟨179, of_decide_eq_true rfl⟩))))))
(.reject ⟨792, of_decide_eq_true rfl⟩))
(.reject ⟨888, of_decide_eq_true rfl⟩))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.reject ⟨590, of_decide_eq_true rfl⟩))
(.reject ⟨500, of_decide_eq_true rfl⟩))
(.reject ⟨365, of_decide_eq_true rfl⟩))
(.reject ⟨149, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked133 : Certificate.checkMask projection candidates clauses 4755654355836951280856911959019536299256710144 727562933999213177672137879860445226815728372 cert133 = true := by
  decide +kernel
/-- The coverage subtree at node 134; `checked134` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert134 : Certificate 152 598 1161 := (.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨924, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨925, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨296, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨589, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨926, of_decide_eq_true rfl⟩)
(.split ⟨139, of_decide_eq_true rfl⟩
(.reject ⟨929, of_decide_eq_true rfl⟩)
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨888, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨871, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨873, of_decide_eq_true rfl⟩)
(.split ⟨138, of_decide_eq_true rfl⟩
(.reject ⟨653, of_decide_eq_true rfl⟩)
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨877, of_decide_eq_true rfl⟩)
(.split ⟨8, of_decide_eq_true rfl⟩
(.reject ⟨878, of_decide_eq_true rfl⟩)
(.split ⟨55, of_decide_eq_true rfl⟩
(.reject ⟨879, of_decide_eq_true rfl⟩)
(.split ⟨58, of_decide_eq_true rfl⟩
(.reject ⟨375, of_decide_eq_true rfl⟩)
(.split ⟨134, of_decide_eq_true rfl⟩
(.reject ⟨881, of_decide_eq_true rfl⟩)
(.split ⟨135, of_decide_eq_true rfl⟩
(.reject ⟨882, of_decide_eq_true rfl⟩)
(.split ⟨140, of_decide_eq_true rfl⟩
(.reject ⟨883, of_decide_eq_true rfl⟩)
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨23, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨601, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨599, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨2, of_decide_eq_true rfl⟩)
(.accept ⟨5, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨44, of_decide_eq_true rfl⟩)
(.accept ⟨47, of_decide_eq_true rfl⟩)))
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨917, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨110, of_decide_eq_true rfl⟩)
(.accept ⟨113, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨147, of_decide_eq_true rfl⟩)
(.accept ⟨150, of_decide_eq_true rfl⟩)))))
(.reject ⟨364, of_decide_eq_true rfl⟩))
(.reject ⟨368, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.accept ⟨10, of_decide_eq_true rfl⟩)
(.accept ⟨11, of_decide_eq_true rfl⟩))
(.split ⟨52, of_decide_eq_true rfl⟩
(.reject ⟨364, of_decide_eq_true rfl⟩)
(.accept ⟨12, of_decide_eq_true rfl⟩)))
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨917, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.accept ⟨118, of_decide_eq_true rfl⟩)
(.accept ⟨119, of_decide_eq_true rfl⟩))
(.split ⟨52, of_decide_eq_true rfl⟩
(.reject ⟨364, of_decide_eq_true rfl⟩)
(.accept ⟨120, of_decide_eq_true rfl⟩)))))
(.reject ⟨181, of_decide_eq_true rfl⟩))
(.reject ⟨180, of_decide_eq_true rfl⟩))))
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨15, of_decide_eq_true rfl⟩)
(.accept ⟨18, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨50, of_decide_eq_true rfl⟩)
(.accept ⟨53, of_decide_eq_true rfl⟩)))
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨917, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨123, of_decide_eq_true rfl⟩)
(.accept ⟨126, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨153, of_decide_eq_true rfl⟩)
(.accept ⟨156, of_decide_eq_true rfl⟩)))))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.accept ⟨21, of_decide_eq_true rfl⟩)
(.accept ⟨129, of_decide_eq_true rfl⟩))
(.reject ⟨181, of_decide_eq_true rfl⟩))
(.reject ⟨180, of_decide_eq_true rfl⟩)))
(.reject ⟨752, of_decide_eq_true rfl⟩))
(.reject ⟨364, of_decide_eq_true rfl⟩))
(.reject ⟨369, of_decide_eq_true rfl⟩)))
(.reject ⟨655, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨750, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨24, of_decide_eq_true rfl⟩)
(.accept ⟨28, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨32, of_decide_eq_true rfl⟩)
(.accept ⟨38, of_decide_eq_true rfl⟩)))
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨56, of_decide_eq_true rfl⟩)
(.accept ⟨60, of_decide_eq_true rfl⟩))
(.reject ⟨656, of_decide_eq_true rfl⟩)))
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨917, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨132, of_decide_eq_true rfl⟩)
(.accept ⟨135, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨138, of_decide_eq_true rfl⟩)
(.accept ⟨143, of_decide_eq_true rfl⟩)))
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨159, of_decide_eq_true rfl⟩)
(.accept ⟨162, of_decide_eq_true rfl⟩))
(.reject ⟨656, of_decide_eq_true rfl⟩)))))
(.reject ⟨752, of_decide_eq_true rfl⟩)))
(.reject ⟨364, of_decide_eq_true rfl⟩))
(.reject ⟨368, of_decide_eq_true rfl⟩))
(.reject ⟨182, of_decide_eq_true rfl⟩)))
(.reject ⟨346, of_decide_eq_true rfl⟩))
(.reject ⟨190, of_decide_eq_true rfl⟩))
(.reject ⟨117, of_decide_eq_true rfl⟩))
(.reject ⟨420, of_decide_eq_true rfl⟩))
(.split ⟨118, of_decide_eq_true rfl⟩
(.reject ⟨744, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨745, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨746, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.accept ⟨64, of_decide_eq_true rfl⟩)
(.reject ⟨656, of_decide_eq_true rfl⟩))
(.reject ⟨346, of_decide_eq_true rfl⟩))
(.reject ⟨190, of_decide_eq_true rfl⟩))
(.reject ⟨117, of_decide_eq_true rfl⟩))
(.reject ⟨113, of_decide_eq_true rfl⟩))
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨72, of_decide_eq_true rfl⟩)
(.accept ⟨73, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨83, of_decide_eq_true rfl⟩)
(.accept ⟨84, of_decide_eq_true rfl⟩)))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨346, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨74, of_decide_eq_true rfl⟩)
(.accept ⟨85, of_decide_eq_true rfl⟩))))
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨445, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨94, of_decide_eq_true rfl⟩)
(.accept ⟨95, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨346, of_decide_eq_true rfl⟩)
(.accept ⟨96, of_decide_eq_true rfl⟩)))))))
(.reject ⟨868, of_decide_eq_true rfl⟩))
(.reject ⟨747, of_decide_eq_true rfl⟩))))
(.reject ⟨364, of_decide_eq_true rfl⟩))
(.reject ⟨368, of_decide_eq_true rfl⟩))
(.reject ⟨182, of_decide_eq_true rfl⟩))))
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨112, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨599, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.accept ⟨100, of_decide_eq_true rfl⟩)
(.reject ⟨147, of_decide_eq_true rfl⟩))
(.split ⟨52, of_decide_eq_true rfl⟩
(.reject ⟨364, of_decide_eq_true rfl⟩)
(.accept ⟨101, of_decide_eq_true rfl⟩))))
(.reject ⟨340, of_decide_eq_true rfl⟩))
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.accept ⟨106, of_decide_eq_true rfl⟩)
(.accept ⟨107, of_decide_eq_true rfl⟩))
(.reject ⟨752, of_decide_eq_true rfl⟩))
(.reject ⟨364, of_decide_eq_true rfl⟩))
(.reject ⟨369, of_decide_eq_true rfl⟩)))
(.reject ⟨744, of_decide_eq_true rfl⟩))
(.reject ⟨180, of_decide_eq_true rfl⟩))
(.reject ⟨129, of_decide_eq_true rfl⟩))
(.reject ⟨115, of_decide_eq_true rfl⟩)))
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨917, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨599, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨165, of_decide_eq_true rfl⟩)
(.accept ⟨168, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨190, of_decide_eq_true rfl⟩)
(.accept ⟨193, of_decide_eq_true rfl⟩)))
(.reject ⟨364, of_decide_eq_true rfl⟩))
(.reject ⟨368, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.accept ⟨171, of_decide_eq_true rfl⟩)
(.reject ⟨147, of_decide_eq_true rfl⟩))
(.split ⟨52, of_decide_eq_true rfl⟩
(.reject ⟨364, of_decide_eq_true rfl⟩)
(.accept ⟨172, of_decide_eq_true rfl⟩)))
(.reject ⟨181, of_decide_eq_true rfl⟩))
(.reject ⟨180, of_decide_eq_true rfl⟩)))
(.reject ⟨750, of_decide_eq_true rfl⟩)))
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨175, of_decide_eq_true rfl⟩)
(.accept ⟨178, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨184, of_decide_eq_true rfl⟩)
(.accept ⟨187, of_decide_eq_true rfl⟩)))
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨196, of_decide_eq_true rfl⟩)
(.accept ⟨199, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨202, of_decide_eq_true rfl⟩)
(.accept ⟨205, of_decide_eq_true rfl⟩))))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.accept ⟨181, of_decide_eq_true rfl⟩)
(.reject ⟨182, of_decide_eq_true rfl⟩))
(.reject ⟨181, of_decide_eq_true rfl⟩))
(.reject ⟨180, of_decide_eq_true rfl⟩)))
(.reject ⟨752, of_decide_eq_true rfl⟩))
(.reject ⟨364, of_decide_eq_true rfl⟩))
(.reject ⟨369, of_decide_eq_true rfl⟩))))
(.reject ⟨868, of_decide_eq_true rfl⟩))
(.reject ⟨344, of_decide_eq_true rfl⟩)))
(.reject ⟨345, of_decide_eq_true rfl⟩))
(.reject ⟨190, of_decide_eq_true rfl⟩))
(.reject ⟨126, of_decide_eq_true rfl⟩))
(.reject ⟨117, of_decide_eq_true rfl⟩))
(.reject ⟨116, of_decide_eq_true rfl⟩))))
(.reject ⟨447, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨731, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨743, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨599, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨208, of_decide_eq_true rfl⟩)
(.accept ⟨211, of_decide_eq_true rfl⟩))
(.reject ⟨446, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨242, of_decide_eq_true rfl⟩)
(.accept ⟨245, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨248, of_decide_eq_true rfl⟩)
(.accept ⟨251, of_decide_eq_true rfl⟩))))
(.reject ⟨364, of_decide_eq_true rfl⟩))
(.reject ⟨368, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.accept ⟨214, of_decide_eq_true rfl⟩)
(.reject ⟨147, of_decide_eq_true rfl⟩))
(.split ⟨52, of_decide_eq_true rfl⟩
(.reject ⟨364, of_decide_eq_true rfl⟩)
(.accept ⟨215, of_decide_eq_true rfl⟩)))
(.reject ⟨446, of_decide_eq_true rfl⟩))
(.reject ⟨181, of_decide_eq_true rfl⟩))
(.reject ⟨180, of_decide_eq_true rfl⟩)))
(.reject ⟨750, of_decide_eq_true rfl⟩)))
(.reject ⟨340, of_decide_eq_true rfl⟩))
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.accept ⟨220, of_decide_eq_true rfl⟩)
(.accept ⟨221, of_decide_eq_true rfl⟩))
(.split ⟨47, of_decide_eq_true rfl⟩
(.accept ⟨235, of_decide_eq_true rfl⟩)
(.accept ⟨236, of_decide_eq_true rfl⟩)))
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.accept ⟨224, of_decide_eq_true rfl⟩)
(.accept ⟨239, of_decide_eq_true rfl⟩))
(.reject ⟨334, of_decide_eq_true rfl⟩)))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.accept ⟨229, of_decide_eq_true rfl⟩)
(.accept ⟨230, of_decide_eq_true rfl⟩))
(.reject ⟨182, of_decide_eq_true rfl⟩))
(.reject ⟨180, of_decide_eq_true rfl⟩)))
(.reject ⟨446, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨254, of_decide_eq_true rfl⟩)
(.accept ⟨257, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨260, of_decide_eq_true rfl⟩)
(.accept ⟨263, of_decide_eq_true rfl⟩)))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨266, of_decide_eq_true rfl⟩)
(.accept ⟨269, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨272, of_decide_eq_true rfl⟩)
(.accept ⟨275, of_decide_eq_true rfl⟩))))
(.reject ⟨335, of_decide_eq_true rfl⟩))
(.reject ⟨181, of_decide_eq_true rfl⟩)))
(.reject ⟨752, of_decide_eq_true rfl⟩))
(.reject ⟨364, of_decide_eq_true rfl⟩))
(.reject ⟨369, of_decide_eq_true rfl⟩)))
(.reject ⟨868, of_decide_eq_true rfl⟩))))
(.reject ⟨126, of_decide_eq_true rfl⟩))
(.reject ⟨117, of_decide_eq_true rfl⟩))
(.reject ⟨116, of_decide_eq_true rfl⟩)))
(.reject ⟨346, of_decide_eq_true rfl⟩))
(.reject ⟨194, of_decide_eq_true rfl⟩)))
(.reject ⟨138, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨97, of_decide_eq_true rfl⟩)
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨137, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.reject ⟨521, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨522, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨523, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨601, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨750, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.accept ⟨39, of_decide_eq_true rfl⟩)
(.accept ⟨144, of_decide_eq_true rfl⟩))
(.reject ⟨752, of_decide_eq_true rfl⟩)))
(.reject ⟨420, of_decide_eq_true rfl⟩))
(.reject ⟨745, of_decide_eq_true rfl⟩)))
(.reject ⟨526, of_decide_eq_true rfl⟩))))
(.reject ⟨364, of_decide_eq_true rfl⟩))
(.reject ⟨368, of_decide_eq_true rfl⟩))
(.reject ⟨182, of_decide_eq_true rfl⟩)))
(.reject ⟨446, of_decide_eq_true rfl⟩))
(.reject ⟨520, of_decide_eq_true rfl⟩))
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.reject ⟨516, of_decide_eq_true rfl⟩))
(.reject ⟨346, of_decide_eq_true rfl⟩))
(.reject ⟨192, of_decide_eq_true rfl⟩))))
(.reject ⟨96, of_decide_eq_true rfl⟩)))
(.reject ⟨663, of_decide_eq_true rfl⟩))
(.reject ⟨247, of_decide_eq_true rfl⟩))
(.reject ⟨76, of_decide_eq_true rfl⟩))
(.reject ⟨73, of_decide_eq_true rfl⟩))
(.reject ⟨40, of_decide_eq_true rfl⟩))
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨70, of_decide_eq_true rfl⟩)
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨111, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨23, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨601, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨599, of_decide_eq_true rfl⟩)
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
(.split ⟨119, of_decide_eq_true rfl⟩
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
(.reject ⟨752, of_decide_eq_true rfl⟩)))
(.reject ⟨655, of_decide_eq_true rfl⟩))
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨750, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨290, of_decide_eq_true rfl⟩)
(.accept ⟨294, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨298, of_decide_eq_true rfl⟩)
(.accept ⟨304, of_decide_eq_true rfl⟩)))
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨408, of_decide_eq_true rfl⟩)
(.accept ⟨411, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨414, of_decide_eq_true rfl⟩)
(.accept ⟨417, of_decide_eq_true rfl⟩))))
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨322, of_decide_eq_true rfl⟩)
(.accept ⟨326, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨432, of_decide_eq_true rfl⟩)
(.accept ⟨435, of_decide_eq_true rfl⟩)))
(.reject ⟨656, of_decide_eq_true rfl⟩)))
(.reject ⟨752, of_decide_eq_true rfl⟩))))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.reject ⟨744, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨745, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨746, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.accept ⟨330, of_decide_eq_true rfl⟩)
(.accept ⟨438, of_decide_eq_true rfl⟩))
(.reject ⟨747, of_decide_eq_true rfl⟩)))
(.reject ⟨656, of_decide_eq_true rfl⟩))))
(.reject ⟨113, of_decide_eq_true rfl⟩)))
(.reject ⟨440, of_decide_eq_true rfl⟩))
(.reject ⟨247, of_decide_eq_true rfl⟩))
(.reject ⟨406, of_decide_eq_true rfl⟩))
(.reject ⟨346, of_decide_eq_true rfl⟩))
(.reject ⟨190, of_decide_eq_true rfl⟩))
(.reject ⟨117, of_decide_eq_true rfl⟩))
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.reject ⟨655, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨745, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨746, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨338, of_decide_eq_true rfl⟩)
(.accept ⟨339, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨349, of_decide_eq_true rfl⟩)
(.accept ⟨350, of_decide_eq_true rfl⟩)))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨346, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨340, of_decide_eq_true rfl⟩)
(.accept ⟨351, of_decide_eq_true rfl⟩))))
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨445, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨360, of_decide_eq_true rfl⟩)
(.accept ⟨361, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨346, of_decide_eq_true rfl⟩)
(.accept ⟨362, of_decide_eq_true rfl⟩)))))
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨443, of_decide_eq_true rfl⟩)
(.accept ⟨444, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨449, of_decide_eq_true rfl⟩)
(.accept ⟨450, of_decide_eq_true rfl⟩)))
(.reject ⟨442, of_decide_eq_true rfl⟩))
(.reject ⟨345, of_decide_eq_true rfl⟩)))
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨415, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨370, of_decide_eq_true rfl⟩)
(.accept ⟨371, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨379, of_decide_eq_true rfl⟩)
(.accept ⟨380, of_decide_eq_true rfl⟩)))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨346, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨372, of_decide_eq_true rfl⟩)
(.accept ⟨381, of_decide_eq_true rfl⟩))))
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨445, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨390, of_decide_eq_true rfl⟩)
(.accept ⟨391, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨346, of_decide_eq_true rfl⟩)
(.accept ⟨392, of_decide_eq_true rfl⟩)))))
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨455, of_decide_eq_true rfl⟩)
(.accept ⟨456, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨461, of_decide_eq_true rfl⟩)
(.accept ⟨462, of_decide_eq_true rfl⟩)))
(.reject ⟨442, of_decide_eq_true rfl⟩))
(.reject ⟨345, of_decide_eq_true rfl⟩))))
(.reject ⟨409, of_decide_eq_true rfl⟩)))
(.reject ⟨663, of_decide_eq_true rfl⟩))
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨247, of_decide_eq_true rfl⟩)
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨415, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨514, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨438, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨440, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨445, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨469, of_decide_eq_true rfl⟩)
(.accept ⟨470, of_decide_eq_true rfl⟩))))
(.reject ⟨345, of_decide_eq_true rfl⟩)))))
(.reject ⟨409, of_decide_eq_true rfl⟩))))
(.reject ⟨747, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨447, of_decide_eq_true rfl⟩))
(.reject ⟨344, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨731, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨599, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨474, of_decide_eq_true rfl⟩)
(.accept ⟨477, of_decide_eq_true rfl⟩))
(.reject ⟨446, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨508, of_decide_eq_true rfl⟩)
(.accept ⟨511, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨514, of_decide_eq_true rfl⟩)
(.accept ⟨517, of_decide_eq_true rfl⟩))))
(.reject ⟨655, of_decide_eq_true rfl⟩))
(.reject ⟨750, of_decide_eq_true rfl⟩)))
(.reject ⟨340, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.accept ⟨482, of_decide_eq_true rfl⟩)
(.accept ⟨483, of_decide_eq_true rfl⟩))
(.split ⟨47, of_decide_eq_true rfl⟩
(.accept ⟨491, of_decide_eq_true rfl⟩)
(.accept ⟨492, of_decide_eq_true rfl⟩)))
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.accept ⟨486, of_decide_eq_true rfl⟩)
(.accept ⟨496, of_decide_eq_true rfl⟩))
(.reject ⟨334, of_decide_eq_true rfl⟩)))
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.reject ⟨655, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨500, of_decide_eq_true rfl⟩)
(.accept ⟨504, of_decide_eq_true rfl⟩)))
(.reject ⟨342, of_decide_eq_true rfl⟩)))
(.reject ⟨446, of_decide_eq_true rfl⟩))
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨520, of_decide_eq_true rfl⟩)
(.accept ⟨523, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨526, of_decide_eq_true rfl⟩)
(.accept ⟨529, of_decide_eq_true rfl⟩)))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨532, of_decide_eq_true rfl⟩)
(.accept ⟨536, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨540, of_decide_eq_true rfl⟩)
(.accept ⟨544, of_decide_eq_true rfl⟩))))
(.reject ⟨656, of_decide_eq_true rfl⟩))
(.reject ⟨335, of_decide_eq_true rfl⟩)))
(.reject ⟨752, of_decide_eq_true rfl⟩)))
(.reject ⟨406, of_decide_eq_true rfl⟩))
(.reject ⟨420, of_decide_eq_true rfl⟩))
(.split ⟨118, of_decide_eq_true rfl⟩
(.reject ⟨744, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨745, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨746, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨548, of_decide_eq_true rfl⟩)
(.accept ⟨552, of_decide_eq_true rfl⟩))
(.reject ⟨656, of_decide_eq_true rfl⟩))
(.reject ⟨406, of_decide_eq_true rfl⟩))
(.reject ⟨113, of_decide_eq_true rfl⟩))
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨556, of_decide_eq_true rfl⟩)
(.accept ⟨560, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨564, of_decide_eq_true rfl⟩)
(.accept ⟨568, of_decide_eq_true rfl⟩)))
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨415, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨572, of_decide_eq_true rfl⟩)
(.accept ⟨575, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨578, of_decide_eq_true rfl⟩)
(.accept ⟨581, of_decide_eq_true rfl⟩))))
(.reject ⟨409, of_decide_eq_true rfl⟩)))))
(.reject ⟨747, of_decide_eq_true rfl⟩)))
(.reject ⟨335, of_decide_eq_true rfl⟩)))))
(.reject ⟨440, of_decide_eq_true rfl⟩))
(.reject ⟨442, of_decide_eq_true rfl⟩))
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨247, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨415, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨514, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨440, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨445, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.reject ⟨655, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨745, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨746, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨584, of_decide_eq_true rfl⟩)
(.accept ⟨588, of_decide_eq_true rfl⟩))
(.reject ⟨747, of_decide_eq_true rfl⟩)))))))))))
(.reject ⟨409, of_decide_eq_true rfl⟩)))
(.reject ⟨336, of_decide_eq_true rfl⟩)))))
(.reject ⟨346, of_decide_eq_true rfl⟩))
(.reject ⟨194, of_decide_eq_true rfl⟩)))
(.reject ⟨138, of_decide_eq_true rfl⟩))
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨97, of_decide_eq_true rfl⟩)
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨137, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.reject ⟨521, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨522, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨523, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨750, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨601, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨305, of_decide_eq_true rfl⟩)
(.reject ⟨420, of_decide_eq_true rfl⟩))
(.reject ⟨745, of_decide_eq_true rfl⟩)))
(.reject ⟨526, of_decide_eq_true rfl⟩))
(.reject ⟨446, of_decide_eq_true rfl⟩))
(.reject ⟨520, of_decide_eq_true rfl⟩))
(.reject ⟨516, of_decide_eq_true rfl⟩))
(.reject ⟨440, of_decide_eq_true rfl⟩))
(.reject ⟨247, of_decide_eq_true rfl⟩))
(.reject ⟨96, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨95, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨117, of_decide_eq_true rfl⟩)
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨745, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨601, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.accept ⟨393, of_decide_eq_true rfl⟩)
(.reject ⟨514, of_decide_eq_true rfl⟩))
(.reject ⟨438, of_decide_eq_true rfl⟩))
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨442, of_decide_eq_true rfl⟩)
(.accept ⟨471, of_decide_eq_true rfl⟩))))
(.reject ⟨447, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨526, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨731, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨442, of_decide_eq_true rfl⟩)
(.accept ⟨589, of_decide_eq_true rfl⟩)))))))
(.reject ⟨409, of_decide_eq_true rfl⟩)))))
(.reject ⟨752, of_decide_eq_true rfl⟩))))
(.reject ⟨334, of_decide_eq_true rfl⟩))))
(.reject ⟨346, of_decide_eq_true rfl⟩))
(.reject ⟨192, of_decide_eq_true rfl⟩)))))
(.reject ⟨364, of_decide_eq_true rfl⟩))
(.reject ⟨368, of_decide_eq_true rfl⟩))
(.reject ⟨179, of_decide_eq_true rfl⟩))))))))))))
(.reject ⟨876, of_decide_eq_true rfl⟩))
(.reject ⟨584, of_decide_eq_true rfl⟩))))))))))))
(.reject ⟨527, of_decide_eq_true rfl⟩))
(.reject ⟨546, of_decide_eq_true rfl⟩))
(.reject ⟨540, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked134 : Certificate.checkMask projection candidates clauses 5469278202189931221386054943744283867448083456 13939087646233237142994895135697658624355060 cert134 = true := by
  decide +kernel
/-- The coverage subtree at node 132; `checked132` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert132 : Certificate 152 598 1161 := .split ⟨149, of_decide_eq_true rfl⟩ cert133 cert134
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked132 : Certificate.checkMask projection candidates clauses 4755654355836951280856911959019536299256710144 13939087646233237142994895135697658624355060 cert132 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4755654355836951280856911959019536299256710144 13939087646233237142994895135697658624355060 5469278202189931221386054943744283867448083456 727562933999213177672137879860445226815728372 ⟨149, of_decide_eq_true rfl⟩ cert133 cert134 (by decide +kernel) checked133 checked134
/-- The coverage subtree at node 135; `checked135` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert135 : Certificate 152 598 1161 := (.reject ⟨802, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked135 : Certificate.checkMask projection candidates clauses 4755654696119318201795375422394143731024921600 13938747363866316204531431761090226856143604 cert135 = true := by
  decide +kernel
/-- The coverage subtree at node 131; `checked131` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert131 : Certificate 152 598 1161 := .split ⟨128, of_decide_eq_true rfl⟩ cert132 cert135
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked131 : Certificate.checkMask projection candidates clauses 4755654355836951280856911959019536299256710144 13938747363866316204531431761090226856143604 cert131 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4755654355836951280856911959019536299256710144 13938747363866316204531431761090226856143604 4755654696119318201795375422394143731024921600 13939087646233237142994895135697658624355060 ⟨128, of_decide_eq_true rfl⟩ cert132 cert135 (by decide +kernel) checked132 checked135
/-- The coverage subtree at node 136; `checked136` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert136 : Certificate 152 598 1161 := (.reject ⟨676, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked136 : Certificate.checkMask projection candidates clauses 4755654355857720468291051269533658284573590528 13938747343097128770392121246968241539263220 cert136 = true := by
  decide +kernel
/-- The coverage subtree at node 130; `checked130` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert130 : Certificate 152 598 1161 := .split ⟨114, of_decide_eq_true rfl⟩ cert131 cert136
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked130 : Certificate.checkMask projection candidates clauses 4755654355836951280856911959019536299256710144 13938747343097128770392121246968241539263220 cert130 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4755654355836951280856911959019536299256710144 13938747343097128770392121246968241539263220 4755654355857720468291051269533658284573590528 13938747363866316204531431761090226856143604 ⟨114, of_decide_eq_true rfl⟩ cert131 cert136 (by decide +kernel) checked131 checked136
/-- The coverage subtree at node 137; `checked137` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert137 : Certificate 152 598 1161 := (.reject ⟨675, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked137 : Certificate.checkMask projection candidates clauses 4755654361153863263996575450634764540378088448 13938742026185145630728629631740000417884916 cert137 = true := by
  decide +kernel
/-- The coverage subtree at node 129; `checked129` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert129 : Certificate 152 598 1161 := .split ⟨122, of_decide_eq_true rfl⟩ cert130 cert137
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked129 : Certificate.checkMask projection candidates clauses 4755654355836951280856911959019536299256710144 13938742026185145630728629631740000417884916 cert129 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4755654355836951280856911959019536299256710144 13938742026185145630728629631740000417884916 4755654361153863263996575450634764540378088448 13938747343097128770392121246968241539263220 ⟨122, of_decide_eq_true rfl⟩ cert130 cert137 (by decide +kernel) checked130 checked137
/-- The coverage subtree at node 138; `checked138` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert138 : Certificate 152 598 1161 := (.reject ⟨356, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked138 : Certificate.checkMask projection candidates clauses 4755654355836951280856911959020099249210131456 13938742026185145630728629631177050464463604 cert138 = true := by
  decide +kernel
/-- The coverage subtree at node 128; `checked128` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert128 : Certificate 152 598 1161 := .split ⟨49, of_decide_eq_true rfl⟩ cert129 cert138
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked128 : Certificate.checkMask projection candidates clauses 4755654355836951280856911959019536299256710144 13938742026185145630728629631177050464463604 cert128 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4755654355836951280856911959019536299256710144 13938742026185145630728629631177050464463604 4755654355836951280856911959020099249210131456 13938742026185145630728629631740000417884916 ⟨49, of_decide_eq_true rfl⟩ cert129 cert138 (by decide +kernel) checked129 checked138
/-- The coverage subtree at node 139; `checked139` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert139 : Certificate 152 598 1161 := (.reject ⟨269, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked139 : Certificate.checkMask projection candidates clauses 4755654355836951280856911959019540697303221248 13938742026185145630728629631172652417952500 cert139 = true := by
  decide +kernel
/-- The coverage subtree at node 127; `checked127` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert127 : Certificate 152 598 1161 := .split ⟨42, of_decide_eq_true rfl⟩ cert128 cert139
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked127 : Certificate.checkMask projection candidates clauses 4755654355836951280856911959019536299256710144 13938742026185145630728629631172652417952500 cert127 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4755654355836951280856911959019536299256710144 13938742026185145630728629631172652417952500 4755654355836951280856911959019540697303221248 13938742026185145630728629631177050464463604 ⟨42, of_decide_eq_true rfl⟩ cert128 cert139 (by decide +kernel) checked128 checked139
/-- The coverage subtree at node 140; `checked140` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert140 : Certificate 152 598 1161 := (.reject ⟨141, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked140 : Certificate.checkMask projection candidates clauses 4755654355836951280856911959019536299273487360 13938742026185145630728629631172652401175284 cert140 = true := by
  decide +kernel
/-- The coverage subtree at node 126; `checked126` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert126 : Certificate 152 598 1161 := .split ⟨24, of_decide_eq_true rfl⟩ cert127 cert140
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked126 : Certificate.checkMask projection candidates clauses 4755654355836951280856911959019536299256710144 13938742026185145630728629631172652401175284 cert126 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4755654355836951280856911959019536299256710144 13938742026185145630728629631172652401175284 4755654355836951280856911959019536299273487360 13938742026185145630728629631172652417952500 ⟨24, of_decide_eq_true rfl⟩ cert127 cert140 (by decide +kernel) checked127 checked140
/-- The coverage subtree at node 141; `checked141` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert141 : Certificate 152 598 1161 := (.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨99, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨100, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨340, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨346, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨190, of_decide_eq_true rfl⟩)
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨116, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨70, of_decide_eq_true rfl⟩)
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨111, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨344, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨551, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨552, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨442, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨445, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨514, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.reject ⟨556, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨204, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨557, of_decide_eq_true rfl⟩)
(.split ⟨24, of_decide_eq_true rfl⟩
(.reject ⟨560, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.reject ⟨655, of_decide_eq_true rfl⟩)
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨715, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨446, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨149, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨71, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.split ⟨137, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨139, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.accept ⟨590, of_decide_eq_true rfl⟩)
(.accept ⟨592, of_decide_eq_true rfl⟩))
(.reject ⟨792, of_decide_eq_true rfl⟩))
(.reject ⟨888, of_decide_eq_true rfl⟩))
(.reject ⟨106, of_decide_eq_true rfl⟩))
(.reject ⟨590, of_decide_eq_true rfl⟩))
(.reject ⟨500, of_decide_eq_true rfl⟩)))
(.reject ⟨149, of_decide_eq_true rfl⟩))
(.split ⟨85, of_decide_eq_true rfl⟩
(.reject ⟨125, of_decide_eq_true rfl⟩)
(.accept ⟨594, of_decide_eq_true rfl⟩)))
(.reject ⟨747, of_decide_eq_true rfl⟩))))))))))))))))
(.reject ⟨364, of_decide_eq_true rfl⟩))
(.reject ⟨368, of_decide_eq_true rfl⟩)))
(.reject ⟨179, of_decide_eq_true rfl⟩)))))))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked141 : Certificate.checkMask projection candidates clauses 4755654355836951285808672116161057398853207040 13938742026185140678968472489651552804678388 cert141 = true := by
  decide +kernel
/-- The coverage subtree at node 125; `checked125` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert125 : Certificate 152 598 1161 := .split ⟨92, of_decide_eq_true rfl⟩ cert126 cert141
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked125 : Certificate.checkMask projection candidates clauses 4755654355836951280856911959019536299256710144 13938742026185140678968472489651552804678388 cert125 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4755654355836951280856911959019536299256710144 13938742026185140678968472489651552804678388 4755654355836951285808672116161057398853207040 13938742026185145630728629631172652401175284 ⟨92, of_decide_eq_true rfl⟩ cert126 cert141 (by decide +kernel) checked126 checked141
/-- The coverage subtree at node 142; `checked142` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert142 : Certificate 152 598 1161 := (.reject ⟨910, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked142 : Certificate.checkMask projection candidates clauses 4766804728436216592427679818155860480009700352 2788369426919829108200613353327372051688180 cert142 = true := by
  decide +kernel
/-- The coverage subtree at node 124; `checked124` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert124 : Certificate 152 598 1161 := .split ⟨143, of_decide_eq_true rfl⟩ cert125 cert142
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked124 : Certificate.checkMask projection candidates clauses 4755654355836951280856911959019536299256710144 2788369426919829108200613353327372051688180 cert124 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4755654355836951280856911959019536299256710144 2788369426919829108200613353327372051688180 4766804728436216592427679818155860480009700352 13938742026185140678968472489651552804678388 ⟨143, of_decide_eq_true rfl⟩ cert125 cert142 (by decide +kernel) checked125 checked142
/-- The coverage subtree at node 143; `checked143` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert143 : Certificate 152 598 1161 := (.reject ⟨774, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked143 : Certificate.checkMask projection candidates clauses 4755654366470775247136238942249992781499466752 2788358793095862828873630122870889808931572 cert143 = true := by
  decide +kernel
/-- The coverage subtree at node 123; `checked123` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert123 : Certificate 152 598 1161 := .split ⟨123, of_decide_eq_true rfl⟩ cert124 cert143
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked123 : Certificate.checkMask projection candidates clauses 4755654355836951280856911959019536299256710144 2788358793095862828873630122870889808931572 cert123 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4755654355836951280856911959019536299256710144 2788358793095862828873630122870889808931572 4755654366470775247136238942249992781499466752 2788369426919829108200613353327372051688180 ⟨123, of_decide_eq_true rfl⟩ cert124 cert143 (by decide +kernel) checked124 checked143
/-- The coverage subtree at node 144; `checked144` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert144 : Certificate 152 598 1161 := (.reject ⟨657, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked144 : Certificate.checkMask projection candidates clauses 4755654355837113540133741172382927877266998272 2788358792933603552044416759479311798643444 cert144 = true := by
  decide +kernel
/-- The coverage subtree at node 122; `checked122` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert122 : Certificate 152 598 1161 := .split ⟨107, of_decide_eq_true rfl⟩ cert123 cert144
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked122 : Certificate.checkMask projection candidates clauses 4755654355836951280856911959019536299256710144 2788358792933603552044416759479311798643444 cert122 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4755654355836951280856911959019536299256710144 2788358792933603552044416759479311798643444 4755654355837113540133741172382927877266998272 2788358793095862828873630122870889808931572 ⟨107, of_decide_eq_true rfl⟩ cert123 cert144 (by decide +kernel) checked123 checked144
/-- The coverage subtree at node 145; `checked145` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert145 : Certificate 152 598 1161 := (.reject ⟨37, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked145 : Certificate.checkMask projection candidates clauses 4755654355836951280856911959019536299256710272 2788358792933603552044416759479311798643316 cert145 = true := by
  decide +kernel
/-- The coverage subtree at node 121; `checked121` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert121 : Certificate 152 598 1161 := .split ⟨7, of_decide_eq_true rfl⟩ cert122 cert145
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked121 : Certificate.checkMask projection candidates clauses 4755654355836951280856911959019536299256710144 2788358792933603552044416759479311798643316 cert121 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4755654355836951280856911959019536299256710144 2788358792933603552044416759479311798643316 4755654355836951280856911959019536299256710272 2788358792933603552044416759479311798643444 ⟨7, of_decide_eq_true rfl⟩ cert122 cert145 (by decide +kernel) checked122 checked145
/-- The coverage subtree at node 146; `checked146` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert146 : Certificate 152 598 1161 := (.reject ⟨640, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked146 : Certificate.checkMask projection candidates clauses 4755654355836953816158112415478339292663120896 2788358792931068250843960300676318392232564 cert146 = true := by
  decide +kernel
/-- The coverage subtree at node 120; `checked120` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert120 : Certificate 152 598 1161 := .split ⟨101, of_decide_eq_true rfl⟩ cert121 cert146
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked120 : Certificate.checkMask projection candidates clauses 4755654355836951280856911959019536299256710144 2788358792931068250843960300676318392232564 cert120 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4755654355836951280856911959019536299256710144 2788358792931068250843960300676318392232564 4755654355836953816158112415478339292663120896 2788358792933603552044416759479311798643316 ⟨101, of_decide_eq_true rfl⟩ cert121 cert146 (by decide +kernel) checked121 checked146
/-- The coverage subtree at node 147; `checked147` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert147 : Certificate 152 598 1161 := (.reject ⟨417, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked147 : Certificate.checkMask projection candidates clauses 4755654355836951280856911963631222317684098048 2788358792931068250843955688990299964844660 cert147 = true := by
  decide +kernel
/-- The coverage subtree at node 119; `checked119` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert119 : Certificate 152 598 1161 := .split ⟨62, of_decide_eq_true rfl⟩ cert120 cert147
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked119 : Certificate.checkMask projection candidates clauses 4755654355836951280856911959019536299256710144 2788358792931068250843955688990299964844660 cert119 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4755654355836951280856911959019536299256710144 2788358792931068250843955688990299964844660 4755654355836951280856911963631222317684098048 2788358792931068250843960300676318392232564 ⟨62, of_decide_eq_true rfl⟩ cert120 cert147 (by decide +kernel) checked120 checked147
/-- The coverage subtree at node 148; `checked148` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert148 : Certificate 152 598 1161 := (.reject ⟨183, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked148 : Certificate.checkMask projection candidates clauses 4755654355836951280856911959019536299793581056 2788358792931068250843955688990299427973748 cert148 = true := by
  decide +kernel
/-- The coverage subtree at node 118; `checked118` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert118 : Certificate 152 598 1161 := .split ⟨29, of_decide_eq_true rfl⟩ cert119 cert148
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked118 : Certificate.checkMask projection candidates clauses 4755654355836951280856911959019536299256710144 2788358792931068250843955688990299427973748 cert118 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4755654355836951280856911959019536299256710144 2788358792931068250843955688990299427973748 4755654355836951280856911959019536299793581056 2788358792931068250843955688990299964844660 ⟨29, of_decide_eq_true rfl⟩ cert119 cert148 (by decide +kernel) checked119 checked148
/-- The coverage subtree at node 149; `checked149` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert149 : Certificate 152 598 1161 := (.reject ⟨0, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked149 : Certificate.checkMask projection candidates clauses 4755654355836951280856911959019536299256710148 2788358792931068250843955688990299427973744 cert149 = true := by
  decide +kernel
/-- The coverage subtree at node 117; `checked117` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert117 : Certificate 152 598 1161 := .split ⟨2, of_decide_eq_true rfl⟩ cert118 cert149
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked117 : Certificate.checkMask projection candidates clauses 4755654355836951280856911959019536299256710144 2788358792931068250843955688990299427973744 cert117 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4755654355836951280856911959019536299256710144 2788358792931068250843955688990299427973744 4755654355836951280856911959019536299256710148 2788358792931068250843955688990299427973748 ⟨2, of_decide_eq_true rfl⟩ cert118 cert149 (by decide +kernel) checked118 checked149
/-- The coverage subtree at node 159; `checked159` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert159 : Certificate 152 598 1161 := (.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨114, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨23, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨601, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨599, of_decide_eq_true rfl⟩)
(.split ⟨138, of_decide_eq_true rfl⟩
(.reject ⟨753, of_decide_eq_true rfl⟩)
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨877, of_decide_eq_true rfl⟩)
(.split ⟨8, of_decide_eq_true rfl⟩
(.reject ⟨878, of_decide_eq_true rfl⟩)
(.split ⟨55, of_decide_eq_true rfl⟩
(.reject ⟨879, of_decide_eq_true rfl⟩)
(.split ⟨58, of_decide_eq_true rfl⟩
(.reject ⟨375, of_decide_eq_true rfl⟩)
(.split ⟨134, of_decide_eq_true rfl⟩
(.reject ⟨881, of_decide_eq_true rfl⟩)
(.split ⟨135, of_decide_eq_true rfl⟩
(.reject ⟨882, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨140, of_decide_eq_true rfl⟩
(.reject ⟨883, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨101, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨1, of_decide_eq_true rfl⟩)
(.accept ⟨4, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨43, of_decide_eq_true rfl⟩)
(.accept ⟨46, of_decide_eq_true rfl⟩)))
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨917, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨109, of_decide_eq_true rfl⟩)
(.accept ⟨112, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨146, of_decide_eq_true rfl⟩)
(.accept ⟨149, of_decide_eq_true rfl⟩)))))
(.reject ⟨368, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.accept ⟨7, of_decide_eq_true rfl⟩)
(.accept ⟨9, of_decide_eq_true rfl⟩))
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨917, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.accept ⟨115, of_decide_eq_true rfl⟩)
(.accept ⟨117, of_decide_eq_true rfl⟩))))
(.reject ⟨181, of_decide_eq_true rfl⟩))
(.reject ⟨180, of_decide_eq_true rfl⟩)))
(.reject ⟨777, of_decide_eq_true rfl⟩))
(.reject ⟨37, of_decide_eq_true rfl⟩))
(.reject ⟨885, of_decide_eq_true rfl⟩))
(.reject ⟨527, of_decide_eq_true rfl⟩))
(.reject ⟨884, of_decide_eq_true rfl⟩)))
(.reject ⟨659, of_decide_eq_true rfl⟩))))))))
(.reject ⟨183, of_decide_eq_true rfl⟩))
(.reject ⟨1, of_decide_eq_true rfl⟩))
(.reject ⟨876, of_decide_eq_true rfl⟩))
(.reject ⟨584, of_decide_eq_true rfl⟩))))
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨14, of_decide_eq_true rfl⟩)
(.accept ⟨17, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨49, of_decide_eq_true rfl⟩)
(.accept ⟨52, of_decide_eq_true rfl⟩)))
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨917, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨122, of_decide_eq_true rfl⟩)
(.accept ⟨125, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨152, of_decide_eq_true rfl⟩)
(.accept ⟨155, of_decide_eq_true rfl⟩)))))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.accept ⟨20, of_decide_eq_true rfl⟩)
(.accept ⟨128, of_decide_eq_true rfl⟩))
(.reject ⟨181, of_decide_eq_true rfl⟩))
(.reject ⟨180, of_decide_eq_true rfl⟩)))
(.reject ⟨752, of_decide_eq_true rfl⟩))
(.reject ⟨369, of_decide_eq_true rfl⟩)))
(.reject ⟨655, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨750, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨23, of_decide_eq_true rfl⟩)
(.accept ⟨27, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨31, of_decide_eq_true rfl⟩)
(.accept ⟨35, of_decide_eq_true rfl⟩)))
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨55, of_decide_eq_true rfl⟩)
(.accept ⟨59, of_decide_eq_true rfl⟩))
(.reject ⟨656, of_decide_eq_true rfl⟩)))
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨917, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨131, of_decide_eq_true rfl⟩)
(.accept ⟨134, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨137, of_decide_eq_true rfl⟩)
(.accept ⟨140, of_decide_eq_true rfl⟩)))
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨158, of_decide_eq_true rfl⟩)
(.accept ⟨161, of_decide_eq_true rfl⟩))
(.reject ⟨656, of_decide_eq_true rfl⟩)))))
(.reject ⟨752, of_decide_eq_true rfl⟩)))
(.reject ⟨368, of_decide_eq_true rfl⟩))
(.reject ⟨182, of_decide_eq_true rfl⟩)))
(.reject ⟨346, of_decide_eq_true rfl⟩))
(.reject ⟨190, of_decide_eq_true rfl⟩))
(.reject ⟨117, of_decide_eq_true rfl⟩))
(.reject ⟨420, of_decide_eq_true rfl⟩))
(.split ⟨118, of_decide_eq_true rfl⟩
(.reject ⟨744, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨745, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨746, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.accept ⟨63, of_decide_eq_true rfl⟩)
(.reject ⟨656, of_decide_eq_true rfl⟩))
(.reject ⟨346, of_decide_eq_true rfl⟩))
(.reject ⟨190, of_decide_eq_true rfl⟩))
(.reject ⟨117, of_decide_eq_true rfl⟩))
(.reject ⟨113, of_decide_eq_true rfl⟩))
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨67, of_decide_eq_true rfl⟩)
(.accept ⟨69, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨78, of_decide_eq_true rfl⟩)
(.accept ⟨80, of_decide_eq_true rfl⟩)))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨346, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨71, of_decide_eq_true rfl⟩)
(.accept ⟨82, of_decide_eq_true rfl⟩))))
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨445, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨89, of_decide_eq_true rfl⟩)
(.accept ⟨91, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨346, of_decide_eq_true rfl⟩)
(.accept ⟨93, of_decide_eq_true rfl⟩)))))))
(.reject ⟨868, of_decide_eq_true rfl⟩))
(.reject ⟨747, of_decide_eq_true rfl⟩))))
(.reject ⟨368, of_decide_eq_true rfl⟩))
(.reject ⟨182, of_decide_eq_true rfl⟩))))
(.reject ⟨337, of_decide_eq_true rfl⟩))
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.reject ⟨112, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.accept ⟨99, of_decide_eq_true rfl⟩)
(.reject ⟨340, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.accept ⟨103, of_decide_eq_true rfl⟩)
(.accept ⟨105, of_decide_eq_true rfl⟩))
(.reject ⟨752, of_decide_eq_true rfl⟩)))
(.reject ⟨744, of_decide_eq_true rfl⟩))
(.reject ⟨180, of_decide_eq_true rfl⟩))
(.reject ⟨129, of_decide_eq_true rfl⟩))
(.reject ⟨115, of_decide_eq_true rfl⟩)))
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨917, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨599, of_decide_eq_true rfl⟩)
(.split ⟨138, of_decide_eq_true rfl⟩
(.reject ⟨753, of_decide_eq_true rfl⟩)
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨877, of_decide_eq_true rfl⟩)
(.split ⟨8, of_decide_eq_true rfl⟩
(.reject ⟨878, of_decide_eq_true rfl⟩)
(.split ⟨55, of_decide_eq_true rfl⟩
(.reject ⟨879, of_decide_eq_true rfl⟩)
(.split ⟨58, of_decide_eq_true rfl⟩
(.reject ⟨375, of_decide_eq_true rfl⟩)
(.split ⟨134, of_decide_eq_true rfl⟩
(.reject ⟨881, of_decide_eq_true rfl⟩)
(.split ⟨135, of_decide_eq_true rfl⟩
(.reject ⟨882, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨140, of_decide_eq_true rfl⟩
(.reject ⟨883, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨101, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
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
(.reject ⟨181, of_decide_eq_true rfl⟩))
(.reject ⟨180, of_decide_eq_true rfl⟩)))
(.reject ⟨777, of_decide_eq_true rfl⟩))
(.reject ⟨37, of_decide_eq_true rfl⟩))
(.reject ⟨885, of_decide_eq_true rfl⟩))
(.reject ⟨527, of_decide_eq_true rfl⟩))
(.reject ⟨884, of_decide_eq_true rfl⟩)))
(.reject ⟨659, of_decide_eq_true rfl⟩))))))))
(.reject ⟨183, of_decide_eq_true rfl⟩))
(.reject ⟨1, of_decide_eq_true rfl⟩))
(.reject ⟨876, of_decide_eq_true rfl⟩))
(.reject ⟨584, of_decide_eq_true rfl⟩))))
(.split ⟨119, of_decide_eq_true rfl⟩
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
(.reject ⟨181, of_decide_eq_true rfl⟩))
(.reject ⟨180, of_decide_eq_true rfl⟩)))
(.reject ⟨752, of_decide_eq_true rfl⟩)))
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨750, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨183, of_decide_eq_true rfl⟩)
(.accept ⟨186, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨201, of_decide_eq_true rfl⟩)
(.accept ⟨204, of_decide_eq_true rfl⟩)))
(.reject ⟨752, of_decide_eq_true rfl⟩)))
(.reject ⟨182, of_decide_eq_true rfl⟩))))
(.reject ⟨868, of_decide_eq_true rfl⟩))
(.reject ⟨344, of_decide_eq_true rfl⟩)))
(.reject ⟨345, of_decide_eq_true rfl⟩))
(.reject ⟨190, of_decide_eq_true rfl⟩))
(.reject ⟨147, of_decide_eq_true rfl⟩))
(.reject ⟨126, of_decide_eq_true rfl⟩))
(.reject ⟨117, of_decide_eq_true rfl⟩))
(.reject ⟨116, of_decide_eq_true rfl⟩))))
(.reject ⟨447, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨731, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨741, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨743, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨599, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨138, of_decide_eq_true rfl⟩
(.reject ⟨753, of_decide_eq_true rfl⟩)
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨877, of_decide_eq_true rfl⟩)
(.split ⟨8, of_decide_eq_true rfl⟩
(.reject ⟨878, of_decide_eq_true rfl⟩)
(.split ⟨55, of_decide_eq_true rfl⟩
(.reject ⟨879, of_decide_eq_true rfl⟩)
(.split ⟨58, of_decide_eq_true rfl⟩
(.reject ⟨375, of_decide_eq_true rfl⟩)
(.split ⟨134, of_decide_eq_true rfl⟩
(.reject ⟨881, of_decide_eq_true rfl⟩)
(.split ⟨135, of_decide_eq_true rfl⟩
(.reject ⟨882, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨140, of_decide_eq_true rfl⟩
(.reject ⟨883, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨101, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨207, of_decide_eq_true rfl⟩)
(.accept ⟨210, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨213, of_decide_eq_true rfl⟩)
(.reject ⟨180, of_decide_eq_true rfl⟩)))
(.reject ⟨446, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨241, of_decide_eq_true rfl⟩)
(.accept ⟨244, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨247, of_decide_eq_true rfl⟩)
(.accept ⟨250, of_decide_eq_true rfl⟩)))
(.reject ⟨181, of_decide_eq_true rfl⟩)))
(.reject ⟨777, of_decide_eq_true rfl⟩))
(.reject ⟨37, of_decide_eq_true rfl⟩))
(.reject ⟨885, of_decide_eq_true rfl⟩))
(.reject ⟨527, of_decide_eq_true rfl⟩))
(.reject ⟨884, of_decide_eq_true rfl⟩)))
(.reject ⟨659, of_decide_eq_true rfl⟩))))))))
(.reject ⟨183, of_decide_eq_true rfl⟩))
(.reject ⟨1, of_decide_eq_true rfl⟩))
(.reject ⟨876, of_decide_eq_true rfl⟩))
(.reject ⟨584, of_decide_eq_true rfl⟩)))
(.reject ⟨750, of_decide_eq_true rfl⟩)))
(.reject ⟨340, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.accept ⟨217, of_decide_eq_true rfl⟩)
(.accept ⟨219, of_decide_eq_true rfl⟩))
(.split ⟨47, of_decide_eq_true rfl⟩
(.accept ⟨232, of_decide_eq_true rfl⟩)
(.accept ⟨234, of_decide_eq_true rfl⟩)))
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.accept ⟨223, of_decide_eq_true rfl⟩)
(.accept ⟨238, of_decide_eq_true rfl⟩))
(.reject ⟨334, of_decide_eq_true rfl⟩)))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.accept ⟨226, of_decide_eq_true rfl⟩)
(.accept ⟨228, of_decide_eq_true rfl⟩))
(.reject ⟨182, of_decide_eq_true rfl⟩))
(.reject ⟨180, of_decide_eq_true rfl⟩)))
(.reject ⟨446, of_decide_eq_true rfl⟩))
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨253, of_decide_eq_true rfl⟩)
(.accept ⟨256, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨259, of_decide_eq_true rfl⟩)
(.accept ⟨262, of_decide_eq_true rfl⟩)))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨265, of_decide_eq_true rfl⟩)
(.accept ⟨268, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨271, of_decide_eq_true rfl⟩)
(.accept ⟨274, of_decide_eq_true rfl⟩))))
(.reject ⟨335, of_decide_eq_true rfl⟩))
(.reject ⟨181, of_decide_eq_true rfl⟩)))
(.reject ⟨752, of_decide_eq_true rfl⟩)))
(.reject ⟨868, of_decide_eq_true rfl⟩))))
(.reject ⟨147, of_decide_eq_true rfl⟩))
(.reject ⟨126, of_decide_eq_true rfl⟩))
(.reject ⟨117, of_decide_eq_true rfl⟩))
(.reject ⟨116, of_decide_eq_true rfl⟩)))
(.reject ⟨346, of_decide_eq_true rfl⟩))
(.reject ⟨194, of_decide_eq_true rfl⟩)))
(.reject ⟨663, of_decide_eq_true rfl⟩))
(.reject ⟨247, of_decide_eq_true rfl⟩))
(.reject ⟨73, of_decide_eq_true rfl⟩))
(.reject ⟨40, of_decide_eq_true rfl⟩))
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨70, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨71, of_decide_eq_true rfl⟩)
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨111, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨601, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨599, of_decide_eq_true rfl⟩)
(.split ⟨138, of_decide_eq_true rfl⟩
(.reject ⟨753, of_decide_eq_true rfl⟩)
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨877, of_decide_eq_true rfl⟩)
(.split ⟨8, of_decide_eq_true rfl⟩
(.reject ⟨878, of_decide_eq_true rfl⟩)
(.split ⟨55, of_decide_eq_true rfl⟩
(.reject ⟨879, of_decide_eq_true rfl⟩)
(.split ⟨58, of_decide_eq_true rfl⟩
(.reject ⟨375, of_decide_eq_true rfl⟩)
(.split ⟨134, of_decide_eq_true rfl⟩
(.reject ⟨881, of_decide_eq_true rfl⟩)
(.split ⟨135, of_decide_eq_true rfl⟩
(.reject ⟨882, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨140, of_decide_eq_true rfl⟩
(.reject ⟨883, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨101, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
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
(.reject ⟨777, of_decide_eq_true rfl⟩))
(.reject ⟨37, of_decide_eq_true rfl⟩))
(.reject ⟨885, of_decide_eq_true rfl⟩))
(.reject ⟨527, of_decide_eq_true rfl⟩))
(.reject ⟨884, of_decide_eq_true rfl⟩)))
(.reject ⟨659, of_decide_eq_true rfl⟩))))))))
(.reject ⟨183, of_decide_eq_true rfl⟩))
(.reject ⟨1, of_decide_eq_true rfl⟩))
(.reject ⟨876, of_decide_eq_true rfl⟩))
(.reject ⟨584, of_decide_eq_true rfl⟩))))
(.split ⟨119, of_decide_eq_true rfl⟩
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
(.reject ⟨752, of_decide_eq_true rfl⟩)))
(.reject ⟨655, of_decide_eq_true rfl⟩))
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨750, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨289, of_decide_eq_true rfl⟩)
(.accept ⟨293, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨297, of_decide_eq_true rfl⟩)
(.accept ⟨301, of_decide_eq_true rfl⟩)))
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨407, of_decide_eq_true rfl⟩)
(.accept ⟨410, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨413, of_decide_eq_true rfl⟩)
(.accept ⟨416, of_decide_eq_true rfl⟩))))
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨321, of_decide_eq_true rfl⟩)
(.accept ⟨325, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨431, of_decide_eq_true rfl⟩)
(.accept ⟨434, of_decide_eq_true rfl⟩)))
(.reject ⟨656, of_decide_eq_true rfl⟩)))
(.reject ⟨752, of_decide_eq_true rfl⟩))))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.reject ⟨744, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨745, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨746, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.accept ⟨329, of_decide_eq_true rfl⟩)
(.accept ⟨437, of_decide_eq_true rfl⟩))
(.reject ⟨747, of_decide_eq_true rfl⟩)))
(.reject ⟨656, of_decide_eq_true rfl⟩))))
(.reject ⟨113, of_decide_eq_true rfl⟩)))
(.reject ⟨440, of_decide_eq_true rfl⟩))
(.reject ⟨247, of_decide_eq_true rfl⟩))
(.reject ⟨406, of_decide_eq_true rfl⟩))
(.reject ⟨346, of_decide_eq_true rfl⟩))
(.reject ⟨190, of_decide_eq_true rfl⟩))
(.reject ⟨117, of_decide_eq_true rfl⟩))
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.reject ⟨655, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨745, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨746, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨333, of_decide_eq_true rfl⟩)
(.accept ⟨335, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨344, of_decide_eq_true rfl⟩)
(.accept ⟨346, of_decide_eq_true rfl⟩)))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨346, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨337, of_decide_eq_true rfl⟩)
(.accept ⟨348, of_decide_eq_true rfl⟩))))
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨445, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨355, of_decide_eq_true rfl⟩)
(.accept ⟨357, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨346, of_decide_eq_true rfl⟩)
(.accept ⟨359, of_decide_eq_true rfl⟩)))))
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨365, of_decide_eq_true rfl⟩)
(.accept ⟨367, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨374, of_decide_eq_true rfl⟩)
(.accept ⟨376, of_decide_eq_true rfl⟩)))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨346, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨369, of_decide_eq_true rfl⟩)
(.accept ⟨378, of_decide_eq_true rfl⟩))))
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨445, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨383, of_decide_eq_true rfl⟩)
(.accept ⟨385, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨346, of_decide_eq_true rfl⟩)
(.accept ⟨387, of_decide_eq_true rfl⟩)))))
(.reject ⟨409, of_decide_eq_true rfl⟩)))
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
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
(.reject ⟨409, of_decide_eq_true rfl⟩)))
(.reject ⟨442, of_decide_eq_true rfl⟩))
(.reject ⟨345, of_decide_eq_true rfl⟩)))
(.reject ⟨663, of_decide_eq_true rfl⟩))
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨247, of_decide_eq_true rfl⟩)
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨514, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨438, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨440, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨445, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.accept ⟨464, of_decide_eq_true rfl⟩)
(.accept ⟨466, of_decide_eq_true rfl⟩))))
(.reject ⟨345, of_decide_eq_true rfl⟩))))
(.reject ⟨409, of_decide_eq_true rfl⟩))))
(.reject ⟨747, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨447, of_decide_eq_true rfl⟩))
(.reject ⟨344, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨731, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨599, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨138, of_decide_eq_true rfl⟩
(.reject ⟨753, of_decide_eq_true rfl⟩)
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨877, of_decide_eq_true rfl⟩)
(.split ⟨8, of_decide_eq_true rfl⟩
(.reject ⟨878, of_decide_eq_true rfl⟩)
(.split ⟨55, of_decide_eq_true rfl⟩
(.reject ⟨879, of_decide_eq_true rfl⟩)
(.split ⟨58, of_decide_eq_true rfl⟩
(.reject ⟨375, of_decide_eq_true rfl⟩)
(.split ⟨134, of_decide_eq_true rfl⟩
(.reject ⟨881, of_decide_eq_true rfl⟩)
(.split ⟨135, of_decide_eq_true rfl⟩
(.reject ⟨882, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨140, of_decide_eq_true rfl⟩
(.reject ⟨883, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨101, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨473, of_decide_eq_true rfl⟩)
(.accept ⟨476, of_decide_eq_true rfl⟩))
(.reject ⟨446, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨507, of_decide_eq_true rfl⟩)
(.accept ⟨510, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨513, of_decide_eq_true rfl⟩)
(.accept ⟨516, of_decide_eq_true rfl⟩))))
(.reject ⟨777, of_decide_eq_true rfl⟩))
(.reject ⟨37, of_decide_eq_true rfl⟩))
(.reject ⟨885, of_decide_eq_true rfl⟩))
(.reject ⟨527, of_decide_eq_true rfl⟩))
(.reject ⟨884, of_decide_eq_true rfl⟩)))
(.reject ⟨659, of_decide_eq_true rfl⟩))))))))
(.reject ⟨183, of_decide_eq_true rfl⟩))
(.reject ⟨1, of_decide_eq_true rfl⟩))
(.reject ⟨876, of_decide_eq_true rfl⟩))
(.reject ⟨584, of_decide_eq_true rfl⟩)))
(.reject ⟨655, of_decide_eq_true rfl⟩))
(.reject ⟨750, of_decide_eq_true rfl⟩)))
(.reject ⟨340, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.accept ⟨479, of_decide_eq_true rfl⟩)
(.accept ⟨481, of_decide_eq_true rfl⟩))
(.split ⟨47, of_decide_eq_true rfl⟩
(.accept ⟨488, of_decide_eq_true rfl⟩)
(.accept ⟨490, of_decide_eq_true rfl⟩)))
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.accept ⟨485, of_decide_eq_true rfl⟩)
(.accept ⟨495, of_decide_eq_true rfl⟩))
(.reject ⟨334, of_decide_eq_true rfl⟩)))
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.reject ⟨655, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨499, of_decide_eq_true rfl⟩)
(.accept ⟨503, of_decide_eq_true rfl⟩)))
(.reject ⟨342, of_decide_eq_true rfl⟩)))
(.reject ⟨446, of_decide_eq_true rfl⟩))
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨519, of_decide_eq_true rfl⟩)
(.accept ⟨522, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨525, of_decide_eq_true rfl⟩)
(.accept ⟨528, of_decide_eq_true rfl⟩)))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨531, of_decide_eq_true rfl⟩)
(.accept ⟨535, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨539, of_decide_eq_true rfl⟩)
(.accept ⟨543, of_decide_eq_true rfl⟩))))
(.reject ⟨656, of_decide_eq_true rfl⟩))
(.reject ⟨335, of_decide_eq_true rfl⟩)))
(.reject ⟨752, of_decide_eq_true rfl⟩)))
(.reject ⟨406, of_decide_eq_true rfl⟩))
(.reject ⟨420, of_decide_eq_true rfl⟩))
(.split ⟨118, of_decide_eq_true rfl⟩
(.reject ⟨744, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨745, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨746, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨547, of_decide_eq_true rfl⟩)
(.accept ⟨551, of_decide_eq_true rfl⟩))
(.reject ⟨656, of_decide_eq_true rfl⟩))
(.reject ⟨406, of_decide_eq_true rfl⟩))
(.reject ⟨113, of_decide_eq_true rfl⟩))
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨555, of_decide_eq_true rfl⟩)
(.accept ⟨559, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨563, of_decide_eq_true rfl⟩)
(.accept ⟨567, of_decide_eq_true rfl⟩)))
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨571, of_decide_eq_true rfl⟩)
(.accept ⟨574, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨577, of_decide_eq_true rfl⟩)
(.accept ⟨580, of_decide_eq_true rfl⟩)))
(.reject ⟨409, of_decide_eq_true rfl⟩)))))
(.reject ⟨747, of_decide_eq_true rfl⟩)))
(.reject ⟨335, of_decide_eq_true rfl⟩)))))
(.reject ⟨440, of_decide_eq_true rfl⟩))
(.reject ⟨442, of_decide_eq_true rfl⟩))
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨247, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨514, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨440, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨445, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.reject ⟨655, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨745, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨746, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨583, of_decide_eq_true rfl⟩)
(.accept ⟨586, of_decide_eq_true rfl⟩))
(.reject ⟨747, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨409, of_decide_eq_true rfl⟩)))
(.reject ⟨336, of_decide_eq_true rfl⟩)))))
(.reject ⟨346, of_decide_eq_true rfl⟩))
(.reject ⟨194, of_decide_eq_true rfl⟩)))
(.reject ⟨368, of_decide_eq_true rfl⟩))
(.reject ⟨179, of_decide_eq_true rfl⟩))))))
(.reject ⟨138, of_decide_eq_true rfl⟩))
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨97, of_decide_eq_true rfl⟩)
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨137, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨154, of_decide_eq_true rfl⟩)
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨418, of_decide_eq_true rfl⟩)
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨88, of_decide_eq_true rfl⟩
(.reject ⟨518, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.reject ⟨521, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨522, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨523, of_decide_eq_true rfl⟩)
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨601, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨750, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.accept ⟨37, of_decide_eq_true rfl⟩)
(.accept ⟨142, of_decide_eq_true rfl⟩))
(.reject ⟨73, of_decide_eq_true rfl⟩))
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨70, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨71, of_decide_eq_true rfl⟩)
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨111, of_decide_eq_true rfl⟩)
(.accept ⟨303, of_decide_eq_true rfl⟩)))))
(.reject ⟨420, of_decide_eq_true rfl⟩))
(.reject ⟨745, of_decide_eq_true rfl⟩))
(.reject ⟨520, of_decide_eq_true rfl⟩))
(.reject ⟨516, of_decide_eq_true rfl⟩))
(.reject ⟨440, of_decide_eq_true rfl⟩))
(.reject ⟨247, of_decide_eq_true rfl⟩))
(.reject ⟨96, of_decide_eq_true rfl⟩))
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨40, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨70, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨71, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨95, of_decide_eq_true rfl⟩)
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨111, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨117, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨745, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.accept ⟨389, of_decide_eq_true rfl⟩)
(.reject ⟨514, of_decide_eq_true rfl⟩))
(.reject ⟨438, of_decide_eq_true rfl⟩))
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨442, of_decide_eq_true rfl⟩)
(.accept ⟨468, of_decide_eq_true rfl⟩))))))))))))
(.reject ⟨908, of_decide_eq_true rfl⟩))
(.reject ⟨752, of_decide_eq_true rfl⟩)))))
(.reject ⟨334, of_decide_eq_true rfl⟩)))
(.reject ⟨368, of_decide_eq_true rfl⟩))
(.reject ⟨182, of_decide_eq_true rfl⟩))))
(.reject ⟨447, of_decide_eq_true rfl⟩)))
(.reject ⟨346, of_decide_eq_true rfl⟩))
(.reject ⟨188, of_decide_eq_true rfl⟩))
(.reject ⟨164, of_decide_eq_true rfl⟩))
(.reject ⟨8, of_decide_eq_true rfl⟩))))))
(.reject ⟨802, of_decide_eq_true rfl⟩))
(.reject ⟨676, of_decide_eq_true rfl⟩))
(.reject ⟨675, of_decide_eq_true rfl⟩))
(.reject ⟨356, of_decide_eq_true rfl⟩))
(.reject ⟨269, of_decide_eq_true rfl⟩))
(.reject ⟨141, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked159 : Certificate.checkMask projection candidates clauses 4755654355836951280856911959019536299390927872 717283328005248898607819349406201475591711344 cert159 = true := by
  decide +kernel
/-- The coverage subtree at node 160; `checked160` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert160 : Certificate 152 598 1161 := (.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨99, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨100, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨337, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨340, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨346, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨190, of_decide_eq_true rfl⟩)
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨116, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨70, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨71, of_decide_eq_true rfl⟩)
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨111, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨344, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨551, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨552, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨442, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨445, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨514, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.reject ⟨556, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨204, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨557, of_decide_eq_true rfl⟩)
(.split ⟨24, of_decide_eq_true rfl⟩
(.reject ⟨560, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.reject ⟨655, of_decide_eq_true rfl⟩)
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨715, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨446, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.accept ⟨591, of_decide_eq_true rfl⟩)
(.accept ⟨593, of_decide_eq_true rfl⟩))
(.reject ⟨747, of_decide_eq_true rfl⟩)))))))))))))))))
(.reject ⟨179, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨147, of_decide_eq_true rfl⟩)))
(.reject ⟨102, of_decide_eq_true rfl⟩))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked160 : Certificate.checkMask projection candidates clauses 4755654355836951285808672116161057398987424768 717283328005248893656059192264680375995214448 cert160 = true := by
  decide +kernel
/-- The coverage subtree at node 158; `checked158` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert158 : Certificate 152 598 1161 := .split ⟨92, of_decide_eq_true rfl⟩ cert159 cert160
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked158 : Certificate.checkMask projection candidates clauses 4755654355836951280856911959019536299390927872 717283328005248893656059192264680375995214448 cert158 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4755654355836951280856911959019536299390927872 717283328005248893656059192264680375995214448 4755654355836951285808672116161057398987424768 717283328005248898607819349406201475591711344 ⟨92, of_decide_eq_true rfl⟩ cert159 cert160 (by decide +kernel) checked159 checked160
/-- The coverage subtree at node 161; `checked161` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert161 : Certificate 152 598 1161 := (.reject ⟨888, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked161 : Certificate.checkMask projection candidates clauses 4756351254124405362830084950215556560687989760 716586429717794811682886201068660114698152560 cert161 = true := by
  decide +kernel
/-- The coverage subtree at node 157; `checked157` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert157 : Certificate 152 598 1161 := .split ⟨139, of_decide_eq_true rfl⟩ cert158 cert161
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked157 : Certificate.checkMask projection candidates clauses 4755654355836951280856911959019536299390927872 716586429717794811682886201068660114698152560 cert157 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4755654355836951280856911959019536299390927872 716586429717794811682886201068660114698152560 4756351254124405362830084950215556560687989760 717283328005248893656059192264680375995214448 ⟨139, of_decide_eq_true rfl⟩ cert158 cert161 (by decide +kernel) checked158 checked161
/-- The coverage subtree at node 162; `checked162` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert162 : Certificate 152 598 1161 := (.reject ⟨500, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked162 : Certificate.checkMask projection candidates clauses 4755654355836951280856911959019536299391976448 716586429717794811682886201068660114697103984 cert162 = true := by
  decide +kernel
/-- The coverage subtree at node 156; `checked156` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert156 : Certificate 152 598 1161 := .split ⟨20, of_decide_eq_true rfl⟩ cert157 cert162
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked156 : Certificate.checkMask projection candidates clauses 4755654355836951280856911959019536299390927872 716586429717794811682886201068660114697103984 cert156 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4755654355836951280856911959019536299390927872 716586429717794811682886201068660114697103984 4755654355836951280856911959019536299391976448 716586429717794811682886201068660114698152560 ⟨20, of_decide_eq_true rfl⟩ cert157 cert162 (by decide +kernel) checked157 checked162
/-- The coverage subtree at node 163; `checked163` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert163 : Certificate 152 598 1161 := (.reject ⟨363, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked163 : Certificate.checkMask projection candidates clauses 4755654355836951280856911959021788099204613120 716586429717794811682886201066408314883418736 cert163 = true := by
  decide +kernel
/-- The coverage subtree at node 155; `checked155` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert155 : Certificate 152 598 1161 := .split ⟨51, of_decide_eq_true rfl⟩ cert156 cert163
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked155 : Certificate.checkMask projection candidates clauses 4755654355836951280856911959019536299390927872 716586429717794811682886201066408314883418736 cert155 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4755654355836951280856911959019536299390927872 716586429717794811682886201066408314883418736 4755654355836951280856911959021788099204613120 716586429717794811682886201068660114697103984 ⟨51, of_decide_eq_true rfl⟩ cert156 cert163 (by decide +kernel) checked156 checked163
/-- The coverage subtree at node 164; `checked164` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert164 : Certificate 152 598 1161 := (.reject ⟨178, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked164 : Certificate.checkMask projection candidates clauses 5469278202189931221386054943744283867582301184 2962583364814871153743216341660746692045424 cert164 = true := by
  decide +kernel
/-- The coverage subtree at node 154; `checked154` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert154 : Certificate 152 598 1161 := .split ⟨149, of_decide_eq_true rfl⟩ cert155 cert164
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked154 : Certificate.checkMask projection candidates clauses 4755654355836951280856911959019536299390927872 2962583364814871153743216341660746692045424 cert154 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4755654355836951280856911959019536299390927872 2962583364814871153743216341660746692045424 5469278202189931221386054943744283867582301184 716586429717794811682886201066408314883418736 ⟨149, of_decide_eq_true rfl⟩ cert155 cert164 (by decide +kernel) checked155 checked164
/-- The coverage subtree at node 165; `checked165` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert165 : Certificate 152 598 1161 := (.reject ⟨176, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked165 : Certificate.checkMask projection candidates clauses 4755828580408814801350205206818541364715193344 2788358792951350660449968542655681367779952 cert165 = true := by
  decide +kernel
/-- The coverage subtree at node 153; `checked153` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert153 : Certificate 152 598 1161 := .split ⟨137, of_decide_eq_true rfl⟩ cert154 cert165
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked153 : Certificate.checkMask projection candidates clauses 4755654355836951280856911959019536299390927872 2788358792951350660449968542655681367779952 cert153 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4755654355836951280856911959019536299390927872 2788358792951350660449968542655681367779952 4755828580408814801350205206818541364715193344 2962583364814871153743216341660746692045424 ⟨137, of_decide_eq_true rfl⟩ cert154 cert165 (by decide +kernel) checked154 checked165
/-- The coverage subtree at node 166; `checked166` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert166 : Certificate 152 598 1161 := (.reject ⟨175, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked166 : Certificate.checkMask projection candidates clauses 4755654355836971563266515610689960246642213888 2788358792931068250846316872231734116493936 cert166 = true := by
  decide +kernel
/-- The coverage subtree at node 152; `checked152` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert152 : Certificate 152 598 1161 := .split ⟨104, of_decide_eq_true rfl⟩ cert153 cert166
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked152 : Certificate.checkMask projection candidates clauses 4755654355836951280856911959019536299390927872 2788358792931068250846316872231734116493936 cert152 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4755654355836951280856911959019536299390927872 2788358792931068250846316872231734116493936 4755654355836971563266515610689960246642213888 2788358792951350660449968542655681367779952 ⟨104, of_decide_eq_true rfl⟩ cert153 cert166 (by decide +kernel) checked153 checked166
/-- The coverage subtree at node 167; `checked167` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert167 : Certificate 152 598 1161 := (.reject ⟨174, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked167 : Certificate.checkMask projection candidates clauses 4755654355836951280856914320202777734213534720 2788358792931068250843955688990299293887088 cert167 = true := by
  decide +kernel
/-- The coverage subtree at node 151; `checked151` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert151 : Certificate 152 598 1161 := .split ⟨71, of_decide_eq_true rfl⟩ cert152 cert167
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked151 : Certificate.checkMask projection candidates clauses 4755654355836951280856911959019536299390927872 2788358792931068250843955688990299293887088 cert151 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4755654355836951280856911959019536299390927872 2788358792931068250843955688990299293887088 4755654355836951280856914320202777734213534720 2788358792931068250846316872231734116493936 ⟨71, of_decide_eq_true rfl⟩ cert152 cert167 (by decide +kernel) checked152 checked167
/-- The coverage subtree at node 168; `checked168` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert168 : Certificate 152 598 1161 := (.reject ⟨163, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked168 : Certificate.checkMask projection candidates clauses 4755654355836951280856911959019536299391058944 2788358792931068250843955688990299293756016 cert168 = true := by
  decide +kernel
/-- The coverage subtree at node 150; `checked150` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert150 : Certificate 152 598 1161 := .split ⟨17, of_decide_eq_true rfl⟩ cert151 cert168
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked150 : Certificate.checkMask projection candidates clauses 4755654355836951280856911959019536299390927872 2788358792931068250843955688990299293756016 cert150 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4755654355836951280856911959019536299390927872 2788358792931068250843955688990299293756016 4755654355836951280856911959019536299391058944 2788358792931068250843955688990299293887088 ⟨17, of_decide_eq_true rfl⟩ cert151 cert168 (by decide +kernel) checked151 checked168
/-- The coverage subtree at node 116; `checked116` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert116 : Certificate 152 598 1161 := .split ⟨27, of_decide_eq_true rfl⟩ cert117 cert150
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked116 : Certificate.checkMask projection candidates clauses 4755654355836951280856911959019536299256710144 2788358792931068250843955688990299293756016 cert116 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4755654355836951280856911959019536299256710144 2788358792931068250843955688990299293756016 4755654355836951280856911959019536299390927872 2788358792931068250843955688990299427973744 ⟨27, of_decide_eq_true rfl⟩ cert117 cert150 (by decide +kernel) checked117 checked150
/-- The coverage subtree at node 169; `checked169` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert169 : Certificate 152 598 1161 := (.reject ⟨372, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked169 : Certificate.checkMask projection candidates clauses 4755654355836951280856911959028543498511451136 2788358792931068250843955679983100039015024 cert169 = true := by
  decide +kernel
/-- The coverage subtree at node 115; `checked115` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert115 : Certificate 152 598 1161 := .split ⟨53, of_decide_eq_true rfl⟩ cert116 cert169
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked115 : Certificate.checkMask projection candidates clauses 4755654355836951280856911959019536299256710144 2788358792931068250843955679983100039015024 cert115 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4755654355836951280856911959019536299256710144 2788358792931068250843955679983100039015024 4755654355836951280856911959028543498511451136 2788358792931068250843955688990299293756016 ⟨53, of_decide_eq_true rfl⟩ cert116 cert169 (by decide +kernel) checked116 checked169
/-- The coverage subtree at node 170; `checked170` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert170 : Certificate 152 598 1161 := (.reject ⟨24, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked170 : Certificate.checkMask projection candidates clauses 4755654355836951280856911959019536299256710176 2788358792931068250843955679983100039014992 cert170 = true := by
  decide +kernel
/-- The coverage subtree at node 114; `checked114` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert114 : Certificate 152 598 1161 := .split ⟨5, of_decide_eq_true rfl⟩ cert115 cert170
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked114 : Certificate.checkMask projection candidates clauses 4755654355836951280856911959019536299256710144 2788358792931068250843955679983100039014992 cert114 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4755654355836951280856911959019536299256710144 2788358792931068250843955679983100039014992 4755654355836951280856911959019536299256710176 2788358792931068250843955679983100039015024 ⟨5, of_decide_eq_true rfl⟩ cert115 cert170 (by decide +kernel) checked115 checked170
/-- The coverage subtree at node 171; `checked171` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert171 : Certificate 152 598 1161 := (.split ⟨7, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.reject ⟨107, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨102, of_decide_eq_true rfl⟩
(.split ⟨42, of_decide_eq_true rfl⟩
(.split ⟨47, of_decide_eq_true rfl⟩
(.split ⟨92, of_decide_eq_true rfl⟩
(.split ⟨24, of_decide_eq_true rfl⟩
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨101, of_decide_eq_true rfl⟩
(.split ⟨74, of_decide_eq_true rfl⟩
(.split ⟨78, of_decide_eq_true rfl⟩
(.split ⟨12, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨86, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.split ⟨149, of_decide_eq_true rfl⟩
(.reject ⟨637, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨36, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨136, of_decide_eq_true rfl⟩
(.split ⟨114, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨71, of_decide_eq_true rfl⟩
(.reject ⟨698, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨708, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨750, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨128, of_decide_eq_true rfl⟩
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨855, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨871, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨758, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨296, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨589, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨873, of_decide_eq_true rfl⟩)
(.split ⟨138, of_decide_eq_true rfl⟩
(.reject ⟨653, of_decide_eq_true rfl⟩)
(.split ⟨50, of_decide_eq_true rfl⟩
(.split ⟨59, of_decide_eq_true rfl⟩
(.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨877, of_decide_eq_true rfl⟩)
(.split ⟨8, of_decide_eq_true rfl⟩
(.reject ⟨878, of_decide_eq_true rfl⟩)
(.split ⟨55, of_decide_eq_true rfl⟩
(.reject ⟨879, of_decide_eq_true rfl⟩)
(.split ⟨58, of_decide_eq_true rfl⟩
(.reject ⟨375, of_decide_eq_true rfl⟩)
(.split ⟨134, of_decide_eq_true rfl⟩
(.reject ⟨881, of_decide_eq_true rfl⟩)
(.split ⟨135, of_decide_eq_true rfl⟩
(.reject ⟨882, of_decide_eq_true rfl⟩)
(.split ⟨140, of_decide_eq_true rfl⟩
(.reject ⟨883, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨924, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨926, of_decide_eq_true rfl⟩)
(.split ⟨139, of_decide_eq_true rfl⟩
(.reject ⟨929, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨601, of_decide_eq_true rfl⟩)
(.split ⟨15, of_decide_eq_true rfl⟩
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨23, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.accept ⟨25, of_decide_eq_true rfl⟩)
(.accept ⟨33, of_decide_eq_true rfl⟩))
(.reject ⟨19, of_decide_eq_true rfl⟩))
(.split ⟨106, of_decide_eq_true rfl⟩
(.accept ⟨29, of_decide_eq_true rfl⟩)
(.accept ⟨40, of_decide_eq_true rfl⟩)))
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨57, of_decide_eq_true rfl⟩)
(.accept ⟨61, of_decide_eq_true rfl⟩))
(.reject ⟨656, of_decide_eq_true rfl⟩)))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨745, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.accept ⟨65, of_decide_eq_true rfl⟩)
(.reject ⟨656, of_decide_eq_true rfl⟩)))
(.reject ⟨19, of_decide_eq_true rfl⟩))
(.reject ⟨113, of_decide_eq_true rfl⟩)))
(.reject ⟨346, of_decide_eq_true rfl⟩))
(.reject ⟨190, of_decide_eq_true rfl⟩))
(.reject ⟨117, of_decide_eq_true rfl⟩))
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨745, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨75, of_decide_eq_true rfl⟩)
(.accept ⟨86, of_decide_eq_true rfl⟩))
(.reject ⟨193, of_decide_eq_true rfl⟩))
(.reject ⟨118, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨346, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨76, of_decide_eq_true rfl⟩)
(.reject ⟨445, of_decide_eq_true rfl⟩))
(.reject ⟨19, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨87, of_decide_eq_true rfl⟩)
(.accept ⟨97, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨138, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨97, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨522, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨523, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨41, of_decide_eq_true rfl⟩)
(.reject ⟨420, of_decide_eq_true rfl⟩))
(.reject ⟨745, of_decide_eq_true rfl⟩))))
(.reject ⟨520, of_decide_eq_true rfl⟩))
(.reject ⟨346, of_decide_eq_true rfl⟩))
(.reject ⟨192, of_decide_eq_true rfl⟩)))
(.reject ⟨96, of_decide_eq_true rfl⟩)))
(.reject ⟨711, of_decide_eq_true rfl⟩))
(.reject ⟨76, of_decide_eq_true rfl⟩))
(.reject ⟨73, of_decide_eq_true rfl⟩))
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨70, of_decide_eq_true rfl⟩)
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨111, of_decide_eq_true rfl⟩)
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨23, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.accept ⟨291, of_decide_eq_true rfl⟩)
(.accept ⟨299, of_decide_eq_true rfl⟩))
(.reject ⟨19, of_decide_eq_true rfl⟩))
(.split ⟨106, of_decide_eq_true rfl⟩
(.accept ⟨295, of_decide_eq_true rfl⟩)
(.accept ⟨306, of_decide_eq_true rfl⟩)))
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨323, of_decide_eq_true rfl⟩)
(.accept ⟨327, of_decide_eq_true rfl⟩))
(.reject ⟨656, of_decide_eq_true rfl⟩)))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨745, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.accept ⟨331, of_decide_eq_true rfl⟩)
(.reject ⟨656, of_decide_eq_true rfl⟩)))
(.reject ⟨19, of_decide_eq_true rfl⟩))
(.reject ⟨113, of_decide_eq_true rfl⟩)))
(.reject ⟨346, of_decide_eq_true rfl⟩))
(.reject ⟨190, of_decide_eq_true rfl⟩))
(.reject ⟨117, of_decide_eq_true rfl⟩))
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨745, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨341, of_decide_eq_true rfl⟩)
(.accept ⟨352, of_decide_eq_true rfl⟩))
(.reject ⟨193, of_decide_eq_true rfl⟩))
(.reject ⟨118, of_decide_eq_true rfl⟩))
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨346, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨342, of_decide_eq_true rfl⟩)
(.reject ⟨445, of_decide_eq_true rfl⟩))
(.reject ⟨19, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.accept ⟨353, of_decide_eq_true rfl⟩)
(.accept ⟨363, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨138, of_decide_eq_true rfl⟩))
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨97, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨522, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨523, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨63, of_decide_eq_true rfl⟩
(.accept ⟨307, of_decide_eq_true rfl⟩)
(.reject ⟨420, of_decide_eq_true rfl⟩))
(.reject ⟨745, of_decide_eq_true rfl⟩))))
(.reject ⟨520, of_decide_eq_true rfl⟩))
(.reject ⟨346, of_decide_eq_true rfl⟩))
(.reject ⟨192, of_decide_eq_true rfl⟩)))
(.reject ⟨96, of_decide_eq_true rfl⟩)))))))
(.reject ⟨447, of_decide_eq_true rfl⟩))
(.reject ⟨731, of_decide_eq_true rfl⟩))
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨112, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨85, of_decide_eq_true rfl⟩
(.split ⟨23, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨688, of_decide_eq_true rfl⟩)
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨711, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨70, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.split ⟨37, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨493, of_decide_eq_true rfl⟩)
(.accept ⟨497, of_decide_eq_true rfl⟩))
(.split ⟨25, of_decide_eq_true rfl⟩
(.accept ⟨501, of_decide_eq_true rfl⟩)
(.accept ⟨505, of_decide_eq_true rfl⟩)))
(.reject ⟨745, of_decide_eq_true rfl⟩))
(.reject ⟨446, of_decide_eq_true rfl⟩))
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨533, of_decide_eq_true rfl⟩)
(.accept ⟨537, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨541, of_decide_eq_true rfl⟩)
(.accept ⟨545, of_decide_eq_true rfl⟩)))
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨549, of_decide_eq_true rfl⟩)
(.accept ⟨553, of_decide_eq_true rfl⟩))
(.reject ⟨113, of_decide_eq_true rfl⟩)))
(.reject ⟨656, of_decide_eq_true rfl⟩)))
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨745, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨557, of_decide_eq_true rfl⟩)
(.accept ⟨561, of_decide_eq_true rfl⟩))
(.split ⟨76, of_decide_eq_true rfl⟩
(.accept ⟨565, of_decide_eq_true rfl⟩)
(.accept ⟨569, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨138, of_decide_eq_true rfl⟩))
(.reject ⟨516, of_decide_eq_true rfl⟩))
(.reject ⟨193, of_decide_eq_true rfl⟩))
(.reject ⟨118, of_decide_eq_true rfl⟩))
(.reject ⟨345, of_decide_eq_true rfl⟩)))
(.reject ⟨18, of_decide_eq_true rfl⟩))))))
(.reject ⟨909, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨876, of_decide_eq_true rfl⟩))
(.reject ⟨584, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨802, of_decide_eq_true rfl⟩))
(.reject ⟨791, of_decide_eq_true rfl⟩))
(.reject ⟨781, of_decide_eq_true rfl⟩))
(.reject ⟨774, of_decide_eq_true rfl⟩))
(.reject ⟨752, of_decide_eq_true rfl⟩))))
(.reject ⟨706, of_decide_eq_true rfl⟩))
(.reject ⟨700, of_decide_eq_true rfl⟩)))
(.reject ⟨683, of_decide_eq_true rfl⟩))
(.reject ⟨676, of_decide_eq_true rfl⟩))
(.reject ⟨672, of_decide_eq_true rfl⟩))
(.reject ⟨377, of_decide_eq_true rfl⟩))
(.reject ⟨671, of_decide_eq_true rfl⟩))
(.reject ⟨669, of_decide_eq_true rfl⟩))
(.reject ⟨657, of_decide_eq_true rfl⟩))
(.reject ⟨540, of_decide_eq_true rfl⟩)))
(.reject ⟨430, of_decide_eq_true rfl⟩))
(.reject ⟨529, of_decide_eq_true rfl⟩))
(.reject ⟨9, of_decide_eq_true rfl⟩))
(.reject ⟨65, of_decide_eq_true rfl⟩))
(.reject ⟨458, of_decide_eq_true rfl⟩))
(.reject ⟨441, of_decide_eq_true rfl⟩))
(.reject ⟨431, of_decide_eq_true rfl⟩))
(.reject ⟨417, of_decide_eq_true rfl⟩))
(.reject ⟨364, of_decide_eq_true rfl⟩))
(.reject ⟨368, of_decide_eq_true rfl⟩))
(.reject ⟨356, of_decide_eq_true rfl⟩))
(.reject ⟨141, of_decide_eq_true rfl⟩))
(.reject ⟨99, of_decide_eq_true rfl⟩))
(.reject ⟨343, of_decide_eq_true rfl⟩))
(.reject ⟨283, of_decide_eq_true rfl⟩))
(.reject ⟨247, of_decide_eq_true rfl⟩))
(.reject ⟨183, of_decide_eq_true rfl⟩))
(.reject ⟨182, of_decide_eq_true rfl⟩))
(.reject ⟨127, of_decide_eq_true rfl⟩)))
(.reject ⟨0, of_decide_eq_true rfl⟩))
(.reject ⟨79, of_decide_eq_true rfl⟩))
(.reject ⟨39, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked171 : Certificate.checkMask projection candidates clauses 4755654355839547429286179372833801547421320192 2788358790334919821576541865717851874404944 cert171 = true := by
  decide +kernel
/-- The coverage subtree at node 113; `checked113` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert113 : Certificate 152 598 1161 := .split ⟨111, of_decide_eq_true rfl⟩ cert114 cert171
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked113 : Certificate.checkMask projection candidates clauses 4755654355836951280856911959019536299256710144 2788358790334919821576541865717851874404944 cert113 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4755654355836951280856911959019536299256710144 2788358790334919821576541865717851874404944 4755654355839547429286179372833801547421320192 2788358792931068250843955679983100039014992 ⟨111, of_decide_eq_true rfl⟩ cert114 cert171 (by decide +kernel) checked114 checked171
/-- The coverage subtree at node 111; `checked111` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert111 : Certificate 152 598 1161 := .split ⟨151, of_decide_eq_true rfl⟩ cert112 cert113
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked111 : Certificate.checkMask projection candidates clauses 1901158970425031518740340020120546026491216896 2788358790334919821576541865717851874404944 cert111 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1901158970425031518740340020120546026491216896 2788358790334919821576541865717851874404944 4755654355836951280856911959019536299256710144 2857283744202254681938148480764708124639898192 ⟨151, of_decide_eq_true rfl⟩ cert112 cert113 (by decide +kernel) checked112 checked113
/-- The coverage subtree at node 109; `checked109` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert109 : Certificate 152 598 1161 := .split ⟨68, of_decide_eq_true rfl⟩ cert110 cert111
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked109 : Certificate.checkMask projection candidates clauses 1901158970425031518740339724972640847138391040 2788358790334919821576541865717851874404944 cert109 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1901158970425031518740339724972640847138391040 2788358790334919821576541865717851874404944 1901158970425031518740340020120546026491216896 2788358790334919821576837013623031227230800 ⟨68, of_decide_eq_true rfl⟩ cert110 cert111 (by decide +kernel) checked110 checked111
/-- The coverage subtree at node 107; `checked107` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert107 : Certificate 152 598 1161 := .split ⟨150, of_decide_eq_true rfl⟩ cert108 cert109
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked107 : Certificate.checkMask projection candidates clauses 473911277719071637682053755523145710755644416 2788358790334919821576541865717851874404944 cert107 = true := by
  exact Certificate.checkMask_split projection candidates clauses 473911277719071637682053755523145710755644416 2788358790334919821576541865717851874404944 1901158970425031518740339724972640847138391040 1430036051496294800879862511315212988257151568 ⟨150, of_decide_eq_true rfl⟩ cert108 cert109 (by decide +kernel) checked108 checked109
/-- The coverage subtree at node 172; `checked172` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert172 : Certificate 152 598 1161 := (.reject ⟨901, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked172 : Certificate.checkMask projection candidates clauses 476698870868887965574745720307226755943891968 765640518591928884577081636806686157392 cert172 = true := by
  decide +kernel
/-- The coverage subtree at node 106; `checked106` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert106 : Certificate 152 598 1161 := .split ⟨141, of_decide_eq_true rfl⟩ cert107 cert172
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked106 : Certificate.checkMask projection candidates clauses 473911277719071637682053755523145710755644416 765640518591928884577081636806686157392 cert106 = true := by
  exact Certificate.checkMask_split projection candidates clauses 473911277719071637682053755523145710755644416 765640518591928884577081636806686157392 476698870868887965574745720307226755943891968 2788358790334919821576541865717851874404944 ⟨141, of_decide_eq_true rfl⟩ cert107 cert172 (by decide +kernel) checked107 checked172
/-- The coverage subtree at node 173; `checked173` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert173 : Certificate 152 598 1161 := (.reject ⟨836, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked173 : Certificate.checkMask projection candidates clauses 473911277724263934540588583151676207084864512 765635326295070349749453106310356937296 cert173 = true := by
  decide +kernel
/-- The coverage subtree at node 105; `checked105` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert105 : Certificate 152 598 1161 := .split ⟨112, of_decide_eq_true rfl⟩ cert106 cert173
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked105 : Certificate.checkMask projection candidates clauses 473911277719071637682053755523145710755644416 765635326295070349749453106310356937296 cert105 = true := by
  exact Certificate.checkMask_split projection candidates clauses 473911277719071637682053755523145710755644416 765635326295070349749453106310356937296 473911277724263934540588583151676207084864512 765640518591928884577081636806686157392 ⟨112, of_decide_eq_true rfl⟩ cert106 cert173 (by decide +kernel) checked106 checked173
/-- The coverage subtree at node 174; `checked174` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert174 : Certificate 152 598 1161 := (.reject ⟨41, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked174 : Certificate.checkMask projection candidates clauses 473911277719071637682053755523145710755644928 765635326295070349749453106310356936784 cert174 = true := by
  decide +kernel
/-- The coverage subtree at node 104; `checked104` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert104 : Certificate 152 598 1161 := .split ⟨9, of_decide_eq_true rfl⟩ cert105 cert174
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked104 : Certificate.checkMask projection candidates clauses 473911277719071637682053755523145710755644416 765635326295070349749453106310356936784 cert104 = true := by
  exact Certificate.checkMask_split projection candidates clauses 473911277719071637682053755523145710755644416 765635326295070349749453106310356936784 473911277719071637682053755523145710755644928 765635326295070349749453106310356937296 ⟨9, of_decide_eq_true rfl⟩ cert105 cert174 (by decide +kernel) checked105 checked174
/-- The coverage subtree at node 175; `checked175` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert175 : Certificate 152 598 1161 := (.reject ⟨834, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked175 : Certificate.checkMask projection candidates clauses 473911277719071637682053755523145710755652608 765635326295070349749453106310356928592 cert175 = true := by
  decide +kernel
/-- The coverage subtree at node 103; `checked103` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert103 : Certificate 152 598 1161 := .split ⟨13, of_decide_eq_true rfl⟩ cert104 cert175
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked103 : Certificate.checkMask projection candidates clauses 473911277719071637682053755523145710755644416 765635326295070349749453106310356928592 cert103 = true := by
  exact Certificate.checkMask_split projection candidates clauses 473911277719071637682053755523145710755644416 765635326295070349749453106310356928592 473911277719071637682053755523145710755652608 765635326295070349749453106310356936784 ⟨13, of_decide_eq_true rfl⟩ cert104 cert175 (by decide +kernel) checked104 checked175
/-- The coverage subtree at node 176; `checked176` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert176 : Certificate 152 598 1161 := (.reject ⟨757, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked176 : Certificate.checkMask projection candidates clauses 473911277719071716910216269787483304299594752 765635326215842187235188768716812978256 cert176 = true := by
  decide +kernel
/-- The coverage subtree at node 102; `checked102` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert102 : Certificate 152 598 1161 := .split ⟨96, of_decide_eq_true rfl⟩ cert103 cert176
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked102 : Certificate.checkMask projection candidates clauses 473911277719071637682053755523145710755644416 765635326215842187235188768716812978256 cert102 = true := by
  exact Certificate.checkMask_split projection candidates clauses 473911277719071637682053755523145710755644416 765635326215842187235188768716812978256 473911277719071716910216269787483304299594752 765635326295070349749453106310356928592 ⟨96, of_decide_eq_true rfl⟩ cert103 cert176 (by decide +kernel) checked103 checked176
/-- The coverage subtree at node 100; `checked100` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert100 : Certificate 152 598 1161 := .split ⟨94, of_decide_eq_true rfl⟩ cert101 cert102
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked100 : Certificate.checkMask projection candidates clauses 473911277719071617875013126957061312369656832 765635326215842187235188768716812978256 cert100 = true := by
  exact Certificate.checkMask_split projection candidates clauses 473911277719071617875013126957061312369656832 765635326215842187235188768716812978256 473911277719071637682053755523145710755644416 765635326235649227863754853115198965840 ⟨94, of_decide_eq_true rfl⟩ cert101 cert102 (by decide +kernel) checked101 checked102
/-- The coverage subtree at node 98; `checked98` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert98 : Certificate 152 598 1161 := .split ⟨113, of_decide_eq_true rfl⟩ cert99 cert100
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked98 : Certificate.checkMask projection candidates clauses 473911277708687024157943471700000319711216640 765635326215842187235188768716812978256 cert98 = true := by
  exact Certificate.checkMask_split projection candidates clauses 473911277708687024157943471700000319711216640 765635326215842187235188768716812978256 473911277719071617875013126957061312369656832 765645710809559256890445829709471418448 ⟨113, of_decide_eq_true rfl⟩ cert99 cert100 (by decide +kernel) checked99 checked100
/-- The coverage subtree at node 177; `checked177` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert177 : Certificate 152 598 1161 := (.reject ⟨813, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked177 : Certificate.checkMask projection candidates clauses 473911958273420866034870398449215183247639552 85070592373965260308439553853276555344 cert177 = true := by
  decide +kernel
/-- The coverage subtree at node 97; `checked97` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert97 : Certificate 152 598 1161 := .split ⟨129, of_decide_eq_true rfl⟩ cert98 cert177
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked97 : Certificate.checkMask projection candidates clauses 473911277708687024157943471700000319711216640 85070592373965260308439553853276555344 cert97 = true := by
  exact Certificate.checkMask_split projection candidates clauses 473911277708687024157943471700000319711216640 85070592373965260308439553853276555344 473911958273420866034870398449215183247639552 765635326215842187235188768716812978256 ⟨129, of_decide_eq_true rfl⟩ cert98 cert177 (by decide +kernel) checked98 checked177
/-- The coverage subtree at node 95; `checked95` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert95 : Certificate 152 598 1161 := .split ⟨46, of_decide_eq_true rfl⟩ cert96 cert97
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked95 : Certificate.checkMask projection candidates clauses 473911277708687024157943471699929950967038976 85070592373965260308439553853276555344 cert95 = true := by
  exact Certificate.checkMask_split projection candidates clauses 473911277708687024157943471699929950967038976 85070592373965260308439553853276555344 473911277708687024157943471700000319711216640 85070592373965260308439624222020733008 ⟨46, of_decide_eq_true rfl⟩ cert96 cert97 (by decide +kernel) checked96 checked97
/-- The coverage subtree at node 178; `checked178` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert178 : Certificate 152 598 1161 := (.reject ⟨328, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked178 : Certificate.checkMask projection candidates clauses 473911277708687024157944652291550668378342400 85070592373965259127847933135865251920 cert178 = true := by
  decide +kernel
/-- The coverage subtree at node 94; `checked94` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert94 : Certificate 152 598 1161 := .split ⟨70, of_decide_eq_true rfl⟩ cert95 cert178
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked94 : Certificate.checkMask projection candidates clauses 473911277708687024157943471699929950967038976 85070592373965259127847933135865251920 cert94 = true := by
  exact Certificate.checkMask_split projection candidates clauses 473911277708687024157943471699929950967038976 85070592373965259127847933135865251920 473911277708687024157944652291550668378342400 85070592373965260308439553853276555344 ⟨70, of_decide_eq_true rfl⟩ cert95 cert178 (by decide +kernel) checked95 checked178
/-- The coverage subtree at node 179; `checked179` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert179 : Certificate 152 598 1161 := (.reject ⟨103, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked179 : Certificate.checkMask projection candidates clauses 473911277708687024157943471699929950967041024 85070592373965259127847933135865249872 cert179 = true := by
  decide +kernel
/-- The coverage subtree at node 93; `checked93` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert93 : Certificate 152 598 1161 := .split ⟨11, of_decide_eq_true rfl⟩ cert94 cert179
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked93 : Certificate.checkMask projection candidates clauses 473911277708687024157943471699929950967038976 85070592373965259127847933135865249872 cert93 = true := by
  exact Certificate.checkMask_split projection candidates clauses 473911277708687024157943471699929950967038976 85070592373965259127847933135865249872 473911277708687024157943471699929950967041024 85070592373965259127847933135865251920 ⟨11, of_decide_eq_true rfl⟩ cert94 cert179 (by decide +kernel) checked94 checked179
/-- The coverage subtree at node 180; `checked180` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert180 : Certificate 152 598 1161 := (.reject ⟨795, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked180 : Certificate.checkMask projection candidates clauses 473911362779278754392559337543581808909091840 643730643262004281277923197008 cert180 = true := by
  decide +kernel
/-- The coverage subtree at node 92; `checked92` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert92 : Certificate 152 598 1161 := .split ⟨126, of_decide_eq_true rfl⟩ cert93 cert180
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked92 : Certificate.checkMask projection candidates clauses 473911277708687024157943471699929950967038976 643730643262004281277923197008 cert92 = true := by
  exact Certificate.checkMask_split projection candidates clauses 473911277708687024157943471699929950967038976 643730643262004281277923197008 473911362779278754392559337543581808909091840 85070592373965259127847933135865249872 ⟨126, of_decide_eq_true rfl⟩ cert93 cert180 (by decide +kernel) checked93 checked180
/-- The coverage subtree at node 181; `checked181` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert181 : Certificate 152 598 1161 := (.reject ⟨620, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked181 : Certificate.checkMask projection candidates clauses 473911277708687657983243585814630699318641664 9905343147889580529571594320 cert181 = true := by
  decide +kernel
/-- The coverage subtree at node 91; `checked91` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert91 : Certificate 152 598 1161 := .split ⟨99, of_decide_eq_true rfl⟩ cert92 cert181
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked91 : Certificate.checkMask projection candidates clauses 473911277708687024157943471699929950967038976 9905343147889580529571594320 cert91 = true := by
  exact Certificate.checkMask_split projection candidates clauses 473911277708687024157943471699929950967038976 9905343147889580529571594320 473911277708687657983243585814630699318641664 643730643262004281277923197008 ⟨99, of_decide_eq_true rfl⟩ cert92 cert181 (by decide +kernel) checked92 checked181
/-- The coverage subtree at node 182; `checked182` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert182 : Certificate 152 598 1161 := (.reject ⟨435, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked182 : Certificate.checkMask projection candidates clauses 473911277708687024157952916432895690257466368 9905333703156614790281166928 cert182 = true := by
  decide +kernel
/-- The coverage subtree at node 90; `checked90` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert90 : Certificate 152 598 1161 := .split ⟨73, of_decide_eq_true rfl⟩ cert91 cert182
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked90 : Certificate.checkMask projection candidates clauses 473911277708687024157943471699929950967038976 9905333703156614790281166928 cert90 = true := by
  exact Certificate.checkMask_split projection candidates clauses 473911277708687024157943471699929950967038976 9905333703156614790281166928 473911277708687024157952916432895690257466368 9905343147889580529571594320 ⟨73, of_decide_eq_true rfl⟩ cert91 cert182 (by decide +kernel) checked91 checked182
/-- The coverage subtree at node 183; `checked183` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert183 : Certificate 152 598 1161 := (.reject ⟨473, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked183 : Certificate.checkMask projection candidates clauses 473911277708687024158547934609737265554392064 9904729240246807475693813840 cert183 = true := by
  decide +kernel
/-- The coverage subtree at node 89; `checked89` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert89 : Certificate 152 598 1161 := .split ⟨79, of_decide_eq_true rfl⟩ cert90 cert183
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked89 : Certificate.checkMask projection candidates clauses 473911277708687024157943471699929950967038976 9904729240246807475693813840 cert89 = true := by
  exact Certificate.checkMask_split projection candidates clauses 473911277708687024157943471699929950967038976 9904729240246807475693813840 473911277708687024158547934609737265554392064 9905333703156614790281166928 ⟨79, of_decide_eq_true rfl⟩ cert90 cert183 (by decide +kernel) checked90 checked183
/-- The coverage subtree at node 184; `checked184` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert184 : Certificate 152 598 1161 := (.reject ⟨484, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked184 : Certificate.checkMask projection candidates clauses 473911277708687024159152397519544580141745152 9903520314427192846519107664 cert184 = true := by
  decide +kernel
/-- The coverage subtree at node 88; `checked88` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert88 : Certificate 152 598 1161 := .split ⟨80, of_decide_eq_true rfl⟩ cert89 cert184
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked88 : Certificate.checkMask projection candidates clauses 473911277708687024157943471699929950967038976 9903520314427192846519107664 cert88 = true := by
  exact Certificate.checkMask_split projection candidates clauses 473911277708687024157943471699929950967038976 9903520314427192846519107664 473911277708687024159152397519544580141745152 9904729240246807475693813840 ⟨80, of_decide_eq_true rfl⟩ cert89 cert184 (by decide +kernel) checked89 checked184
/-- The coverage subtree at node 185; `checked185` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert185 : Certificate 152 598 1161 := (.reject ⟨572, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked185 : Certificate.checkMask projection candidates clauses 473911277708687034061463785982972150160032768 144150647326113872 cert185 = true := by
  decide +kernel
/-- The coverage subtree at node 87; `checked87` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert87 : Certificate 152 598 1161 := .split ⟨93, of_decide_eq_true rfl⟩ cert88 cert185
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked87 : Certificate.checkMask projection candidates clauses 473911277708687024157943471699929950967038976 144150647326113872 cert87 = true := by
  exact Certificate.checkMask_split projection candidates clauses 473911277708687024157943471699929950967038976 144150647326113872 473911277708687034061463785982972150160032768 9903520314427192846519107664 ⟨93, of_decide_eq_true rfl⟩ cert88 cert185 (by decide +kernel) checked88 checked185
/-- The coverage subtree at node 186; `checked186` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert186 : Certificate 152 598 1161 := (.reject ⟨381, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked186 : Certificate.checkMask projection candidates clauses 473911277708687024157943471844045139042894848 35459250258000 cert186 = true := by
  decide +kernel
/-- The coverage subtree at node 86; `checked86` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert86 : Certificate 152 598 1161 := .split ⟨57, of_decide_eq_true rfl⟩ cert87 cert186
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked86 : Certificate.checkMask projection candidates clauses 473911277708687024157943471699929950967038976 35459250258000 cert86 = true := by
  exact Certificate.checkMask_split projection candidates clauses 473911277708687024157943471699929950967038976 35459250258000 473911277708687024157943471844045139042894848 144150647326113872 ⟨57, of_decide_eq_true rfl⟩ cert87 cert186 (by decide +kernel) checked87 checked186
/-- The coverage subtree at node 187; `checked187` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert187 : Certificate 152 598 1161 := (.reject ⟨17, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked187 : Certificate.checkMask projection candidates clauses 473911277708687024157943471699929950967038992 35459250257984 cert187 = true := by
  decide +kernel
/-- The coverage subtree at node 85; `checked85` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert85 : Certificate 152 598 1161 := .split ⟨4, of_decide_eq_true rfl⟩ cert86 cert187
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked85 : Certificate.checkMask projection candidates clauses 473911277708687024157943471699929950967038976 35459250257984 cert85 = true := by
  exact Certificate.checkMask_split projection candidates clauses 473911277708687024157943471699929950967038976 35459250257984 473911277708687024157943471699929950967038992 35459250258000 ⟨4, of_decide_eq_true rfl⟩ cert86 cert187 (by decide +kernel) checked86 checked187
/-- The coverage subtree at node 188; `checked188` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert188 : Certificate 152 598 1161 := (.reject ⟨301, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked188 : Certificate.checkMask projection candidates clauses 473911277708687024157943471699965135339127808 274878169152 cert188 = true := by
  decide +kernel
/-- The coverage subtree at node 84; `checked84` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert84 : Certificate 152 598 1161 := .split ⟨45, of_decide_eq_true rfl⟩ cert85 cert188
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked84 : Certificate.checkMask projection candidates clauses 473911277708687024157943471699929950967038976 274878169152 cert84 = true := by
  exact Certificate.checkMask_split projection candidates clauses 473911277708687024157943471699929950967038976 274878169152 473911277708687024157943471699965135339127808 35459250257984 ⟨45, of_decide_eq_true rfl⟩ cert85 cert188 (by decide +kernel) checked85 checked188
/-- The coverage subtree at node 189; `checked189` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert189 : Certificate 152 598 1161 := (.reject ⟨31, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked189 : Certificate.checkMask projection candidates clauses 473911277708687024157943471699929950967039040 274878169088 cert189 = true := by
  decide +kernel
/-- The coverage subtree at node 83; `checked83` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert83 : Certificate 152 598 1161 := .split ⟨6, of_decide_eq_true rfl⟩ cert84 cert189
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked83 : Certificate.checkMask projection candidates clauses 473911277708687024157943471699929950967038976 274878169088 cert83 = true := by
  exact Certificate.checkMask_split projection candidates clauses 473911277708687024157943471699929950967038976 274878169088 473911277708687024157943471699929950967039040 274878169152 ⟨6, of_decide_eq_true rfl⟩ cert84 cert189 (by decide +kernel) checked84 checked189
/-- The coverage subtree at node 190; `checked190` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert190 : Certificate 152 598 1161 := (.split ⟨118, of_decide_eq_true rfl⟩
(.reject ⟨81, of_decide_eq_true rfl⟩)
(.split ⟨111, of_decide_eq_true rfl⟩
(.reject ⟨114, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨205, of_decide_eq_true rfl⟩)
(.split ⟨149, of_decide_eq_true rfl⟩
(.reject ⟨207, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨214, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨218, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨75, of_decide_eq_true rfl⟩)
(.split ⟨15, of_decide_eq_true rfl⟩
(.reject ⟨76, of_decide_eq_true rfl⟩)
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨111, of_decide_eq_true rfl⟩)
(.split ⟨34, of_decide_eq_true rfl⟩
(.reject ⟨219, of_decide_eq_true rfl⟩)
(.split ⟨69, of_decide_eq_true rfl⟩
(.reject ⟨220, of_decide_eq_true rfl⟩)
(.split ⟨74, of_decide_eq_true rfl⟩
(.reject ⟨221, of_decide_eq_true rfl⟩)
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨222, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨224, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨227, of_decide_eq_true rfl⟩)
(.split ⟨138, of_decide_eq_true rfl⟩
(.reject ⟨234, of_decide_eq_true rfl⟩)
(.split ⟨102, of_decide_eq_true rfl⟩
(.reject ⟨236, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨242, of_decide_eq_true rfl⟩)
(.split ⟨63, of_decide_eq_true rfl⟩
(.reject ⟨406, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨419, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨420, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨438, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨440, of_decide_eq_true rfl⟩)
(.split ⟨48, of_decide_eq_true rfl⟩
(.reject ⟨118, of_decide_eq_true rfl⟩)
(.split ⟨92, of_decide_eq_true rfl⟩
(.reject ⟨345, of_decide_eq_true rfl⟩)
(.split ⟨47, of_decide_eq_true rfl⟩
(.reject ⟨99, of_decide_eq_true rfl⟩)
(.split ⟨85, of_decide_eq_true rfl⟩
(.reject ⟨125, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.reject ⟨346, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨445, of_decide_eq_true rfl⟩)
(.split ⟨145, of_decide_eq_true rfl⟩
(.reject ⟨211, of_decide_eq_true rfl⟩)
(.split ⟨37, of_decide_eq_true rfl⟩
(.reject ⟨446, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.reject ⟨556, of_decide_eq_true rfl⟩)
(.split ⟨24, of_decide_eq_true rfl⟩
(.reject ⟨560, of_decide_eq_true rfl⟩)
(.split ⟨44, of_decide_eq_true rfl⟩
(.reject ⟨591, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨296, of_decide_eq_true rfl⟩)
(.split ⟨137, of_decide_eq_true rfl⟩
(.reject ⟨708, of_decide_eq_true rfl⟩)
(.split ⟨49, of_decide_eq_true rfl⟩
(.reject ⟨720, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨873, of_decide_eq_true rfl⟩)
(.split ⟨0, of_decide_eq_true rfl⟩
(.reject ⟨877, of_decide_eq_true rfl⟩)
(.split ⟨8, of_decide_eq_true rfl⟩
(.reject ⟨878, of_decide_eq_true rfl⟩)
(.split ⟨55, of_decide_eq_true rfl⟩
(.reject ⟨879, of_decide_eq_true rfl⟩)
(.split ⟨58, of_decide_eq_true rfl⟩
(.reject ⟨375, of_decide_eq_true rfl⟩)
(.split ⟨134, of_decide_eq_true rfl⟩
(.reject ⟨881, of_decide_eq_true rfl⟩)
(.split ⟨135, of_decide_eq_true rfl⟩
(.reject ⟨882, of_decide_eq_true rfl⟩)
(.split ⟨140, of_decide_eq_true rfl⟩
(.reject ⟨883, of_decide_eq_true rfl⟩)
(.split ⟨139, of_decide_eq_true rfl⟩
(.reject ⟨929, of_decide_eq_true rfl⟩)
(.split ⟨57, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨56, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨45, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨143, of_decide_eq_true rfl⟩
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨2, of_decide_eq_true rfl⟩
(.split ⟨11, of_decide_eq_true rfl⟩
(.split ⟨29, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨33, of_decide_eq_true rfl⟩
(.split ⟨127, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨72, of_decide_eq_true rfl⟩
(.reject ⟨340, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.split ⟨51, of_decide_eq_true rfl⟩
(.accept ⟨595, of_decide_eq_true rfl⟩)
(.reject ⟨364, of_decide_eq_true rfl⟩))
(.reject ⟨368, of_decide_eq_true rfl⟩)))
(.reject ⟨328, of_decide_eq_true rfl⟩))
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
(.reject ⟨381, of_decide_eq_true rfl⟩)
(.split ⟨9, of_decide_eq_true rfl⟩
(.reject ⟨10, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨13, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.reject ⟨14, of_decide_eq_true rfl⟩)
(.split ⟨45, of_decide_eq_true rfl⟩
(.reject ⟨17, of_decide_eq_true rfl⟩)
(.split ⟨5, of_decide_eq_true rfl⟩
(.split ⟨13, of_decide_eq_true rfl⟩
(.reject ⟨41, of_decide_eq_true rfl⟩)
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨67, of_decide_eq_true rfl⟩)
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨306, of_decide_eq_true rfl⟩)
(.split ⟨42, of_decide_eq_true rfl⟩
(.reject ⟨307, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨263, of_decide_eq_true rfl⟩)
(.split ⟨59, of_decide_eq_true rfl⟩
(.reject ⟨265, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.reject ⟨280, of_decide_eq_true rfl⟩)
(.split ⟨51, of_decide_eq_true rfl⟩
(.reject ⟨308, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.reject ⟨309, of_decide_eq_true rfl⟩)
(.split ⟨86, of_decide_eq_true rfl⟩
(.reject ⟨312, of_decide_eq_true rfl⟩)
(.split ⟨127, of_decide_eq_true rfl⟩
(.reject ⟨318, of_decide_eq_true rfl⟩)
(.split ⟨125, of_decide_eq_true rfl⟩
(.reject ⟨319, of_decide_eq_true rfl⟩)
(.split ⟨52, of_decide_eq_true rfl⟩
(.reject ⟨364, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨366, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨6, of_decide_eq_true rfl⟩
(.reject ⟨382, of_decide_eq_true rfl⟩)
(.split ⟨56, of_decide_eq_true rfl⟩
(.reject ⟨387, of_decide_eq_true rfl⟩)
(.split ⟨36, of_decide_eq_true rfl⟩
(.reject ⟨377, of_decide_eq_true rfl⟩)
(.split ⟨136, of_decide_eq_true rfl⟩
(.reject ⟨378, of_decide_eq_true rfl⟩)
(.split ⟨93, of_decide_eq_true rfl⟩
(.reject ⟨390, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨712, of_decide_eq_true rfl⟩)
(.split ⟨12, of_decide_eq_true rfl⟩
(.reject ⟨791, of_decide_eq_true rfl⟩)
(.split ⟨78, of_decide_eq_true rfl⟩
(.reject ⟨65, of_decide_eq_true rfl⟩)
(.split ⟨27, of_decide_eq_true rfl⟩
(.accept ⟨596, of_decide_eq_true rfl⟩)
(.accept ⟨597, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨369, of_decide_eq_true rfl⟩))))))))))))))))
(.reject ⟨22, of_decide_eq_true rfl⟩))))))))))))))))))))))))))))))))))))))))))))))))
(.reject ⟨74, of_decide_eq_true rfl⟩))))))
(.reject ⟨182, of_decide_eq_true rfl⟩))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked190 : Certificate.checkMask projection candidates clauses 473911277708687024157943471699930225844945920 262144 cert190 = true := by
  decide +kernel
/-- The coverage subtree at node 82; `checked82` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert82 : Certificate 152 598 1161 := .split ⟨38, of_decide_eq_true rfl⟩ cert83 cert190
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked82 : Certificate.checkMask projection candidates clauses 473911277708687024157943471699929950967038976 262144 cert82 = true := by
  exact Certificate.checkMask_split projection candidates clauses 473911277708687024157943471699929950967038976 262144 473911277708687024157943471699930225844945920 274878169088 ⟨38, of_decide_eq_true rfl⟩ cert83 cert190 (by decide +kernel) checked83 checked190
/-- The coverage subtree at node 80; `checked80` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert80 : Certificate 152 598 1161 := .split ⟨130, of_decide_eq_true rfl⟩ cert81 cert82
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked80 : Certificate.checkMask projection candidates clauses 473909916579219340404089618201500223894193152 262144 cert80 = true := by
  exact Certificate.checkMask_split projection candidates clauses 473909916579219340404089618201500223894193152 262144 473911277708687024157943471699929950967038976 1361129467683753853853498429727073107968 ⟨130, of_decide_eq_true rfl⟩ cert81 cert82 (by decide +kernel) checked81 checked82
/-- The coverage subtree at node 78; `checked78` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert78 : Certificate 152 598 1161 := .split ⟨43, of_decide_eq_true rfl⟩ cert79 cert80
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked78 : Certificate.checkMask projection candidates clauses 473909916579219340404089618201491427801170944 262144 cert78 = true := by
  exact Certificate.checkMask_split projection candidates clauses 473909916579219340404089618201491427801170944 262144 473909916579219340404089618201500223894193152 8796093284352 ⟨43, of_decide_eq_true rfl⟩ cert79 cert80 (by decide +kernel) checked79 checked80
/-- The coverage subtree at node 76; `checked76` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert76 : Certificate 152 598 1161 := .split ⟨64, of_decide_eq_true rfl⟩ cert77 cert78
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked76 : Certificate.checkMask projection candidates clauses 473909916579219340404089599754747354091619328 262144 cert76 = true := by
  exact Certificate.checkMask_split projection candidates clauses 473909916579219340404089599754747354091619328 262144 473909916579219340404089618201491427801170944 18446744073709813760 ⟨64, of_decide_eq_true rfl⟩ cert77 cert78 (by decide +kernel) checked77 checked78
/-- The coverage subtree at node 74; `checked74` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert74 : Certificate 152 598 1161 := .split ⟨132, of_decide_eq_true rfl⟩ cert75 cert76
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked74 : Certificate.checkMask projection candidates clauses 473904472061348605388674185761028445800236032 262144 cert74 = true := by
  exact Certificate.checkMask_split projection candidates clauses 473904472061348605388674185761028445800236032 262144 473909916579219340404089599754747354091619328 5444517870735015415413993718908291645440 ⟨132, of_decide_eq_true rfl⟩ cert75 cert76 (by decide +kernel) checked75 checked76
/-- The coverage subtree at node 72; `checked72` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert72 : Certificate 152 598 1161 := .split ⟨144, of_decide_eq_true rfl⟩ cert73 cert74
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked72 : Certificate.checkMask projection candidates clauses 451603726862817982247138467488380084294255616 262144 cert72 = true := by
  exact Certificate.checkMask_split projection candidates clauses 451603726862817982247138467488380084294255616 262144 473904472061348605388674185761028445800236032 22300745198530623141535718272648361506242560 ⟨144, of_decide_eq_true rfl⟩ cert73 cert74 (by decide +kernel) checked73 checked74
/-- The coverage subtree at node 70; `checked70` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert70 : Certificate 152 598 1161 := .split ⟨66, of_decide_eq_true rfl⟩ cert71 cert72
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked70 : Certificate.checkMask projection candidates clauses 451603726862817982247138393701403789456049152 262144 cert70 = true := by
  exact Certificate.checkMask_split projection candidates clauses 451603726862817982247138393701403789456049152 262144 451603726862817982247138467488380084294255616 73786976294838468608 ⟨66, of_decide_eq_true rfl⟩ cert71 cert72 (by decide +kernel) checked71 checked72
/-- The coverage subtree at node 68; `checked68` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert68 : Certificate 152 598 1161 := .split ⟨131, of_decide_eq_true rfl⟩ cert69 cert70
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked68 : Certificate.checkMask projection candidates clauses 451601004603882614739430686704544335310357504 262144 cert68 = true := by
  exact Certificate.checkMask_split projection candidates clauses 451601004603882614739430686704544335310357504 262144 451603726862817982247138393701403789456049152 2722258935367507707706996859454145953792 ⟨131, of_decide_eq_true rfl⟩ cert69 cert70 (by decide +kernel) checked69 checked70
/-- The coverage subtree at node 66; `checked66` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert66 : Certificate 152 598 1161 := .split ⟨124, of_decide_eq_true rfl⟩ cert67 cert68
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked66 : Certificate.checkMask projection candidates clauses 451600983336234682180776720243631370824844288 262144 cert66 = true := by
  exact Certificate.checkMask_split projection candidates clauses 451600983336234682180776720243631370824844288 262144 451601004603882614739430686704544335310357504 21267647932558653966460912964485775360 ⟨124, of_decide_eq_true rfl⟩ cert67 cert68 (by decide +kernel) checked67 checked68
/-- The coverage subtree at node 64; `checked64` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert64 : Certificate 152 598 1161 := .split ⟨148, of_decide_eq_true rfl⟩ cert65 cert66
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked64 : Certificate.checkMask projection candidates clauses 94789060159744711916205227881257586729157632 262144 cert64 = true := by
  exact Certificate.checkMask_split projection candidates clauses 94789060159744711916205227881257586729157632 262144 451600983336234682180776720243631370824844288 356811923176489970264571492362373784095948800 ⟨148, of_decide_eq_true rfl⟩ cert65 cert66 (by decide +kernel) checked65 checked66
/-- The coverage subtree at node 62; `checked62` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert62 : Certificate 152 598 1161 := .split ⟨142, of_decide_eq_true rfl⟩ cert63 cert64
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked62 : Certificate.checkMask projection candidates clauses 89213873860112056130821298313095496352662528 262144 cert62 = true := by
  exact Certificate.checkMask_split projection candidates clauses 89213873860112056130821298313095496352662528 262144 94789060159744711916205227881257586729157632 5575186299632655785383929568162090376757248 ⟨142, of_decide_eq_true rfl⟩ cert63 cert64 (by decide +kernel) checked63 checked64
/-- The coverage subtree at node 60; `checked60` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert60 : Certificate 152 598 1161 := .split ⟨19, of_decide_eq_true rfl⟩ cert61 cert62
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked60 : Certificate.checkMask projection candidates clauses 89213873860112056130821298313095496352138240 262144 cert60 = true := by
  exact Certificate.checkMask_split projection candidates clauses 89213873860112056130821298313095496352138240 262144 89213873860112056130821298313095496352662528 786432 ⟨19, of_decide_eq_true rfl⟩ cert61 cert62 (by decide +kernel) checked61 checked62
/-- The coverage subtree at node 58; `checked58` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert58 : Certificate 152 598 1161 := .split ⟨81, of_decide_eq_true rfl⟩ cert59 cert60
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked58 : Certificate.checkMask projection candidates clauses 89213873860112056128403446673866238002725888 262144 cert58 = true := by
  exact Certificate.checkMask_split projection candidates clauses 89213873860112056128403446673866238002725888 262144 89213873860112056130821298313095496352138240 2417851639229258349674496 ⟨81, of_decide_eq_true rfl⟩ cert59 cert60 (by decide +kernel) checked59 checked60
/-- The coverage subtree at node 56; `checked56` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert56 : Certificate 152 598 1161 := .split ⟨82, of_decide_eq_true rfl⟩ cert57 cert58
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked56 : Certificate.checkMask projection candidates clauses 89213873860112056123567743395407721303901184 262144 cert56 = true := by
  exact Certificate.checkMask_split projection candidates clauses 89213873860112056123567743395407721303901184 262144 89213873860112056128403446673866238002725888 4835703278458516699086848 ⟨82, of_decide_eq_true rfl⟩ cert57 cert58 (by decide +kernel) checked57 checked58
/-- The coverage subtree at node 54; `checked54` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert54 : Certificate 152 598 1161 := .split ⟨30, of_decide_eq_true rfl⟩ cert55 cert56
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked54 : Certificate.checkMask projection candidates clauses 89213873860112056123567743395407720230159360 262144 cert54 = true := by
  exact Certificate.checkMask_split projection candidates clauses 89213873860112056123567743395407720230159360 262144 89213873860112056123567743395407721303901184 1074003968 ⟨30, of_decide_eq_true rfl⟩ cert55 cert56 (by decide +kernel) checked55 checked56
/-- The coverage subtree at node 52; `checked52` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert52 : Certificate 152 598 1161 := .split ⟨87, of_decide_eq_true rfl⟩ cert53 cert54
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked52 : Certificate.checkMask projection candidates clauses 89213873860112055968825238484735185867768832 262144 cert52 = true := by
  exact Certificate.checkMask_split projection candidates clauses 89213873860112055968825238484735185867768832 262144 89213873860112056123567743395407720230159360 154742504910672534362652672 ⟨87, of_decide_eq_true rfl⟩ cert53 cert54 (by decide +kernel) checked53 checked54
/-- The coverage subtree at node 50; `checked50` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert50 : Certificate 152 598 1161 := .split ⟨115, of_decide_eq_true rfl⟩ cert51 cert52
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked50 : Certificate.checkMask projection candidates clauses 89213873818573681100546617456491215234008064 262144 cert50 = true := by
  exact Certificate.checkMask_split projection candidates clauses 89213873818573681100546617456491215234008064 262144 89213873860112055968825238484735185867768832 41538374868278621028243970634022912 ⟨115, of_decide_eq_true rfl⟩ cert51 cert52 (by decide +kernel) checked51 checked52
/-- The coverage subtree at node 48; `checked48` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert48 : Certificate 152 598 1161 := .split ⟨105, of_decide_eq_true rfl⟩ cert49 cert50
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked48 : Certificate.checkMask projection candidates clauses 89213873818533116281339314115643320731436032 262144 cert48 = true := by
  exact Certificate.checkMask_split projection candidates clauses 89213873818533116281339314115643320731436032 262144 89213873818573681100546617456491215234008064 40564819207303340847894502834176 ⟨105, of_decide_eq_true rfl⟩ cert49 cert50 (by decide +kernel) checked49 checked50
/-- The coverage subtree at node 46; `checked46` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert46 : Certificate 152 598 1161 := .split ⟨10, of_decide_eq_true rfl⟩ cert47 cert48
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked46 : Certificate.checkMask projection candidates clauses 89213873818533116281339314115643320731435008 262144 cert46 = true := by
  exact Certificate.checkMask_split projection candidates clauses 89213873818533116281339314115643320731435008 262144 89213873818533116281339314115643320731436032 263168 ⟨10, of_decide_eq_true rfl⟩ cert47 cert48 (by decide +kernel) checked47 checked48
/-- The coverage subtree at node 44; `checked44` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert44 : Certificate 152 598 1161 := .split ⟨109, of_decide_eq_true rfl⟩ cert45 cert46
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked44 : Certificate.checkMask projection candidates clauses 89213873817884079174022460662077008690282496 262144 cert44 = true := by
  exact Certificate.checkMask_split projection candidates clauses 89213873817884079174022460662077008690282496 262144 89213873818533116281339314115643320731435008 649037107316853453566312041414656 ⟨109, of_decide_eq_true rfl⟩ cert45 cert46 (by decide +kernel) checked45 checked46
/-- The coverage subtree at node 42; `checked42` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert42 : Certificate 152 598 1161 := .split ⟨26, of_decide_eq_true rfl⟩ cert43 cert44
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked42 : Certificate.checkMask projection candidates clauses 89213873817884079174022460662077008623173632 262144 cert42 = true := by
  exact Certificate.checkMask_split projection candidates clauses 89213873817884079174022460662077008623173632 262144 89213873817884079174022460662077008690282496 67371008 ⟨26, of_decide_eq_true rfl⟩ cert43 cert44 (by decide +kernel) checked43 checked44
/-- The coverage subtree at node 40; `checked40` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert40 : Certificate 152 598 1161 := .split ⟨65, of_decide_eq_true rfl⟩ cert41 cert42
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked40 : Certificate.checkMask projection candidates clauses 89213873817884079174022423768588861204070400 262144 cert40 = true := by
  exact Certificate.checkMask_split projection candidates clauses 89213873817884079174022423768588861204070400 262144 89213873817884079174022460662077008623173632 36893488147419365376 ⟨65, of_decide_eq_true rfl⟩ cert41 cert42 (by decide +kernel) checked41 checked42
/-- The coverage subtree at node 38; `checked38` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert38 : Certificate 152 598 1161 := .split ⟨95, of_decide_eq_true rfl⟩ cert39 cert40
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked38 : Certificate.checkMask projection candidates clauses 89213873817884039559941166636420064432095232 262144 cert38 = true := by
  exact Certificate.checkMask_split projection candidates clauses 89213873817884039559941166636420064432095232 262144 89213873817884079174022423768588861204070400 39614081257132168796772237312 ⟨95, of_decide_eq_true rfl⟩ cert39 cert40 (by decide +kernel) checked39 checked40
/-- The coverage subtree at node 36; `checked36` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert36 : Certificate 152 598 1161 := .split ⟨21, of_decide_eq_true rfl⟩ cert37 cert38
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked36 : Certificate.checkMask projection candidates clauses 89213873817884039559941166636420064429998080 262144 cert36 = true := by
  exact Certificate.checkMask_split projection candidates clauses 89213873817884039559941166636420064429998080 262144 89213873817884039559941166636420064432095232 2359296 ⟨21, of_decide_eq_true rfl⟩ cert37 cert38 (by decide +kernel) checked37 checked38
/-- The coverage subtree at node 34; `checked34` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert34 : Certificate 152 598 1161 := .split ⟨108, of_decide_eq_true rfl⟩ cert35 cert36
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked34 : Certificate.checkMask projection candidates clauses 89213873817559521006282739909636908409421824 262144 cert34 = true := by
  exact Certificate.checkMask_split projection candidates clauses 89213873817559521006282739909636908409421824 262144 89213873817884039559941166636420064429998080 324518553658426726783156020838400 ⟨108, of_decide_eq_true rfl⟩ cert35 cert36 (by decide +kernel) checked35 checked36
/-- The coverage subtree at node 32; `checked32` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert32 : Certificate 152 598 1161 := .split ⟨133, of_decide_eq_true rfl⟩ cert33 cert34
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked32 : Certificate.checkMask projection candidates clauses 89202984781818050975451911922199091826655232 262144 cert32 = true := by
  exact Certificate.checkMask_split projection candidates clauses 89202984781818050975451911922199091826655232 262144 89213873817559521006282739909636908409421824 10889035741470030830827987437816583028736 ⟨133, of_decide_eq_true rfl⟩ cert33 cert34 (by decide +kernel) checked33 checked34
/-- The coverage subtree at node 30; `checked30` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert30 : Certificate 152 598 1161 := .split ⟨121, of_decide_eq_true rfl⟩ cert31 cert32
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked30 : Certificate.checkMask projection candidates clauses 89202982123362059405620166114584971265966080 262144 cert30 = true := by
  exact Certificate.checkMask_split projection candidates clauses 89202982123362059405620166114584971265966080 262144 89202984781818050975451911922199091826655232 2658455991569831745807614120560951296 ⟨121, of_decide_eq_true rfl⟩ cert31 cert32 (by decide +kernel) checked31 checked32
/-- The coverage subtree at node 28; `checked28` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert28 : Certificate 152 598 1161 := .split ⟨84, of_decide_eq_true rfl⟩ cert29 cert30
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked28 : Certificate.checkMask projection candidates clauses 89202982123362059386277353000750904470667264 262144 cert28 = true := by
  exact Certificate.checkMask_split projection candidates clauses 89202982123362059386277353000750904470667264 262144 89202982123362059405620166114584971265966080 19342813113834066795560960 ⟨84, of_decide_eq_true rfl⟩ cert29 cert30 (by decide +kernel) checked29 checked30
/-- The coverage subtree at node 26; `checked26` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert26 : Certificate 152 598 1161 := .split ⟨91, of_decide_eq_true rfl⟩ cert27 cert28
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked26 : Certificate.checkMask projection candidates clauses 89202982123362056910397274429990354672418816 262144 cert26 = true := by
  exact Certificate.checkMask_split projection candidates clauses 89202982123362056910397274429990354672418816 262144 89202982123362059386277353000750904470667264 2475880078570760549798510592 ⟨91, of_decide_eq_true rfl⟩ cert27 cert28 (by decide +kernel) checked27 checked28
/-- The coverage subtree at node 191; `checked191` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert191 : Certificate 152 598 1161 := (.reject ⟨78, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked191 : Certificate.checkMask projection candidates clauses 89202982123362056910397274429990354672680960 0 cert191 = true := by
  decide +kernel
/-- The coverage subtree at node 25; `checked25` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert25 : Certificate 152 598 1161 := .split ⟨18, of_decide_eq_true rfl⟩ cert26 cert191
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked25 : Certificate.checkMask projection candidates clauses 89202982123362056910397274429990354672418816 0 cert25 = true := by
  exact Certificate.checkMask_split projection candidates clauses 89202982123362056910397274429990354672418816 0 89202982123362056910397274429990354672680960 262144 ⟨18, of_decide_eq_true rfl⟩ cert26 cert191 (by decide +kernel) checked26 checked191
/-- The coverage subtree at node 23; `checked23` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert23 : Certificate 152 598 1161 := .split ⟨35, of_decide_eq_true rfl⟩ cert24 cert25
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked23 : Certificate.checkMask projection candidates clauses 89202982123362056910397274429990320312680448 0 cert23 = true := by
  exact Certificate.checkMask_split projection candidates clauses 89202982123362056910397274429990320312680448 0 89202982123362056910397274429990354672418816 34359738368 ⟨35, of_decide_eq_true rfl⟩ cert24 cert25 (by decide +kernel) checked24 checked25
/-- The coverage subtree at node 21; `checked21` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert21 : Certificate 152 598 1161 := .split ⟨40, of_decide_eq_true rfl⟩ cert22 cert23
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked21 : Certificate.checkMask projection candidates clauses 89202982123362056910397274429989220801052672 0 cert21 = true := by
  exact Certificate.checkMask_split projection candidates clauses 89202982123362056910397274429989220801052672 0 89202982123362056910397274429990320312680448 1099511627776 ⟨40, of_decide_eq_true rfl⟩ cert22 cert23 (by decide +kernel) checked22 checked23
/-- The coverage subtree at node 19; `checked19` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert19 : Certificate 152 598 1161 := .split ⟨103, of_decide_eq_true rfl⟩ cert20 cert21
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked19 : Certificate.checkMask projection candidates clauses 89202982123351915705595448594777247175409664 0 cert19 = true := by
  exact Certificate.checkMask_split projection candidates clauses 89202982123351915705595448594777247175409664 0 89202982123362056910397274429989220801052672 10141204801825835211973625643008 ⟨103, of_decide_eq_true rfl⟩ cert20 cert21 (by decide +kernel) checked20 checked21
/-- The coverage subtree at node 17; `checked17` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert17 : Certificate 152 598 1161 := .split ⟨83, of_decide_eq_true rfl⟩ cert18 cert19
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked17 : Certificate.checkMask projection candidates clauses 89202982123351915695924042037860213777760256 0 cert17 = true := by
  exact Certificate.checkMask_split projection candidates clauses 89202982123351915695924042037860213777760256 0 89202982123351915705595448594777247175409664 9671406556917033397649408 ⟨83, of_decide_eq_true rfl⟩ cert18 cert19 (by decide +kernel) checked18 checked19
/-- The coverage subtree at node 15; `checked15` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert15 : Certificate 152 598 1161 := .split ⟨41, of_decide_eq_true rfl⟩ cert16 cert17
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked15 : Certificate.checkMask projection candidates clauses 89202982123351915695924042037858014754504704 0 cert15 = true := by
  exact Certificate.checkMask_split projection candidates clauses 89202982123351915695924042037858014754504704 0 89202982123351915695924042037860213777760256 2199023255552 ⟨41, of_decide_eq_true rfl⟩ cert16 cert17 (by decide +kernel) checked16 checked17
/-- The coverage subtree at node 13; `checked13` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert13 : Certificate 152 598 1161 := .split ⟨146, of_decide_eq_true rfl⟩ cert14 cert15
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked13 : Certificate.checkMask projection candidates clauses 1329229423129781168947264568730583040 0 cert13 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1329229423129781168947264568730583040 0 89202982123351915695924042037858014754504704 89202980794122492566142873090593446023921664 ⟨146, of_decide_eq_true rfl⟩ cert14 cert15 (by decide +kernel) checked14 checked15
/-- The coverage subtree at node 11; `checked11` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert11 : Certificate 152 598 1161 := .split ⟨120, of_decide_eq_true rfl⟩ cert12 cert13
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked11 : Certificate.checkMask projection candidates clauses 1427344865296043457508450238464 0 cert11 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1427344865296043457508450238464 0 1329229423129781168947264568730583040 1329227995784915872903807060280344576 ⟨120, of_decide_eq_true rfl⟩ cert12 cert13 (by decide +kernel) checked12 checked13
/-- The coverage subtree at node 9; `checked9` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert9 : Certificate 152 598 1161 := .split ⟨100, of_decide_eq_true rfl⟩ cert10 cert11
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked9 : Certificate.checkMask projection candidates clauses 159694265067814056011747033088 0 cert9 = true := by
  exact Certificate.checkMask_split projection candidates clauses 159694265067814056011747033088 0 1427344865296043457508450238464 1267650600228229401496703205376 ⟨100, of_decide_eq_true rfl⟩ cert10 cert11 (by decide +kernel) checked10 checked11
/-- The coverage subtree at node 7; `checked7` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert7 : Certificate 152 598 1161 := .split ⟨97, of_decide_eq_true rfl⟩ cert8 cert9
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked7 : Certificate.checkMask projection candidates clauses 1237940039285380824659132416 0 cert7 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1237940039285380824659132416 0 159694265067814056011747033088 158456325028528675187087900672 ⟨97, of_decide_eq_true rfl⟩ cert8 cert9 (by decide +kernel) checked8 checked9
/-- The coverage subtree at node 5; `checked5` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert5 : Certificate 152 598 1161 := .split ⟨90, of_decide_eq_true rfl⟩ cert6 cert7
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked5 : Certificate.checkMask projection candidates clauses 549760008192 0 cert5 = true := by
  exact Certificate.checkMask_split projection candidates clauses 549760008192 0 1237940039285380824659132416 1237940039285380274899124224 ⟨90, of_decide_eq_true rfl⟩ cert6 cert7 (by decide +kernel) checked6 checked7
/-- The coverage subtree at node 3; `checked3` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert3 : Certificate 152 598 1161 := .split ⟨39, of_decide_eq_true rfl⟩ cert4 cert5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked3 : Certificate.checkMask projection candidates clauses 4194304 0 cert3 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4194304 0 549760008192 549755813888 ⟨39, of_decide_eq_true rfl⟩ cert4 cert5 (by decide +kernel) checked4 checked5
/-- The coverage subtree at node 1; `checked1` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert1 : Certificate 152 598 1161 := .split ⟨22, of_decide_eq_true rfl⟩ cert2 cert3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked1 : Certificate.checkMask projection candidates clauses 0 0 cert1 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 0 4194304 4194304 ⟨22, of_decide_eq_true rfl⟩ cert2 cert3 (by decide +kernel) checked2 checked3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem coverage (r : Row 152) (h : ∀ i, Satisfies (clauses i) r) :
    ∃ j, (fun i ↦ r (projection i)) = candidates j :=
  Certificate.coversMask projection candidates clauses cert1 checked1 r h
end TopologyByExample.Slices.CompactHausdorff.Candidates
