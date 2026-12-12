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
namespace TopologyByExample.Slices.CompactConnectedCWComplexes.Candidates
@[expose] section
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 0 of `rowValue` covering candidate indices `0` to `127`. -/
def rowValueChunk0 (i : Fin 1228) : Nat := (if i.val < 64 then (if i.val < 32 then (if i.val < 16 then (if i.val < 8 then (if i.val < 4 then (if i.val < 2 then (if i.val < 1 then 0 else 262144) else (if i.val < 3 then 131072 else 393216)) else (if i.val < 6 then (if i.val < 5 then 163840 else 425984) else (if i.val < 7 then 266240 else 397312))) else (if i.val < 12 then (if i.val < 10 then (if i.val < 9 then 430080 else 2048) else (if i.val < 11 then 264192 else 133120)) else (if i.val < 14 then (if i.val < 13 then 395264 else 165888) else (if i.val < 15 then 428032 else 268288)))) else (if i.val < 24 then (if i.val < 20 then (if i.val < 18 then (if i.val < 17 then 399360 else 432128) else (if i.val < 19 then 1024 else 263168)) else (if i.val < 22 then (if i.val < 21 then 132096 else 394240) else (if i.val < 23 then 164864 else 427008))) else (if i.val < 28 then (if i.val < 26 then (if i.val < 25 then 267264 else 398336) else (if i.val < 27 then 431104 else 3072)) else (if i.val < 30 then (if i.val < 29 then 265216 else 134144) else (if i.val < 31 then 396288 else 166912))))) else (if i.val < 48 then (if i.val < 40 then (if i.val < 36 then (if i.val < 34 then (if i.val < 33 then 429056 else 269312) else (if i.val < 35 then 400384 else 433152)) else (if i.val < 38 then (if i.val < 37 then 512 else 262656) else (if i.val < 39 then 131584 else 393728))) else (if i.val < 44 then (if i.val < 42 then (if i.val < 41 then 164352 else 426496) else (if i.val < 43 then 266752 else 397824)) else (if i.val < 46 then (if i.val < 45 then 430592 else 2560) else (if i.val < 47 then 264704 else 133632)))) else (if i.val < 56 then (if i.val < 52 then (if i.val < 50 then (if i.val < 49 then 395776 else 166400) else (if i.val < 51 then 428544 else 268800)) else (if i.val < 54 then (if i.val < 53 then 399872 else 432640) else (if i.val < 55 then 1536 else 263680))) else (if i.val < 60 then (if i.val < 58 then (if i.val < 57 then 132608 else 394752) else (if i.val < 59 then 165376 else 427520)) else (if i.val < 62 then (if i.val < 61 then 267776 else 398848) else (if i.val < 63 then 431616 else 3584)))))) else (if i.val < 96 then (if i.val < 80 then (if i.val < 72 then (if i.val < 68 then (if i.val < 66 then (if i.val < 65 then 265728 else 134656) else (if i.val < 67 then 396800 else 167424)) else (if i.val < 70 then (if i.val < 69 then 429568 else 269824) else (if i.val < 71 then 400896 else 433664))) else (if i.val < 76 then (if i.val < 74 then (if i.val < 73 then 256 else 262400) else (if i.val < 75 then 131328 else 393472)) else (if i.val < 78 then (if i.val < 77 then 164096 else 426240) else (if i.val < 79 then 266496 else 397568)))) else (if i.val < 88 then (if i.val < 84 then (if i.val < 82 then (if i.val < 81 then 430336 else 768) else (if i.val < 83 then 262912 else 131840)) else (if i.val < 86 then (if i.val < 85 then 393984 else 164608) else (if i.val < 87 then 426752 else 267008))) else (if i.val < 92 then (if i.val < 90 then (if i.val < 89 then 398080 else 430848) else (if i.val < 91 then 1920 else 264064)) else (if i.val < 94 then (if i.val < 93 then 132992 else 395136) else (if i.val < 95 then 165760 else 427904))))) else (if i.val < 112 then (if i.val < 104 then (if i.val < 100 then (if i.val < 98 then (if i.val < 97 then 268160 else 399232) else (if i.val < 99 then 432000 else 32)) else (if i.val < 102 then (if i.val < 101 then 262176 else 131104) else (if i.val < 103 then 393248 else 163872))) else (if i.val < 108 then (if i.val < 106 then (if i.val < 105 then 426016 else 266272) else (if i.val < 107 then 397344 else 430112)) else (if i.val < 110 then (if i.val < 109 then 2080 else 264224) else (if i.val < 111 then 133152 else 395296)))) else (if i.val < 120 then (if i.val < 116 then (if i.val < 114 then (if i.val < 113 then 165920 else 428064) else (if i.val < 115 then 268320 else 399392)) else (if i.val < 118 then (if i.val < 117 then 432160 else 1056) else (if i.val < 119 then 263200 else 132128))) else (if i.val < 124 then (if i.val < 122 then (if i.val < 121 then 394272 else 164896) else (if i.val < 123 then 427040 else 267296)) else (if i.val < 126 then (if i.val < 125 then 398368 else 431136) else (if i.val < 127 then 3104 else 265248)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 1 of `rowValue` covering candidate indices `128` to `255`. -/
def rowValueChunk1 (i : Fin 1228) : Nat := (if i.val < 192 then (if i.val < 160 then (if i.val < 144 then (if i.val < 136 then (if i.val < 132 then (if i.val < 130 then (if i.val < 129 then 134176 else 396320) else (if i.val < 131 then 166944 else 429088)) else (if i.val < 134 then (if i.val < 133 then 269344 else 400416) else (if i.val < 135 then 433184 else 544))) else (if i.val < 140 then (if i.val < 138 then (if i.val < 137 then 262688 else 131616) else (if i.val < 139 then 393760 else 164384)) else (if i.val < 142 then (if i.val < 141 then 426528 else 266784) else (if i.val < 143 then 397856 else 430624)))) else (if i.val < 152 then (if i.val < 148 then (if i.val < 146 then (if i.val < 145 then 2592 else 264736) else (if i.val < 147 then 133664 else 395808)) else (if i.val < 150 then (if i.val < 149 then 166432 else 428576) else (if i.val < 151 then 268832 else 399904))) else (if i.val < 156 then (if i.val < 154 then (if i.val < 153 then 432672 else 1568) else (if i.val < 155 then 263712 else 132640)) else (if i.val < 158 then (if i.val < 157 then 394784 else 165408) else (if i.val < 159 then 427552 else 267808))))) else (if i.val < 176 then (if i.val < 168 then (if i.val < 164 then (if i.val < 162 then (if i.val < 161 then 398880 else 431648) else (if i.val < 163 then 3616 else 265760)) else (if i.val < 166 then (if i.val < 165 then 134688 else 396832) else (if i.val < 167 then 167456 else 429600))) else (if i.val < 172 then (if i.val < 170 then (if i.val < 169 then 269856 else 400928) else (if i.val < 171 then 433696 else 288)) else (if i.val < 174 then (if i.val < 173 then 262432 else 131360) else (if i.val < 175 then 393504 else 164128)))) else (if i.val < 184 then (if i.val < 180 then (if i.val < 178 then (if i.val < 177 then 426272 else 266528) else (if i.val < 179 then 397600 else 430368)) else (if i.val < 182 then (if i.val < 181 then 800 else 262944) else (if i.val < 183 then 131872 else 394016))) else (if i.val < 188 then (if i.val < 186 then (if i.val < 185 then 164640 else 426784) else (if i.val < 187 then 267040 else 398112)) else (if i.val < 190 then (if i.val < 189 then 430880 else 1952) else (if i.val < 191 then 264096 else 133024)))))) else (if i.val < 224 then (if i.val < 208 then (if i.val < 200 then (if i.val < 196 then (if i.val < 194 then (if i.val < 193 then 395168 else 165792) else (if i.val < 195 then 427936 else 268192)) else (if i.val < 198 then (if i.val < 197 then 399264 else 432032) else (if i.val < 199 then 16 else 262160))) else (if i.val < 204 then (if i.val < 202 then (if i.val < 201 then 131088 else 393232) else (if i.val < 203 then 163856 else 426000)) else (if i.val < 206 then (if i.val < 205 then 266256 else 397328) else (if i.val < 207 then 430096 else 2064)))) else (if i.val < 216 then (if i.val < 212 then (if i.val < 210 then (if i.val < 209 then 264208 else 133136) else (if i.val < 211 then 395280 else 165904)) else (if i.val < 214 then (if i.val < 213 then 428048 else 268304) else (if i.val < 215 then 399376 else 432144))) else (if i.val < 220 then (if i.val < 218 then (if i.val < 217 then 1040 else 263184) else (if i.val < 219 then 132112 else 394256)) else (if i.val < 222 then (if i.val < 221 then 164880 else 427024) else (if i.val < 223 then 267280 else 398352))))) else (if i.val < 240 then (if i.val < 232 then (if i.val < 228 then (if i.val < 226 then (if i.val < 225 then 431120 else 3088) else (if i.val < 227 then 265232 else 134160)) else (if i.val < 230 then (if i.val < 229 then 396304 else 166928) else (if i.val < 231 then 429072 else 269328))) else (if i.val < 236 then (if i.val < 234 then (if i.val < 233 then 400400 else 433168) else (if i.val < 235 then 528 else 262672)) else (if i.val < 238 then (if i.val < 237 then 131600 else 393744) else (if i.val < 239 then 164368 else 426512)))) else (if i.val < 248 then (if i.val < 244 then (if i.val < 242 then (if i.val < 241 then 266768 else 397840) else (if i.val < 243 then 430608 else 2576)) else (if i.val < 246 then (if i.val < 245 then 264720 else 133648) else (if i.val < 247 then 395792 else 166416))) else (if i.val < 252 then (if i.val < 250 then (if i.val < 249 then 428560 else 268816) else (if i.val < 251 then 399888 else 432656)) else (if i.val < 254 then (if i.val < 253 then 1552 else 263696) else (if i.val < 255 then 132624 else 394768)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 2 of `rowValue` covering candidate indices `256` to `383`. -/
def rowValueChunk2 (i : Fin 1228) : Nat := (if i.val < 320 then (if i.val < 288 then (if i.val < 272 then (if i.val < 264 then (if i.val < 260 then (if i.val < 258 then (if i.val < 257 then 165392 else 427536) else (if i.val < 259 then 267792 else 398864)) else (if i.val < 262 then (if i.val < 261 then 431632 else 3600) else (if i.val < 263 then 265744 else 134672))) else (if i.val < 268 then (if i.val < 266 then (if i.val < 265 then 396816 else 167440) else (if i.val < 267 then 429584 else 269840)) else (if i.val < 270 then (if i.val < 269 then 400912 else 433680) else (if i.val < 271 then 272 else 262416)))) else (if i.val < 280 then (if i.val < 276 then (if i.val < 274 then (if i.val < 273 then 131344 else 393488) else (if i.val < 275 then 164112 else 426256)) else (if i.val < 278 then (if i.val < 277 then 266512 else 397584) else (if i.val < 279 then 430352 else 784))) else (if i.val < 284 then (if i.val < 282 then (if i.val < 281 then 262928 else 131856) else (if i.val < 283 then 394000 else 164624)) else (if i.val < 286 then (if i.val < 285 then 426768 else 267024) else (if i.val < 287 then 398096 else 430864))))) else (if i.val < 304 then (if i.val < 296 then (if i.val < 292 then (if i.val < 290 then (if i.val < 289 then 1936 else 264080) else (if i.val < 291 then 133008 else 395152)) else (if i.val < 294 then (if i.val < 293 then 165776 else 427920) else (if i.val < 295 then 268176 else 399248))) else (if i.val < 300 then (if i.val < 298 then (if i.val < 297 then 432016 else 48) else (if i.val < 299 then 262192 else 131120)) else (if i.val < 302 then (if i.val < 301 then 393264 else 163888) else (if i.val < 303 then 426032 else 266288)))) else (if i.val < 312 then (if i.val < 308 then (if i.val < 306 then (if i.val < 305 then 397360 else 430128) else (if i.val < 307 then 2096 else 264240)) else (if i.val < 310 then (if i.val < 309 then 133168 else 395312) else (if i.val < 311 then 165936 else 428080))) else (if i.val < 316 then (if i.val < 314 then (if i.val < 313 then 268336 else 399408) else (if i.val < 315 then 432176 else 1072)) else (if i.val < 318 then (if i.val < 317 then 263216 else 132144) else (if i.val < 319 then 394288 else 164912)))))) else (if i.val < 352 then (if i.val < 336 then (if i.val < 328 then (if i.val < 324 then (if i.val < 322 then (if i.val < 321 then 427056 else 148528) else (if i.val < 323 then 410672 else 267312)) else (if i.val < 326 then (if i.val < 325 then 398384 else 431152) else (if i.val < 327 then 3120 else 265264))) else (if i.val < 332 then (if i.val < 330 then (if i.val < 329 then 134192 else 396336) else (if i.val < 331 then 166960 else 429104)) else (if i.val < 334 then (if i.val < 333 then 269360 else 400432) else (if i.val < 335 then 433200 else 560)))) else (if i.val < 344 then (if i.val < 340 then (if i.val < 338 then (if i.val < 337 then 262704 else 131632) else (if i.val < 339 then 393776 else 164400)) else (if i.val < 342 then (if i.val < 341 then 426544 else 266800) else (if i.val < 343 then 397872 else 430640))) else (if i.val < 348 then (if i.val < 346 then (if i.val < 345 then 2608 else 264752) else (if i.val < 347 then 133680 else 395824)) else (if i.val < 350 then (if i.val < 349 then 166448 else 428592) else (if i.val < 351 then 268848 else 399920))))) else (if i.val < 368 then (if i.val < 360 then (if i.val < 356 then (if i.val < 354 then (if i.val < 353 then 432688 else 1584) else (if i.val < 355 then 263728 else 132656)) else (if i.val < 358 then (if i.val < 357 then 394800 else 165424) else (if i.val < 359 then 427568 else 267824))) else (if i.val < 364 then (if i.val < 362 then (if i.val < 361 then 398896 else 431664) else (if i.val < 363 then 3632 else 265776)) else (if i.val < 366 then (if i.val < 365 then 134704 else 396848) else (if i.val < 367 then 167472 else 429616)))) else (if i.val < 376 then (if i.val < 372 then (if i.val < 370 then (if i.val < 369 then 269872 else 400944) else (if i.val < 371 then 433712 else 304)) else (if i.val < 374 then (if i.val < 373 then 262448 else 131376) else (if i.val < 375 then 393520 else 164144))) else (if i.val < 380 then (if i.val < 378 then (if i.val < 377 then 426288 else 266544) else (if i.val < 379 then 397616 else 430384)) else (if i.val < 382 then (if i.val < 381 then 816 else 262960) else (if i.val < 383 then 131888 else 394032)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 3 of `rowValue` covering candidate indices `384` to `511`. -/
def rowValueChunk3 (i : Fin 1228) : Nat := (if i.val < 448 then (if i.val < 416 then (if i.val < 400 then (if i.val < 392 then (if i.val < 388 then (if i.val < 386 then (if i.val < 385 then 164656 else 426800) else (if i.val < 387 then 267056 else 398128)) else (if i.val < 390 then (if i.val < 389 then 430896 else 1968) else (if i.val < 391 then 264112 else 133040))) else (if i.val < 396 then (if i.val < 394 then (if i.val < 393 then 395184 else 165808) else (if i.val < 395 then 427952 else 268208)) else (if i.val < 398 then (if i.val < 397 then 399280 else 432048) else (if i.val < 399 then 8 else 262152)))) else (if i.val < 408 then (if i.val < 404 then (if i.val < 402 then (if i.val < 401 then 131080 else 393224) else (if i.val < 403 then 163848 else 425992)) else (if i.val < 406 then (if i.val < 405 then 266248 else 397320) else (if i.val < 407 then 430088 else 2056))) else (if i.val < 412 then (if i.val < 410 then (if i.val < 409 then 264200 else 133128) else (if i.val < 411 then 395272 else 165896)) else (if i.val < 414 then (if i.val < 413 then 428040 else 268296) else (if i.val < 415 then 399368 else 432136))))) else (if i.val < 432 then (if i.val < 424 then (if i.val < 420 then (if i.val < 418 then (if i.val < 417 then 520 else 262664) else (if i.val < 419 then 131592 else 393736)) else (if i.val < 422 then (if i.val < 421 then 164360 else 426504) else (if i.val < 423 then 266760 else 397832))) else (if i.val < 428 then (if i.val < 426 then (if i.val < 425 then 430600 else 2568) else (if i.val < 427 then 264712 else 133640)) else (if i.val < 430 then (if i.val < 429 then 395784 else 166408) else (if i.val < 431 then 428552 else 268808)))) else (if i.val < 440 then (if i.val < 436 then (if i.val < 434 then (if i.val < 433 then 399880 else 432648) else (if i.val < 435 then 1544 else 263688)) else (if i.val < 438 then (if i.val < 437 then 132616 else 394760) else (if i.val < 439 then 165384 else 427528))) else (if i.val < 444 then (if i.val < 442 then (if i.val < 441 then 267784 else 398856) else (if i.val < 443 then 431624 else 3592)) else (if i.val < 446 then (if i.val < 445 then 265736 else 134664) else (if i.val < 447 then 396808 else 167432)))))) else (if i.val < 480 then (if i.val < 464 then (if i.val < 456 then (if i.val < 452 then (if i.val < 450 then (if i.val < 449 then 429576 else 269832) else (if i.val < 451 then 400904 else 433672)) else (if i.val < 454 then (if i.val < 453 then 264 else 262408) else (if i.val < 455 then 131336 else 393480))) else (if i.val < 460 then (if i.val < 458 then (if i.val < 457 then 164104 else 426248) else (if i.val < 459 then 266504 else 397576)) else (if i.val < 462 then (if i.val < 461 then 430344 else 776) else (if i.val < 463 then 262920 else 131848)))) else (if i.val < 472 then (if i.val < 468 then (if i.val < 466 then (if i.val < 465 then 393992 else 164616) else (if i.val < 467 then 426760 else 267016)) else (if i.val < 470 then (if i.val < 469 then 398088 else 430856) else (if i.val < 471 then 1928 else 264072))) else (if i.val < 476 then (if i.val < 474 then (if i.val < 473 then 133000 else 395144) else (if i.val < 475 then 165768 else 427912)) else (if i.val < 478 then (if i.val < 477 then 268168 else 399240) else (if i.val < 479 then 432008 else 40))))) else (if i.val < 496 then (if i.val < 488 then (if i.val < 484 then (if i.val < 482 then (if i.val < 481 then 262184 else 131112) else (if i.val < 483 then 393256 else 163880)) else (if i.val < 486 then (if i.val < 485 then 426024 else 266280) else (if i.val < 487 then 397352 else 430120))) else (if i.val < 492 then (if i.val < 490 then (if i.val < 489 then 2088 else 264232) else (if i.val < 491 then 133160 else 395304)) else (if i.val < 494 then (if i.val < 493 then 165928 else 428072) else (if i.val < 495 then 268328 else 399400)))) else (if i.val < 504 then (if i.val < 500 then (if i.val < 498 then (if i.val < 497 then 432168 else 552) else (if i.val < 499 then 262696 else 131624)) else (if i.val < 502 then (if i.val < 501 then 393768 else 164392) else (if i.val < 503 then 426536 else 266792))) else (if i.val < 508 then (if i.val < 506 then (if i.val < 505 then 397864 else 430632) else (if i.val < 507 then 2600 else 264744)) else (if i.val < 510 then (if i.val < 509 then 133672 else 395816) else (if i.val < 511 then 166440 else 428584)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 4 of `rowValue` covering candidate indices `512` to `639`. -/
def rowValueChunk4 (i : Fin 1228) : Nat := (if i.val < 576 then (if i.val < 544 then (if i.val < 528 then (if i.val < 520 then (if i.val < 516 then (if i.val < 514 then (if i.val < 513 then 268840 else 399912) else (if i.val < 515 then 432680 else 1576)) else (if i.val < 518 then (if i.val < 517 then 263720 else 132648) else (if i.val < 519 then 394792 else 165416))) else (if i.val < 524 then (if i.val < 522 then (if i.val < 521 then 427560 else 267816) else (if i.val < 523 then 398888 else 431656)) else (if i.val < 526 then (if i.val < 525 then 3624 else 265768) else (if i.val < 527 then 134696 else 396840)))) else (if i.val < 536 then (if i.val < 532 then (if i.val < 530 then (if i.val < 529 then 167464 else 429608) else (if i.val < 531 then 269864 else 400936)) else (if i.val < 534 then (if i.val < 533 then 433704 else 296) else (if i.val < 535 then 262440 else 131368))) else (if i.val < 540 then (if i.val < 538 then (if i.val < 537 then 393512 else 164136) else (if i.val < 539 then 426280 else 266536)) else (if i.val < 542 then (if i.val < 541 then 397608 else 430376) else (if i.val < 543 then 808 else 262952))))) else (if i.val < 560 then (if i.val < 552 then (if i.val < 548 then (if i.val < 546 then (if i.val < 545 then 131880 else 394024) else (if i.val < 547 then 164648 else 426792)) else (if i.val < 550 then (if i.val < 549 then 267048 else 398120) else (if i.val < 551 then 430888 else 1960))) else (if i.val < 556 then (if i.val < 554 then (if i.val < 553 then 264104 else 133032) else (if i.val < 555 then 395176 else 165800)) else (if i.val < 558 then (if i.val < 557 then 427944 else 268200) else (if i.val < 559 then 399272 else 432040)))) else (if i.val < 568 then (if i.val < 564 then (if i.val < 562 then (if i.val < 561 then 4 else 262148) else (if i.val < 563 then 131076 else 393220)) else (if i.val < 566 then (if i.val < 565 then 163844 else 425988) else (if i.val < 567 then 266244 else 397316))) else (if i.val < 572 then (if i.val < 570 then (if i.val < 569 then 430084 else 2052) else (if i.val < 571 then 264196 else 133124)) else (if i.val < 574 then (if i.val < 573 then 395268 else 165892) else (if i.val < 575 then 428036 else 268292)))))) else (if i.val < 608 then (if i.val < 592 then (if i.val < 584 then (if i.val < 580 then (if i.val < 578 then (if i.val < 577 then 399364 else 432132) else (if i.val < 579 then 260 else 262404)) else (if i.val < 582 then (if i.val < 581 then 131332 else 393476) else (if i.val < 583 then 164100 else 426244))) else (if i.val < 588 then (if i.val < 586 then (if i.val < 585 then 266500 else 397572) else (if i.val < 587 then 430340 else 68)) else (if i.val < 590 then (if i.val < 589 then 262212 else 131140) else (if i.val < 591 then 393284 else 163908)))) else (if i.val < 600 then (if i.val < 596 then (if i.val < 594 then (if i.val < 593 then 426052 else 229444) else (if i.val < 595 then 266308 else 397380)) else (if i.val < 598 then (if i.val < 597 then 430148 else 2116) else (if i.val < 599 then 264260 else 133188))) else (if i.val < 604 then (if i.val < 602 then (if i.val < 601 then 395332 else 165956) else (if i.val < 603 then 428100 else 231492)) else (if i.val < 606 then (if i.val < 605 then 268356 else 399428) else (if i.val < 607 then 432196 else 324))))) else (if i.val < 624 then (if i.val < 616 then (if i.val < 612 then (if i.val < 610 then (if i.val < 609 then 262468 else 131396) else (if i.val < 611 then 393540 else 164164)) else (if i.val < 614 then (if i.val < 613 then 426308 else 229700) else (if i.val < 615 then 266564 else 397636))) else (if i.val < 620 then (if i.val < 618 then (if i.val < 617 then 430404 else 36) else (if i.val < 619 then 262180 else 131108)) else (if i.val < 622 then (if i.val < 621 then 393252 else 163876) else (if i.val < 623 then 426020 else 266276)))) else (if i.val < 632 then (if i.val < 628 then (if i.val < 626 then (if i.val < 625 then 397348 else 430116) else (if i.val < 627 then 2084 else 264228)) else (if i.val < 630 then (if i.val < 629 then 133156 else 395300) else (if i.val < 631 then 165924 else 428068))) else (if i.val < 636 then (if i.val < 634 then (if i.val < 633 then 268324 else 399396) else (if i.val < 635 then 432164 else 292)) else (if i.val < 638 then (if i.val < 637 then 262436 else 131364) else (if i.val < 639 then 393508 else 164132)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 5 of `rowValue` covering candidate indices `640` to `767`. -/
def rowValueChunk5 (i : Fin 1228) : Nat := (if i.val < 704 then (if i.val < 672 then (if i.val < 656 then (if i.val < 648 then (if i.val < 644 then (if i.val < 642 then (if i.val < 641 then 426276 else 266532) else (if i.val < 643 then 397604 else 430372)) else (if i.val < 646 then (if i.val < 645 then 100 else 262244) else (if i.val < 647 then 131172 else 393316))) else (if i.val < 652 then (if i.val < 650 then (if i.val < 649 then 163940 else 426084) else (if i.val < 651 then 229476 else 266340)) else (if i.val < 654 then (if i.val < 653 then 397412 else 430180) else (if i.val < 655 then 2148 else 264292)))) else (if i.val < 664 then (if i.val < 660 then (if i.val < 658 then (if i.val < 657 then 133220 else 395364) else (if i.val < 659 then 165988 else 428132)) else (if i.val < 662 then (if i.val < 661 then 231524 else 268388) else (if i.val < 663 then 399460 else 432228))) else (if i.val < 668 then (if i.val < 666 then (if i.val < 665 then 356 else 262500) else (if i.val < 667 then 131428 else 393572)) else (if i.val < 670 then (if i.val < 669 then 164196 else 426340) else (if i.val < 671 then 229732 else 266596))))) else (if i.val < 688 then (if i.val < 680 then (if i.val < 676 then (if i.val < 674 then (if i.val < 673 then 397668 else 430436) else (if i.val < 675 then 20 else 262164)) else (if i.val < 678 then (if i.val < 677 then 131092 else 393236) else (if i.val < 679 then 163860 else 426004))) else (if i.val < 684 then (if i.val < 682 then (if i.val < 681 then 266260 else 397332) else (if i.val < 683 then 430100 else 2068)) else (if i.val < 686 then (if i.val < 685 then 264212 else 133140) else (if i.val < 687 then 395284 else 165908)))) else (if i.val < 696 then (if i.val < 692 then (if i.val < 690 then (if i.val < 689 then 428052 else 268308) else (if i.val < 691 then 399380 else 432148)) else (if i.val < 694 then (if i.val < 693 then 1044 else 263188) else (if i.val < 695 then 132116 else 394260))) else (if i.val < 700 then (if i.val < 698 then (if i.val < 697 then 164884 else 427028) else (if i.val < 699 then 267284 else 398356)) else (if i.val < 702 then (if i.val < 701 then 431124 else 3092) else (if i.val < 703 then 265236 else 134164)))))) else (if i.val < 736 then (if i.val < 720 then (if i.val < 712 then (if i.val < 708 then (if i.val < 706 then (if i.val < 705 then 396308 else 166932) else (if i.val < 707 then 429076 else 269332)) else (if i.val < 710 then (if i.val < 709 then 400404 else 433172) else (if i.val < 711 then 276 else 262420))) else (if i.val < 716 then (if i.val < 714 then (if i.val < 713 then 131348 else 393492) else (if i.val < 715 then 164116 else 426260)) else (if i.val < 718 then (if i.val < 717 then 266516 else 397588) else (if i.val < 719 then 430356 else 84)))) else (if i.val < 728 then (if i.val < 724 then (if i.val < 722 then (if i.val < 721 then 262228 else 131156) else (if i.val < 723 then 393300 else 163924)) else (if i.val < 726 then (if i.val < 725 then 426068 else 229460) else (if i.val < 727 then 266324 else 397396))) else (if i.val < 732 then (if i.val < 730 then (if i.val < 729 then 430164 else 2132) else (if i.val < 731 then 264276 else 133204)) else (if i.val < 734 then (if i.val < 733 then 395348 else 165972) else (if i.val < 735 then 428116 else 231508))))) else (if i.val < 752 then (if i.val < 744 then (if i.val < 740 then (if i.val < 738 then (if i.val < 737 then 268372 else 399444) else (if i.val < 739 then 432212 else 1108)) else (if i.val < 742 then (if i.val < 741 then 263252 else 132180) else (if i.val < 743 then 394324 else 164948))) else (if i.val < 748 then (if i.val < 746 then (if i.val < 745 then 427092 else 230484) else (if i.val < 747 then 267348 else 398420)) else (if i.val < 750 then (if i.val < 749 then 431188 else 3156) else (if i.val < 751 then 265300 else 134228)))) else (if i.val < 760 then (if i.val < 756 then (if i.val < 754 then (if i.val < 753 then 396372 else 166996) else (if i.val < 755 then 429140 else 232532)) else (if i.val < 758 then (if i.val < 757 then 269396 else 400468) else (if i.val < 759 then 433236 else 340))) else (if i.val < 764 then (if i.val < 762 then (if i.val < 761 then 262484 else 131412) else (if i.val < 763 then 393556 else 164180)) else (if i.val < 766 then (if i.val < 765 then 426324 else 229716) else (if i.val < 767 then 266580 else 397652)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 6 of `rowValue` covering candidate indices `768` to `895`. -/
def rowValueChunk6 (i : Fin 1228) : Nat := (if i.val < 832 then (if i.val < 800 then (if i.val < 784 then (if i.val < 776 then (if i.val < 772 then (if i.val < 770 then (if i.val < 769 then 430420 else 52) else (if i.val < 771 then 262196 else 131124)) else (if i.val < 774 then (if i.val < 773 then 393268 else 163892) else (if i.val < 775 then 426036 else 266292))) else (if i.val < 780 then (if i.val < 778 then (if i.val < 777 then 397364 else 430132) else (if i.val < 779 then 2100 else 264244)) else (if i.val < 782 then (if i.val < 781 then 133172 else 395316) else (if i.val < 783 then 165940 else 428084)))) else (if i.val < 792 then (if i.val < 788 then (if i.val < 786 then (if i.val < 785 then 268340 else 399412) else (if i.val < 787 then 432180 else 1076)) else (if i.val < 790 then (if i.val < 789 then 263220 else 132148) else (if i.val < 791 then 394292 else 164916))) else (if i.val < 796 then (if i.val < 794 then (if i.val < 793 then 427060 else 148532) else (if i.val < 795 then 410676 else 267316)) else (if i.val < 798 then (if i.val < 797 then 398388 else 431156) else (if i.val < 799 then 3124 else 265268))))) else (if i.val < 816 then (if i.val < 808 then (if i.val < 804 then (if i.val < 802 then (if i.val < 801 then 134196 else 396340) else (if i.val < 803 then 166964 else 429108)) else (if i.val < 806 then (if i.val < 805 then 150580 else 412724) else (if i.val < 807 then 269364 else 400436))) else (if i.val < 812 then (if i.val < 810 then (if i.val < 809 then 433204 else 308) else (if i.val < 811 then 262452 else 131380)) else (if i.val < 814 then (if i.val < 813 then 393524 else 164148) else (if i.val < 815 then 426292 else 266548)))) else (if i.val < 824 then (if i.val < 820 then (if i.val < 818 then (if i.val < 817 then 397620 else 430388) else (if i.val < 819 then 116 else 262260)) else (if i.val < 822 then (if i.val < 821 then 131188 else 393332) else (if i.val < 823 then 163956 else 426100))) else (if i.val < 828 then (if i.val < 826 then (if i.val < 825 then 229492 else 266356) else (if i.val < 827 then 397428 else 430196)) else (if i.val < 830 then (if i.val < 829 then 2164 else 264308) else (if i.val < 831 then 133236 else 395380)))))) else (if i.val < 864 then (if i.val < 848 then (if i.val < 840 then (if i.val < 836 then (if i.val < 834 then (if i.val < 833 then 166004 else 428148) else (if i.val < 835 then 231540 else 268404)) else (if i.val < 838 then (if i.val < 837 then 399476 else 432244) else (if i.val < 839 then 1140 else 263284))) else (if i.val < 844 then (if i.val < 842 then (if i.val < 841 then 132212 else 394356) else (if i.val < 843 then 164980 else 427124)) else (if i.val < 846 then (if i.val < 845 then 230516 else 148596) else (if i.val < 847 then 410740 else 267380)))) else (if i.val < 856 then (if i.val < 852 then (if i.val < 850 then (if i.val < 849 then 398452 else 431220) else (if i.val < 851 then 3188 else 265332)) else (if i.val < 854 then (if i.val < 853 then 134260 else 396404) else (if i.val < 855 then 167028 else 429172))) else (if i.val < 860 then (if i.val < 858 then (if i.val < 857 then 232564 else 150644) else (if i.val < 859 then 412788 else 248948)) else (if i.val < 862 then (if i.val < 861 then 269428 else 400500) else (if i.val < 863 then 433268 else 372))))) else (if i.val < 880 then (if i.val < 872 then (if i.val < 868 then (if i.val < 866 then (if i.val < 865 then 262516 else 131444) else (if i.val < 867 then 393588 else 164212)) else (if i.val < 870 then (if i.val < 869 then 426356 else 229748) else (if i.val < 871 then 266612 else 397684))) else (if i.val < 876 then (if i.val < 874 then (if i.val < 873 then 430452 else 12) else (if i.val < 875 then 262156 else 131084)) else (if i.val < 878 then (if i.val < 877 then 393228 else 163852) else (if i.val < 879 then 425996 else 266252)))) else (if i.val < 888 then (if i.val < 884 then (if i.val < 882 then (if i.val < 881 then 397324 else 430092) else (if i.val < 883 then 2060 else 264204)) else (if i.val < 886 then (if i.val < 885 then 133132 else 395276) else (if i.val < 887 then 165900 else 428044))) else (if i.val < 892 then (if i.val < 890 then (if i.val < 889 then 268300 else 399372) else (if i.val < 891 then 432140 else 268)) else (if i.val < 894 then (if i.val < 893 then 262412 else 131340) else (if i.val < 895 then 393484 else 164108)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 7 of `rowValue` covering candidate indices `896` to `1023`. -/
def rowValueChunk7 (i : Fin 1228) : Nat := (if i.val < 960 then (if i.val < 928 then (if i.val < 912 then (if i.val < 904 then (if i.val < 900 then (if i.val < 898 then (if i.val < 897 then 426252 else 266508) else (if i.val < 899 then 397580 else 430348)) else (if i.val < 902 then (if i.val < 901 then 76 else 262220) else (if i.val < 903 then 131148 else 393292))) else (if i.val < 908 then (if i.val < 906 then (if i.val < 905 then 163916 else 426060) else (if i.val < 907 then 229452 else 266316)) else (if i.val < 910 then (if i.val < 909 then 397388 else 430156) else (if i.val < 911 then 2124 else 264268)))) else (if i.val < 920 then (if i.val < 916 then (if i.val < 914 then (if i.val < 913 then 133196 else 395340) else (if i.val < 915 then 165964 else 428108)) else (if i.val < 918 then (if i.val < 917 then 231500 else 268364) else (if i.val < 919 then 399436 else 432204))) else (if i.val < 924 then (if i.val < 922 then (if i.val < 921 then 332 else 262476) else (if i.val < 923 then 131404 else 393548)) else (if i.val < 926 then (if i.val < 925 then 164172 else 426316) else (if i.val < 927 then 229708 else 266572))))) else (if i.val < 944 then (if i.val < 936 then (if i.val < 932 then (if i.val < 930 then (if i.val < 929 then 397644 else 430412) else (if i.val < 931 then 44 else 262188)) else (if i.val < 934 then (if i.val < 933 then 131116 else 393260) else (if i.val < 935 then 163884 else 426028))) else (if i.val < 940 then (if i.val < 938 then (if i.val < 937 then 266284 else 397356) else (if i.val < 939 then 430124 else 2092)) else (if i.val < 942 then (if i.val < 941 then 264236 else 133164) else (if i.val < 943 then 395308 else 165932)))) else (if i.val < 952 then (if i.val < 948 then (if i.val < 946 then (if i.val < 945 then 428076 else 268332) else (if i.val < 947 then 399404 else 432172)) else (if i.val < 950 then (if i.val < 949 then 300 else 262444) else (if i.val < 951 then 131372 else 393516))) else (if i.val < 956 then (if i.val < 954 then (if i.val < 953 then 164140 else 426284) else (if i.val < 955 then 266540 else 397612)) else (if i.val < 958 then (if i.val < 957 then 430380 else 108) else (if i.val < 959 then 262252 else 131180)))))) else (if i.val < 992 then (if i.val < 976 then (if i.val < 968 then (if i.val < 964 then (if i.val < 962 then (if i.val < 961 then 393324 else 163948) else (if i.val < 963 then 426092 else 229484)) else (if i.val < 966 then (if i.val < 965 then 266348 else 397420) else (if i.val < 967 then 430188 else 2156))) else (if i.val < 972 then (if i.val < 970 then (if i.val < 969 then 264300 else 133228) else (if i.val < 971 then 395372 else 165996)) else (if i.val < 974 then (if i.val < 973 then 428140 else 231532) else (if i.val < 975 then 268396 else 399468)))) else (if i.val < 984 then (if i.val < 980 then (if i.val < 978 then (if i.val < 977 then 432236 else 364) else (if i.val < 979 then 262508 else 131436)) else (if i.val < 982 then (if i.val < 981 then 393580 else 164204) else (if i.val < 983 then 426348 else 229740))) else (if i.val < 988 then (if i.val < 986 then (if i.val < 985 then 266604 else 397676) else (if i.val < 987 then 430444 else 192060)) else (if i.val < 990 then (if i.val < 989 then 542 else 262686) else (if i.val < 991 then 131614 else 393758))))) else (if i.val < 1008 then (if i.val < 1000 then (if i.val < 996 then (if i.val < 994 then (if i.val < 993 then 164382 else 426526) else (if i.val < 995 then 266782 else 397854)) else (if i.val < 998 then (if i.val < 997 then 430622 else 2590) else (if i.val < 999 then 264734 else 133662))) else (if i.val < 1004 then (if i.val < 1002 then (if i.val < 1001 then 395806 else 166430) else (if i.val < 1003 then 428574 else 268830)) else (if i.val < 1006 then (if i.val < 1005 then 399902 else 432670) else (if i.val < 1007 then 1566 else 263710)))) else (if i.val < 1016 then (if i.val < 1012 then (if i.val < 1010 then (if i.val < 1009 then 132638 else 394782) else (if i.val < 1011 then 165406 else 427550)) else (if i.val < 1014 then (if i.val < 1013 then 267806 else 398878) else (if i.val < 1015 then 431646 else 3614))) else (if i.val < 1020 then (if i.val < 1018 then (if i.val < 1017 then 265758 else 134686) else (if i.val < 1019 then 396830 else 167454)) else (if i.val < 1022 then (if i.val < 1021 then 429598 else 269854) else (if i.val < 1023 then 400926 else 433694)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 8 of `rowValue` covering candidate indices `1024` to `1151`. -/
def rowValueChunk8 (i : Fin 1228) : Nat := (if i.val < 1088 then (if i.val < 1056 then (if i.val < 1040 then (if i.val < 1032 then (if i.val < 1028 then (if i.val < 1026 then (if i.val < 1025 then 798 else 262942) else (if i.val < 1027 then 131870 else 394014)) else (if i.val < 1030 then (if i.val < 1029 then 164638 else 426782) else (if i.val < 1031 then 267038 else 398110))) else (if i.val < 1036 then (if i.val < 1034 then (if i.val < 1033 then 430878 else 1950) else (if i.val < 1035 then 264094 else 133022)) else (if i.val < 1038 then (if i.val < 1037 then 395166 else 165790) else (if i.val < 1039 then 427934 else 268190)))) else (if i.val < 1048 then (if i.val < 1044 then (if i.val < 1042 then (if i.val < 1041 then 399262 else 432030) else (if i.val < 1043 then 606 else 262750)) else (if i.val < 1046 then (if i.val < 1045 then 131678 else 393822) else (if i.val < 1047 then 164446 else 426590))) else (if i.val < 1052 then (if i.val < 1050 then (if i.val < 1049 then 229982 else 266846) else (if i.val < 1051 then 397918 else 430686)) else (if i.val < 1054 then (if i.val < 1053 then 2654 else 264798) else (if i.val < 1055 then 133726 else 395870))))) else (if i.val < 1072 then (if i.val < 1064 then (if i.val < 1060 then (if i.val < 1058 then (if i.val < 1057 then 166494 else 428638) else (if i.val < 1059 then 232030 else 268894)) else (if i.val < 1062 then (if i.val < 1061 then 399966 else 432734) else (if i.val < 1063 then 1630 else 263774))) else (if i.val < 1068 then (if i.val < 1066 then (if i.val < 1065 then 132702 else 394846) else (if i.val < 1067 then 165470 else 427614)) else (if i.val < 1070 then (if i.val < 1069 then 231006 else 267870) else (if i.val < 1071 then 398942 else 431710)))) else (if i.val < 1080 then (if i.val < 1076 then (if i.val < 1074 then (if i.val < 1073 then 3678 else 265822) else (if i.val < 1075 then 134750 else 396894)) else (if i.val < 1078 then (if i.val < 1077 then 167518 else 429662) else (if i.val < 1079 then 233054 else 269918))) else (if i.val < 1084 then (if i.val < 1082 then (if i.val < 1081 then 400990 else 433758) else (if i.val < 1083 then 862 else 263006)) else (if i.val < 1086 then (if i.val < 1085 then 131934 else 394078) else (if i.val < 1087 then 164702 else 426846)))))) else (if i.val < 1120 then (if i.val < 1104 then (if i.val < 1096 then (if i.val < 1092 then (if i.val < 1090 then (if i.val < 1089 then 230238 else 267102) else (if i.val < 1091 then 398174 else 430942)) else (if i.val < 1094 then (if i.val < 1093 then 2014 else 264158) else (if i.val < 1095 then 133086 else 395230))) else (if i.val < 1100 then (if i.val < 1098 then (if i.val < 1097 then 165854 else 427998) else (if i.val < 1099 then 231390 else 268254)) else (if i.val < 1102 then (if i.val < 1101 then 399326 else 432094) else (if i.val < 1103 then 574 else 262718)))) else (if i.val < 1112 then (if i.val < 1108 then (if i.val < 1106 then (if i.val < 1105 then 131646 else 393790) else (if i.val < 1107 then 164414 else 426558)) else (if i.val < 1110 then (if i.val < 1109 then 266814 else 397886) else (if i.val < 1111 then 430654 else 2622))) else (if i.val < 1116 then (if i.val < 1114 then (if i.val < 1113 then 264766 else 133694) else (if i.val < 1115 then 395838 else 166462)) else (if i.val < 1118 then (if i.val < 1117 then 428606 else 268862) else (if i.val < 1119 then 399934 else 432702))))) else (if i.val < 1136 then (if i.val < 1128 then (if i.val < 1124 then (if i.val < 1122 then (if i.val < 1121 then 1598 else 263742) else (if i.val < 1123 then 132670 else 394814)) else (if i.val < 1126 then (if i.val < 1125 then 165438 else 427582) else (if i.val < 1127 then 267838 else 398910))) else (if i.val < 1132 then (if i.val < 1130 then (if i.val < 1129 then 431678 else 3646) else (if i.val < 1131 then 265790 else 134718)) else (if i.val < 1134 then (if i.val < 1133 then 396862 else 167486) else (if i.val < 1135 then 429630 else 269886)))) else (if i.val < 1144 then (if i.val < 1140 then (if i.val < 1138 then (if i.val < 1137 then 400958 else 433726) else (if i.val < 1139 then 830 else 262974)) else (if i.val < 1142 then (if i.val < 1141 then 131902 else 394046) else (if i.val < 1143 then 164670 else 426814))) else (if i.val < 1148 then (if i.val < 1146 then (if i.val < 1145 then 267070 else 398142) else (if i.val < 1147 then 430910 else 1982)) else (if i.val < 1150 then (if i.val < 1149 then 264126 else 133054) else (if i.val < 1151 then 395198 else 165822)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- Chunk 9 of `rowValue` covering candidate indices `1152` to `1227`. -/
def rowValueChunk9 (i : Fin 1228) : Nat := (if i.val < 1190 then (if i.val < 1171 then (if i.val < 1161 then (if i.val < 1156 then (if i.val < 1154 then (if i.val < 1153 then 427966 else 268222) else (if i.val < 1155 then 399294 else 432062)) else (if i.val < 1158 then (if i.val < 1157 then 638 else 262782) else (if i.val < 1159 then 131710 else (if i.val < 1160 then 393854 else 164478)))) else (if i.val < 1166 then (if i.val < 1163 then (if i.val < 1162 then 426622 else 230014) else (if i.val < 1164 then 266878 else (if i.val < 1165 then 397950 else 430718))) else (if i.val < 1168 then (if i.val < 1167 then 2686 else 264830) else (if i.val < 1169 then 133758 else (if i.val < 1170 then 395902 else 166526))))) else (if i.val < 1180 then (if i.val < 1175 then (if i.val < 1173 then (if i.val < 1172 then 428670 else 232062) else (if i.val < 1174 then 268926 else 399998)) else (if i.val < 1177 then (if i.val < 1176 then 432766 else 1662) else (if i.val < 1178 then 263806 else (if i.val < 1179 then 132734 else 394878)))) else (if i.val < 1185 then (if i.val < 1182 then (if i.val < 1181 then 165502 else 427646) else (if i.val < 1183 then 231038 else (if i.val < 1184 then 267902 else 398974))) else (if i.val < 1187 then (if i.val < 1186 then 431742 else 3710) else (if i.val < 1188 then 265854 else (if i.val < 1189 then 134782 else 396926)))))) else (if i.val < 1209 then (if i.val < 1199 then (if i.val < 1194 then (if i.val < 1192 then (if i.val < 1191 then 167550 else 429694) else (if i.val < 1193 then 233086 else 269950)) else (if i.val < 1196 then (if i.val < 1195 then 401022 else 433790) else (if i.val < 1197 then 894 else (if i.val < 1198 then 263038 else 131966)))) else (if i.val < 1204 then (if i.val < 1201 then (if i.val < 1200 then 394110 else 164734) else (if i.val < 1202 then 426878 else (if i.val < 1203 then 230270 else 267134))) else (if i.val < 1206 then (if i.val < 1205 then 398206 else 430974) else (if i.val < 1207 then 2046 else (if i.val < 1208 then 264190 else 133118))))) else (if i.val < 1218 then (if i.val < 1213 then (if i.val < 1211 then (if i.val < 1210 then 395262 else 165886) else (if i.val < 1212 then 428030 else 231422)) else (if i.val < 1215 then (if i.val < 1214 then 268286 else 399358) else (if i.val < 1216 then 432126 else (if i.val < 1217 then 2047 else 264191)))) else (if i.val < 1223 then (if i.val < 1220 then (if i.val < 1219 then 133119 else 395263) else (if i.val < 1221 then 165887 else (if i.val < 1222 then 428031 else 231423))) else (if i.val < 1225 then (if i.val < 1224 then 268287 else 399359) else (if i.val < 1226 then 432127 else (if i.val < 1227 then 415743 else 522239)))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The natural-number encoding of each candidate, with the first coordinate as bit zero. -/
def rowValue (i : Fin 1228) : Nat := (if i.val < 640 then (if i.val < 256 then (if i.val < 128 then rowValueChunk0 i else rowValueChunk1 i) else (if i.val < 384 then rowValueChunk2 i else (if i.val < 512 then rowValueChunk3 i else rowValueChunk4 i))) else (if i.val < 896 then (if i.val < 768 then rowValueChunk5 i else rowValueChunk6 i) else (if i.val < 1024 then rowValueChunk7 i else (if i.val < 1152 then rowValueChunk8 i else rowValueChunk9 i))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The finite table of candidate assignments to the projected study coordinates. -/
def candidates (i : Fin 1228) (j : Fin 19) : Bool := (rowValue i).testBit j.val
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The inclusion of the ordered study coordinates into the full Boolean theory. -/
def projection (i : Fin 19) : Fin 276 := (if i.val < 9 then (if i.val < 4 then (if i.val < 2 then (if i.val < 1 then ⟨49, of_decide_eq_true rfl⟩ else ⟨221, of_decide_eq_true rfl⟩) else (if i.val < 3 then ⟨1, of_decide_eq_true rfl⟩ else ⟨89, of_decide_eq_true rfl⟩)) else (if i.val < 6 then (if i.val < 5 then ⟨247, of_decide_eq_true rfl⟩ else ⟨17, of_decide_eq_true rfl⟩) else (if i.val < 7 then ⟨104, of_decide_eq_true rfl⟩ else (if i.val < 8 then ⟨3, of_decide_eq_true rfl⟩ else ⟨194, of_decide_eq_true rfl⟩)))) else (if i.val < 14 then (if i.val < 11 then (if i.val < 10 then ⟨253, of_decide_eq_true rfl⟩ else ⟨248, of_decide_eq_true rfl⟩) else (if i.val < 12 then ⟨84, of_decide_eq_true rfl⟩ else (if i.val < 13 then ⟨97, of_decide_eq_true rfl⟩ else ⟨238, of_decide_eq_true rfl⟩))) else (if i.val < 16 then (if i.val < 15 then ⟨75, of_decide_eq_true rfl⟩ else ⟨120, of_decide_eq_true rfl⟩) else (if i.val < 17 then ⟨4, of_decide_eq_true rfl⟩ else (if i.val < 18 then ⟨95, of_decide_eq_true rfl⟩ else ⟨119, of_decide_eq_true rfl⟩)))))
end
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The clauses of the encoded Boolean theory, indexed in certificate order. -/
@[expose]
noncomputable def clauses (i : Fin 1498) : List (Literal 276) := (if i.val < 749 then (if i.val < 374 then (if i.val < 187 then (if i.val < 93 then (if i.val < 46 then (if i.val < 23 then (if i.val < 11 then (if i.val < 5 then (if i.val < 2 then (if i.val < 1 then [(⟨0, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, true)] else [(⟨3, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)]) else (if i.val < 3 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true)] else (if i.val < 4 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, true)] else [(⟨3, of_decide_eq_true rfl⟩, false), (⟨248, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 8 then (if i.val < 6 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨253, of_decide_eq_true rfl⟩, true)] else (if i.val < 7 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)])) else (if i.val < 9 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] else (if i.val < 10 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)] else [(⟨5, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 17 then (if i.val < 14 then (if i.val < 12 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)] else (if i.val < 13 then [(⟨6, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨6, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, true)])) else (if i.val < 15 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else (if i.val < 16 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else [(⟨7, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 20 then (if i.val < 18 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else (if i.val < 19 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else [(⟨7, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, true)])) else (if i.val < 21 then [(⟨241, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, true)] else (if i.val < 22 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 34 then (if i.val < 28 then (if i.val < 25 then (if i.val < 24 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)]) else (if i.val < 26 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else (if i.val < 27 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 31 then (if i.val < 29 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)] else (if i.val < 30 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨205, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true), (⟨85, of_decide_eq_true rfl⟩, true)])) else (if i.val < 32 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)] else (if i.val < 33 then [(⟨9, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)] else [(⟨10, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 40 then (if i.val < 37 then (if i.val < 35 then [(⟨11, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)] else (if i.val < 36 then [(⟨12, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)])) else (if i.val < 38 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else (if i.val < 39 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 43 then (if i.val < 41 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else (if i.val < 42 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)])) else (if i.val < 44 then [(⟨15, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, true)] else (if i.val < 45 then [(⟨15, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] else [(⟨15, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 69 then (if i.val < 57 then (if i.val < 51 then (if i.val < 48 then (if i.val < 47 then [(⟨15, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)]) else (if i.val < 49 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else (if i.val < 50 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨16, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 54 then (if i.val < 52 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] else (if i.val < 53 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)] else [(⟨16, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)])) else (if i.val < 55 then [(⟨18, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)] else (if i.val < 56 then [(⟨19, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, false)] else [(⟨29, of_decide_eq_true rfl⟩, false), (⟨31, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 63 then (if i.val < 60 then (if i.val < 58 then [(⟨20, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else (if i.val < 59 then [(⟨20, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨21, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)])) else (if i.val < 61 then [(⟨242, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, false)] else (if i.val < 62 then [(⟨21, of_decide_eq_true rfl⟩, false), (⟨202, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, false)] else [(⟨21, of_decide_eq_true rfl⟩, false), (⟨202, of_decide_eq_true rfl⟩, true), (⟨238, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 66 then (if i.val < 64 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] else (if i.val < 65 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)] else [(⟨23, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)])) else (if i.val < 67 then [(⟨23, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)] else (if i.val < 68 then [(⟨23, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)] else [(⟨23, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 81 then (if i.val < 75 then (if i.val < 72 then (if i.val < 70 then [(⟨23, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] else (if i.val < 71 then [(⟨23, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true), (⟨200, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨23, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true), (⟨200, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)])) else (if i.val < 73 then [(⟨23, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true), (⟨44, of_decide_eq_true rfl⟩, true)] else (if i.val < 74 then [(⟨23, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨23, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 78 then (if i.val < 76 then [(⟨23, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] else (if i.val < 77 then [(⟨243, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, false), (⟨189, of_decide_eq_true rfl⟩, true)] else [(⟨23, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, true)])) else (if i.val < 79 then [(⟨23, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] else (if i.val < 80 then [(⟨23, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨249, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 87 then (if i.val < 84 then (if i.val < 82 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)] else (if i.val < 83 then [(⟨25, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else [(⟨25, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)])) else (if i.val < 85 then [(⟨25, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else (if i.val < 86 then [(⟨25, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)] else [(⟨27, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 90 then (if i.val < 88 then [(⟨27, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false)] else (if i.val < 89 then [(⟨29, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true)] else [(⟨29, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true), (⟨30, of_decide_eq_true rfl⟩, true)])) else (if i.val < 91 then [(⟨30, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true)] else (if i.val < 92 then [(⟨30, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨30, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false)]))))))) else (if i.val < 140 then (if i.val < 116 then (if i.val < 104 then (if i.val < 98 then (if i.val < 95 then (if i.val < 94 then [(⟨32, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true)] else [(⟨32, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)]) else (if i.val < 96 then [(⟨54, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] else (if i.val < 97 then [(⟨33, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] else [(⟨33, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨236, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 101 then (if i.val < 99 then [(⟨33, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else (if i.val < 100 then [(⟨34, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)] else [(⟨34, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)])) else (if i.val < 102 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false)] else (if i.val < 103 then [(⟨36, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 110 then (if i.val < 107 then (if i.val < 105 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)] else (if i.val < 106 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, true)])) else (if i.val < 108 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)] else (if i.val < 109 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 113 then (if i.val < 111 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, true)] else (if i.val < 112 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)])) else (if i.val < 114 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)] else (if i.val < 115 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨157, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 128 then (if i.val < 122 then (if i.val < 119 then (if i.val < 117 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else (if i.val < 118 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)])) else (if i.val < 120 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, true)] else (if i.val < 121 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 125 then (if i.val < 123 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, false)] else (if i.val < 124 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨249, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)])) else (if i.val < 126 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)] else (if i.val < 127 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨249, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 134 then (if i.val < 131 then (if i.val < 129 then [(⟨38, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)] else (if i.val < 130 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨189, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)])) else (if i.val < 132 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, false)] else (if i.val < 133 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 137 then (if i.val < 135 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true), (⟨270, of_decide_eq_true rfl⟩, true)] else (if i.val < 136 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)])) else (if i.val < 138 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else (if i.val < 139 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 163 then (if i.val < 151 then (if i.val < 145 then (if i.val < 142 then (if i.val < 141 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, false)]) else (if i.val < 143 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else (if i.val < 144 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 148 then (if i.val < 146 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else (if i.val < 147 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)])) else (if i.val < 149 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨193, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else (if i.val < 150 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 157 then (if i.val < 154 then (if i.val < 152 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else (if i.val < 153 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, false)])) else (if i.val < 155 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)] else (if i.val < 156 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true), (⟨54, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, false)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 160 then (if i.val < 158 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true), (⟨198, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else (if i.val < 159 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else [(⟨41, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)])) else (if i.val < 161 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else (if i.val < 162 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 175 then (if i.val < 169 then (if i.val < 166 then (if i.val < 164 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true)] else (if i.val < 165 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)])) else (if i.val < 167 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else (if i.val < 168 then [(⟨44, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 172 then (if i.val < 170 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else (if i.val < 171 then [(⟨44, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] else [(⟨44, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)])) else (if i.val < 173 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] else (if i.val < 174 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 181 then (if i.val < 178 then (if i.val < 176 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)] else (if i.val < 177 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])) else (if i.val < 179 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, true)] else (if i.val < 180 then [(⟨44, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 184 then (if i.val < 182 then [(⟨170, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, true)] else (if i.val < 183 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)] else [(⟨209, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, false), (⟨186, of_decide_eq_true rfl⟩, true)])) else (if i.val < 185 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, true)] else (if i.val < 186 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 280 then (if i.val < 233 then (if i.val < 210 then (if i.val < 198 then (if i.val < 192 then (if i.val < 189 then (if i.val < 188 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] else [(⟨46, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)]) else (if i.val < 190 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, false)] else (if i.val < 191 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] else [(⟨46, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 195 then (if i.val < 193 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)] else (if i.val < 194 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else [(⟨46, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)])) else (if i.val < 196 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else (if i.val < 197 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)] else [(⟨46, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 204 then (if i.val < 201 then (if i.val < 199 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, true)] else (if i.val < 200 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] else [(⟨46, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true), (⟨138, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)])) else (if i.val < 202 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)] else (if i.val < 203 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨46, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 207 then (if i.val < 205 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)] else (if i.val < 206 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)] else [(⟨46, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)])) else (if i.val < 208 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, true)] else (if i.val < 209 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, false)] else [(⟨46, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, false)]))))) else (if i.val < 221 then (if i.val < 215 then (if i.val < 212 then (if i.val < 211 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] else [(⟨46, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)]) else (if i.val < 213 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] else (if i.val < 214 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨189, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, true), (⟨238, of_decide_eq_true rfl⟩, true)] else [(⟨46, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 218 then (if i.val < 216 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] else (if i.val < 217 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)] else [(⟨47, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false)])) else (if i.val < 219 then [(⟨47, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false)] else (if i.val < 220 then [(⟨47, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, false)] else [(⟨47, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 227 then (if i.val < 224 then (if i.val < 222 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else (if i.val < 223 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)])) else (if i.val < 225 then [(⟨49, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true)] else (if i.val < 226 then [(⟨49, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else [(⟨49, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 230 then (if i.val < 228 then [(⟨49, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, true)] else (if i.val < 229 then [(⟨49, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, true)] else [(⟨49, of_decide_eq_true rfl⟩, false), (⟨264, of_decide_eq_true rfl⟩, true)])) else (if i.val < 231 then [(⟨49, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] else (if i.val < 232 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)] else [(⟨51, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 256 then (if i.val < 244 then (if i.val < 238 then (if i.val < 235 then (if i.val < 234 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else [(⟨51, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)]) else (if i.val < 236 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)] else (if i.val < 237 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)] else [(⟨51, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 241 then (if i.val < 239 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else (if i.val < 240 then [(⟨52, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] else [(⟨52, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, true)])) else (if i.val < 242 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] else (if i.val < 243 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else [(⟨64, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 250 then (if i.val < 247 then (if i.val < 245 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else (if i.val < 246 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)] else [(⟨53, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)])) else (if i.val < 248 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)] else (if i.val < 249 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)] else [(⟨64, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 253 then (if i.val < 251 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)] else (if i.val < 252 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else [(⟨203, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)])) else (if i.val < 254 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else (if i.val < 255 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else [(⟨64, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 268 then (if i.val < 262 then (if i.val < 259 then (if i.val < 257 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)] else (if i.val < 258 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else [(⟨64, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨236, of_decide_eq_true rfl⟩, true)])) else (if i.val < 260 then [(⟨58, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else (if i.val < 261 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else [(⟨64, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 265 then (if i.val < 263 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else (if i.val < 264 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] else [(⟨64, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)])) else (if i.val < 266 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else (if i.val < 267 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] else [(⟨64, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 274 then (if i.val < 271 then (if i.val < 269 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨162, of_decide_eq_true rfl⟩, true)] else (if i.val < 270 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)] else [(⟨64, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)])) else (if i.val < 272 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true), (⟨66, of_decide_eq_true rfl⟩, true)] else (if i.val < 273 then [(⟨59, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] else [(⟨59, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 277 then (if i.val < 275 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else (if i.val < 276 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)] else [(⟨60, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)])) else (if i.val < 278 then [(⟨60, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else (if i.val < 279 then [(⟨60, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)] else [(⟨64, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true), (⟨54, of_decide_eq_true rfl⟩, false)]))))))) else (if i.val < 327 then (if i.val < 303 then (if i.val < 291 then (if i.val < 285 then (if i.val < 282 then (if i.val < 281 then [(⟨61, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)] else [(⟨64, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)]) else (if i.val < 283 then [(⟨62, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else (if i.val < 284 then [(⟨62, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨64, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 288 then (if i.val < 286 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)] else (if i.val < 287 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, true)] else [(⟨64, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)])) else (if i.val < 289 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, true)] else (if i.val < 290 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨202, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨64, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 297 then (if i.val < 294 then (if i.val < 292 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else (if i.val < 293 then [(⟨65, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else [(⟨65, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)])) else (if i.val < 295 then [(⟨65, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] else (if i.val < 296 then [(⟨65, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] else [(⟨65, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 300 then (if i.val < 298 then [(⟨65, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else (if i.val < 299 then [(⟨65, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else [(⟨65, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)])) else (if i.val < 301 then [(⟨65, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else (if i.val < 302 then [(⟨65, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] else [(⟨65, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 315 then (if i.val < 309 then (if i.val < 306 then (if i.val < 304 then [(⟨66, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else (if i.val < 305 then [(⟨66, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, false)] else [(⟨68, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)])) else (if i.val < 307 then [(⟨68, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true)] else (if i.val < 308 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 312 then (if i.val < 310 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else (if i.val < 311 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, false)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true), (⟨84, of_decide_eq_true rfl⟩, true)])) else (if i.val < 313 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, true)] else (if i.val < 314 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true), (⟨221, of_decide_eq_true rfl⟩, false)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 321 then (if i.val < 318 then (if i.val < 316 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨247, of_decide_eq_true rfl⟩, true)] else (if i.val < 317 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true), (⟨238, of_decide_eq_true rfl⟩, true), (⟨97, of_decide_eq_true rfl⟩, false)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨253, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true), (⟨49, of_decide_eq_true rfl⟩, true)])) else (if i.val < 319 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else (if i.val < 320 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨248, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 324 then (if i.val < 322 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true)] else (if i.val < 323 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)])) else (if i.val < 325 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)] else (if i.val < 326 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 350 then (if i.val < 338 then (if i.val < 332 then (if i.val < 329 then (if i.val < 328 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true), (⟨198, of_decide_eq_true rfl⟩, false)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, true)]) else (if i.val < 330 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)] else (if i.val < 331 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true), (⟨97, of_decide_eq_true rfl⟩, false)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 335 then (if i.val < 333 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else (if i.val < 334 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)])) else (if i.val < 336 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else (if i.val < 337 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true), (⟨92, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 344 then (if i.val < 341 then (if i.val < 339 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨248, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true), (⟨247, of_decide_eq_true rfl⟩, true)] else (if i.val < 340 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨253, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true), (⟨221, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨248, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true), (⟨253, of_decide_eq_true rfl⟩, true)])) else (if i.val < 342 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨247, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true), (⟨221, of_decide_eq_true rfl⟩, true)] else (if i.val < 343 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨72, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 347 then (if i.val < 345 then [(⟨73, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else (if i.val < 346 then [(⟨73, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, true)] else [(⟨74, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])) else (if i.val < 348 then [(⟨75, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)] else (if i.val < 349 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨76, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 362 then (if i.val < 356 then (if i.val < 353 then (if i.val < 351 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else (if i.val < 352 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] else [(⟨76, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)])) else (if i.val < 354 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else (if i.val < 355 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨76, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 359 then (if i.val < 357 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else (if i.val < 358 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨76, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)])) else (if i.val < 360 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)] else (if i.val < 361 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] else [(⟨76, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 368 then (if i.val < 365 then (if i.val < 363 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 364 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else [(⟨76, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)])) else (if i.val < 366 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)] else (if i.val < 367 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨76, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 371 then (if i.val < 369 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else (if i.val < 370 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, true)] else [(⟨76, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)])) else (if i.val < 372 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, true)] else (if i.val < 373 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else [(⟨76, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)]))))))))) else (if i.val < 561 then (if i.val < 467 then (if i.val < 420 then (if i.val < 397 then (if i.val < 385 then (if i.val < 379 then (if i.val < 376 then (if i.val < 375 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else [(⟨76, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, true)]) else (if i.val < 377 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else (if i.val < 378 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)] else [(⟨76, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 382 then (if i.val < 380 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, false)] else (if i.val < 381 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨249, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨76, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)])) else (if i.val < 383 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else (if i.val < 384 then [(⟨109, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, true)] else [(⟨109, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 391 then (if i.val < 388 then (if i.val < 386 then [(⟨109, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else (if i.val < 387 then [(⟨109, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, true)] else [(⟨109, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)])) else (if i.val < 389 then [(⟨109, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true), (⟨122, of_decide_eq_true rfl⟩, true)] else (if i.val < 390 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, false)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 394 then (if i.val < 392 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true), (⟨8, of_decide_eq_true rfl⟩, true)] else (if i.val < 393 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)] else [(⟨78, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)])) else (if i.val < 395 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)] else (if i.val < 396 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else [(⟨78, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 408 then (if i.val < 402 then (if i.val < 399 then (if i.val < 398 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else [(⟨78, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true), (⟨113, of_decide_eq_true rfl⟩, true)]) else (if i.val < 400 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true), (⟨47, of_decide_eq_true rfl⟩, true)] else (if i.val < 401 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨193, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)] else [(⟨78, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 405 then (if i.val < 403 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)] else (if i.val < 404 then [(⟨79, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)] else [(⟨79, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, true)])) else (if i.val < 406 then [(⟨80, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)] else (if i.val < 407 then [(⟨80, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else [(⟨81, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, true), (⟨54, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 414 then (if i.val < 411 then (if i.val < 409 then [(⟨81, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, true)] else (if i.val < 410 then [(⟨81, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, true), (⟨138, of_decide_eq_true rfl⟩, true)] else [(⟨81, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, true), (⟨140, of_decide_eq_true rfl⟩, true)])) else (if i.val < 412 then [(⟨81, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, true), (⟨141, of_decide_eq_true rfl⟩, true)] else (if i.val < 413 then [(⟨81, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, true), (⟨40, of_decide_eq_true rfl⟩, false)] else [(⟨81, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 417 then (if i.val < 415 then [(⟨81, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else (if i.val < 416 then [(⟨81, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else [(⟨81, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)])) else (if i.val < 418 then [(⟨81, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else (if i.val < 419 then [(⟨81, of_decide_eq_true rfl⟩, false), (⟨189, of_decide_eq_true rfl⟩, true), (⟨198, of_decide_eq_true rfl⟩, false)] else [(⟨81, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 443 then (if i.val < 431 then (if i.val < 425 then (if i.val < 422 then (if i.val < 421 then [(⟨81, of_decide_eq_true rfl⟩, false), (⟨189, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)] else [(⟨81, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, true)]) else (if i.val < 423 then [(⟨81, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)] else (if i.val < 424 then [(⟨82, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨82, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 428 then (if i.val < 426 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] else (if i.val < 427 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)] else [(⟨85, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)])) else (if i.val < 429 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else (if i.val < 430 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)] else [(⟨85, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 437 then (if i.val < 434 then (if i.val < 432 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)] else (if i.val < 433 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, true)] else [(⟨86, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true), (⟨47, of_decide_eq_true rfl⟩, true)])) else (if i.val < 435 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false)] else (if i.val < 436 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨87, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 440 then (if i.val < 438 then [(⟨88, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)] else (if i.val < 439 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)])) else (if i.val < 441 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else (if i.val < 442 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨249, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 455 then (if i.val < 449 then (if i.val < 446 then (if i.val < 444 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else (if i.val < 445 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨91, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)])) else (if i.val < 447 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else (if i.val < 448 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨91, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 452 then (if i.val < 450 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)] else (if i.val < 451 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else [(⟨91, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, true)])) else (if i.val < 453 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else (if i.val < 454 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)] else [(⟨91, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 461 then (if i.val < 458 then (if i.val < 456 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)] else (if i.val < 457 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false)] else [(⟨91, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)])) else (if i.val < 459 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else (if i.val < 460 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else [(⟨91, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 464 then (if i.val < 462 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else (if i.val < 463 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)] else [(⟨91, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)])) else (if i.val < 465 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else (if i.val < 466 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)] else [(⟨91, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 514 then (if i.val < 490 then (if i.val < 478 then (if i.val < 472 then (if i.val < 469 then (if i.val < 468 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true)] else [(⟨94, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, true)]) else (if i.val < 470 then [(⟨94, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)] else (if i.val < 471 then [(⟨94, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else [(⟨94, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 475 then (if i.val < 473 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else (if i.val < 474 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else [(⟨96, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)])) else (if i.val < 476 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else (if i.val < 477 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)] else [(⟨96, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 484 then (if i.val < 481 then (if i.val < 479 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)] else (if i.val < 480 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else [(⟨241, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)])) else (if i.val < 482 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, false)] else (if i.val < 483 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 487 then (if i.val < 485 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else (if i.val < 486 then [(⟨98, of_decide_eq_true rfl⟩, false), (⟨193, of_decide_eq_true rfl⟩, true)] else [(⟨98, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)])) else (if i.val < 488 then [(⟨99, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 489 then [(⟨99, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 502 then (if i.val < 496 then (if i.val < 493 then (if i.val < 491 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] else (if i.val < 492 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)])) else (if i.val < 494 then [(⟨102, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else (if i.val < 495 then [(⟨103, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨189, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 499 then (if i.val < 497 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)] else (if i.val < 498 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)])) else (if i.val < 500 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else (if i.val < 501 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true), (⟨121, of_decide_eq_true rfl⟩, true)] else [(⟨108, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 508 then (if i.val < 505 then (if i.val < 503 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)] else (if i.val < 504 then [(⟨109, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else [(⟨110, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)])) else (if i.val < 506 then [(⟨110, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else (if i.val < 507 then [(⟨110, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] else [(⟨110, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 511 then (if i.val < 509 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)] else (if i.val < 510 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)])) else (if i.val < 512 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else (if i.val < 513 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 537 then (if i.val < 525 then (if i.val < 519 then (if i.val < 516 then (if i.val < 515 then [(⟨112, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, false)] else [(⟨243, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)]) else (if i.val < 517 then [(⟨243, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else (if i.val < 518 then [(⟨114, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 522 then (if i.val < 520 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else (if i.val < 521 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)])) else (if i.val < 523 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)] else (if i.val < 524 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨115, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 531 then (if i.val < 528 then (if i.val < 526 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)] else (if i.val < 527 then [(⟨116, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else [(⟨116, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)])) else (if i.val < 529 then [(⟨116, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] else (if i.val < 530 then [(⟨116, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)] else [(⟨116, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 534 then (if i.val < 532 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, true)] else (if i.val < 533 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)] else [(⟨117, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)])) else (if i.val < 535 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)] else (if i.val < 536 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] else [(⟨118, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 549 then (if i.val < 543 then (if i.val < 540 then (if i.val < 538 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)] else (if i.val < 539 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, true)] else [(⟨243, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨189, of_decide_eq_true rfl⟩, true), (⟨141, of_decide_eq_true rfl⟩, true)])) else (if i.val < 541 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else (if i.val < 542 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨120, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 546 then (if i.val < 544 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] else (if i.val < 545 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else [(⟨120, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)])) else (if i.val < 547 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, true)] else (if i.val < 548 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true), (⟨171, of_decide_eq_true rfl⟩, true)] else [(⟨120, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 555 then (if i.val < 552 then (if i.val < 550 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else (if i.val < 551 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)] else [(⟨243, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, false)])) else (if i.val < 553 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else (if i.val < 554 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨121, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 558 then (if i.val < 556 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] else (if i.val < 557 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] else [(⟨121, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)])) else (if i.val < 559 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, true)] else (if i.val < 560 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)] else [(⟨121, of_decide_eq_true rfl⟩, false), (⟨157, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 655 then (if i.val < 608 then (if i.val < 584 then (if i.val < 572 then (if i.val < 566 then (if i.val < 563 then (if i.val < 562 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)] else [(⟨121, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)]) else (if i.val < 564 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else (if i.val < 565 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] else [(⟨121, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 569 then (if i.val < 567 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)] else (if i.val < 568 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)] else [(⟨122, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)])) else (if i.val < 570 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, true)] else (if i.val < 571 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)] else [(⟨122, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 578 then (if i.val < 575 then (if i.val < 573 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)] else (if i.val < 574 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, true)] else [(⟨122, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, true)])) else (if i.val < 576 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else (if i.val < 577 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)] else [(⟨122, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 581 then (if i.val < 579 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else (if i.val < 580 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else [(⟨122, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)])) else (if i.val < 582 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)] else (if i.val < 583 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨122, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, false)]))))) else (if i.val < 596 then (if i.val < 590 then (if i.val < 587 then (if i.val < 585 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true), (⟨105, of_decide_eq_true rfl⟩, false)] else (if i.val < 586 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, true)] else [(⟨122, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)])) else (if i.val < 588 then [(⟨91, of_decide_eq_true rfl⟩, true), (⟨18, of_decide_eq_true rfl⟩, true)] else (if i.val < 589 then [(⟨112, of_decide_eq_true rfl⟩, false), (⟨202, of_decide_eq_true rfl⟩, true)] else [(⟨209, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 593 then (if i.val < 591 then [(⟨209, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, false)] else (if i.val < 592 then [(⟨124, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)] else [(⟨125, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)])) else (if i.val < 594 then [(⟨125, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else (if i.val < 595 then [(⟨125, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 602 then (if i.val < 599 then (if i.val < 597 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else (if i.val < 598 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨127, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)])) else (if i.val < 600 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else (if i.val < 601 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 605 then (if i.val < 603 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)] else (if i.val < 604 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨236, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)])) else (if i.val < 606 then [(⟨130, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, true)] else (if i.val < 607 then [(⟨131, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨131, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 631 then (if i.val < 619 then (if i.val < 613 then (if i.val < 610 then (if i.val < 609 then [(⟨132, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)] else [(⟨133, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)]) else (if i.val < 611 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] else (if i.val < 612 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, true)] else [(⟨133, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 616 then (if i.val < 614 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)] else (if i.val < 615 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, true)])) else (if i.val < 617 then [(⟨140, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true), (⟨272, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true), (⟨54, of_decide_eq_true rfl⟩, true)] else (if i.val < 618 then [(⟨140, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true), (⟨272, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, true)] else [(⟨140, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true), (⟨272, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true), (⟨198, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 625 then (if i.val < 622 then (if i.val < 620 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else (if i.val < 621 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨205, of_decide_eq_true rfl⟩, true)] else [(⟨136, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)])) else (if i.val < 623 then [(⟨137, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else (if i.val < 624 then [(⟨137, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)] else [(⟨137, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 628 then (if i.val < 626 then [(⟨137, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else (if i.val < 627 then [(⟨137, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)] else [(⟨137, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)])) else (if i.val < 629 then [(⟨166, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)] else (if i.val < 630 then [(⟨137, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] else [(⟨137, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 643 then (if i.val < 637 then (if i.val < 634 then (if i.val < 632 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else (if i.val < 633 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] else [(⟨138, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)])) else (if i.val < 635 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else (if i.val < 636 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else [(⟨138, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 640 then (if i.val < 638 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)] else (if i.val < 639 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else [(⟨138, of_decide_eq_true rfl⟩, false), (⟨193, of_decide_eq_true rfl⟩, true)])) else (if i.val < 641 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else (if i.val < 642 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨138, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 649 then (if i.val < 646 then (if i.val < 644 then [(⟨139, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else (if i.val < 645 then [(⟨139, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else [(⟨139, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)])) else (if i.val < 647 then [(⟨139, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)] else (if i.val < 648 then [(⟨140, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨140, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 652 then (if i.val < 650 then [(⟨140, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else (if i.val < 651 then [(⟨140, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨189, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, true)] else [(⟨140, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)])) else (if i.val < 653 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else (if i.val < 654 then [(⟨141, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true), (⟨120, of_decide_eq_true rfl⟩, true)] else [(⟨141, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 702 then (if i.val < 678 then (if i.val < 666 then (if i.val < 660 then (if i.val < 657 then (if i.val < 656 then [(⟨141, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, true)] else [(⟨141, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)]) else (if i.val < 658 then [(⟨141, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else (if i.val < 659 then [(⟨141, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨141, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 663 then (if i.val < 661 then [(⟨141, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, true)] else (if i.val < 662 then [(⟨142, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else [(⟨142, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, true)])) else (if i.val < 664 then [(⟨142, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] else (if i.val < 665 then [(⟨143, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨143, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 672 then (if i.val < 669 then (if i.val < 667 then [(⟨143, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else (if i.val < 668 then [(⟨143, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else [(⟨144, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)])) else (if i.val < 670 then [(⟨144, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)] else (if i.val < 671 then [(⟨145, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨146, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 675 then (if i.val < 673 then [(⟨147, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else (if i.val < 674 then [(⟨147, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)] else [(⟨147, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)])) else (if i.val < 676 then [(⟨148, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)] else (if i.val < 677 then [(⟨149, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)] else [(⟨149, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 690 then (if i.val < 684 then (if i.val < 681 then (if i.val < 679 then [(⟨150, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else (if i.val < 680 then [(⟨150, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] else [(⟨150, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)])) else (if i.val < 682 then [(⟨151, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)] else (if i.val < 683 then [(⟨151, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨244, of_decide_eq_true rfl⟩, true)] else [(⟨152, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 687 then (if i.val < 685 then [(⟨152, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, true)] else (if i.val < 686 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] else [(⟨154, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)])) else (if i.val < 688 then [(⟨155, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)] else (if i.val < 689 then [(⟨155, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 696 then (if i.val < 693 then (if i.val < 691 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)] else (if i.val < 692 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨157, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)])) else (if i.val < 694 then [(⟨158, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else (if i.val < 695 then [(⟨158, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else [(⟨159, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 699 then (if i.val < 697 then [(⟨160, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, true)] else (if i.val < 698 then [(⟨160, of_decide_eq_true rfl⟩, false), (⟨226, of_decide_eq_true rfl⟩, true)] else [(⟨161, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)])) else (if i.val < 700 then [(⟨161, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)] else (if i.val < 701 then [(⟨162, of_decide_eq_true rfl⟩, false), (⟨161, of_decide_eq_true rfl⟩, true)] else [(⟨162, of_decide_eq_true rfl⟩, false), (⟨228, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 725 then (if i.val < 713 then (if i.val < 707 then (if i.val < 704 then (if i.val < 703 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else [(⟨163, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)]) else (if i.val < 705 then [(⟨165, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else (if i.val < 706 then [(⟨165, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true)] else [(⟨165, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 710 then (if i.val < 708 then [(⟨165, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, true)] else (if i.val < 709 then [(⟨166, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else [(⟨166, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)])) else (if i.val < 711 then [(⟨166, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)] else (if i.val < 712 then [(⟨166, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨166, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 719 then (if i.val < 716 then (if i.val < 714 then [(⟨166, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, true)] else (if i.val < 715 then [(⟨166, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, true)] else [(⟨166, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)])) else (if i.val < 717 then [(⟨166, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, true)] else (if i.val < 718 then [(⟨166, of_decide_eq_true rfl⟩, false), (⟨236, of_decide_eq_true rfl⟩, true)] else [(⟨166, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 722 then (if i.val < 720 then [(⟨166, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else (if i.val < 721 then [(⟨166, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨167, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)])) else (if i.val < 723 then [(⟨167, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, true)] else (if i.val < 724 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, false)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, false)]))))) else (if i.val < 737 then (if i.val < 731 then (if i.val < 728 then (if i.val < 726 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else (if i.val < 727 then [(⟨168, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨241, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)])) else (if i.val < 729 then [(⟨168, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] else (if i.val < 730 then [(⟨168, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨168, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 734 then (if i.val < 732 then [(⟨168, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)] else (if i.val < 733 then [(⟨168, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨241, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)])) else (if i.val < 735 then [(⟨168, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else (if i.val < 736 then [(⟨168, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨168, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 743 then (if i.val < 740 then (if i.val < 738 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, false)] else (if i.val < 739 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, false)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, false)])) else (if i.val < 741 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, false)] else (if i.val < 742 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, false)] else [(⟨251, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 746 then (if i.val < 744 then [(⟨259, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true), (⟨221, of_decide_eq_true rfl⟩, true)] else (if i.val < 745 then [(⟨202, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)] else [(⟨170, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)])) else (if i.val < 747 then [(⟨170, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else (if i.val < 748 then [(⟨170, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)] else [(⟨170, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)])))))))))) else (if i.val < 1123 then (if i.val < 936 then (if i.val < 842 then (if i.val < 795 then (if i.val < 772 then (if i.val < 760 then (if i.val < 754 then (if i.val < 751 then (if i.val < 750 then [(⟨169, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] else [(⟨169, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)]) else (if i.val < 752 then [(⟨170, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)] else (if i.val < 753 then [(⟨170, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else [(⟨170, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 757 then (if i.val < 755 then [(⟨170, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] else (if i.val < 756 then [(⟨170, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨170, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨213, of_decide_eq_true rfl⟩, true)])) else (if i.val < 758 then [(⟨170, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] else (if i.val < 759 then [(⟨170, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨170, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 766 then (if i.val < 763 then (if i.val < 761 then [(⟨170, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else (if i.val < 762 then [(⟨113, of_decide_eq_true rfl⟩, true), (⟨10, of_decide_eq_true rfl⟩, true)] else [(⟨242, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true), (⟨212, of_decide_eq_true rfl⟩, true)])) else (if i.val < 764 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true), (⟨138, of_decide_eq_true rfl⟩, true)] else (if i.val < 765 then [(⟨209, of_decide_eq_true rfl⟩, true), (⟨54, of_decide_eq_true rfl⟩, true)] else [(⟨242, of_decide_eq_true rfl⟩, true), (⟨23, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true), (⟨44, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 769 then (if i.val < 767 then [(⟨242, of_decide_eq_true rfl⟩, true), (⟨23, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true), (⟨91, of_decide_eq_true rfl⟩, true)] else (if i.val < 768 then [(⟨242, of_decide_eq_true rfl⟩, true), (⟨23, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true), (⟨141, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)] else [(⟨242, of_decide_eq_true rfl⟩, true), (⟨23, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true), (⟨141, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)])) else (if i.val < 770 then [(⟨242, of_decide_eq_true rfl⟩, true), (⟨23, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true), (⟨183, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)] else (if i.val < 771 then [(⟨242, of_decide_eq_true rfl⟩, true), (⟨23, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true), (⟨183, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨209, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, false), (⟨189, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 783 then (if i.val < 777 then (if i.val < 774 then (if i.val < 773 then [(⟨172, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)] else [(⟨174, of_decide_eq_true rfl⟩, false), (⟨173, of_decide_eq_true rfl⟩, true)]) else (if i.val < 775 then [(⟨175, of_decide_eq_true rfl⟩, false), (⟨174, of_decide_eq_true rfl⟩, true)] else (if i.val < 776 then [(⟨177, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨177, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 780 then (if i.val < 778 then [(⟨177, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] else (if i.val < 779 then [(⟨177, of_decide_eq_true rfl⟩, false), (⟨249, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)] else [(⟨272, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)])) else (if i.val < 781 then [(⟨178, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, true)] else (if i.val < 782 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)] else [(⟨179, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 789 then (if i.val < 786 then (if i.val < 784 then [(⟨179, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else (if i.val < 785 then [(⟨179, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨179, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)])) else (if i.val < 787 then [(⟨179, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, true)] else (if i.val < 788 then [(⟨179, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else [(⟨179, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 792 then (if i.val < 790 then [(⟨179, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] else (if i.val < 791 then [(⟨179, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)] else [(⟨179, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)])) else (if i.val < 793 then [(⟨179, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)] else (if i.val < 794 then [(⟨179, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else [(⟨179, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 818 then (if i.val < 806 then (if i.val < 800 then (if i.val < 797 then (if i.val < 796 then [(⟨180, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true)] else [(⟨181, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)]) else (if i.val < 798 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else (if i.val < 799 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨181, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 803 then (if i.val < 801 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)] else (if i.val < 802 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] else [(⟨181, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)])) else (if i.val < 804 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] else (if i.val < 805 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)] else [(⟨181, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 812 then (if i.val < 809 then (if i.val < 807 then [(⟨182, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else (if i.val < 808 then [(⟨182, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, true)] else [(⟨183, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨247, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, false)])) else (if i.val < 810 then [(⟨183, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else (if i.val < 811 then [(⟨183, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)] else [(⟨183, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 815 then (if i.val < 813 then [(⟨183, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] else (if i.val < 814 then [(⟨183, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨255, of_decide_eq_true rfl⟩, true)] else [(⟨183, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true), (⟨255, of_decide_eq_true rfl⟩, true)])) else (if i.val < 816 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)] else (if i.val < 817 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨185, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 830 then (if i.val < 824 then (if i.val < 821 then (if i.val < 819 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)] else (if i.val < 820 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, true)])) else (if i.val < 822 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)] else (if i.val < 823 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else [(⟨42, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 827 then (if i.val < 825 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, false), (⟨189, of_decide_eq_true rfl⟩, true)] else (if i.val < 826 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)] else [(⟨186, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)])) else (if i.val < 828 then [(⟨186, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)] else (if i.val < 829 then [(⟨42, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true), (⟨97, of_decide_eq_true rfl⟩, false)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 836 then (if i.val < 833 then (if i.val < 831 then [(⟨188, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] else (if i.val < 832 then [(⟨188, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨188, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)])) else (if i.val < 834 then [(⟨188, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)] else (if i.val < 835 then [(⟨189, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, true)] else [(⟨190, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 839 then (if i.val < 837 then [(⟨190, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else (if i.val < 838 then [(⟨191, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)] else [(⟨192, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)])) else (if i.val < 840 then [(⟨192, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else (if i.val < 841 then [(⟨193, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)] else [(⟨193, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 889 then (if i.val < 865 then (if i.val < 853 then (if i.val < 847 then (if i.val < 844 then (if i.val < 843 then [(⟨194, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)] else [(⟨194, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, false)]) else (if i.val < 845 then [(⟨194, of_decide_eq_true rfl⟩, false), (⟨248, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true)] else (if i.val < 846 then [(⟨195, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨195, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 850 then (if i.val < 848 then [(⟨195, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else (if i.val < 849 then [(⟨195, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else [(⟨196, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, true)])) else (if i.val < 851 then [(⟨196, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)] else (if i.val < 852 then [(⟨196, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨167, of_decide_eq_true rfl⟩, true)] else [(⟨196, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 859 then (if i.val < 856 then (if i.val < 854 then [(⟨196, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else (if i.val < 855 then [(⟨196, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, true)] else [(⟨196, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, true)])) else (if i.val < 857 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, true)] else (if i.val < 858 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)] else [(⟨197, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 862 then (if i.val < 860 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true)] else (if i.val < 861 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] else [(⟨197, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)])) else (if i.val < 863 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)] else (if i.val < 864 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, true)] else [(⟨197, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 877 then (if i.val < 871 then (if i.val < 868 then (if i.val < 866 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else (if i.val < 867 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] else [(⟨197, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, true)])) else (if i.val < 869 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)] else (if i.val < 870 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)] else [(⟨197, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 874 then (if i.val < 872 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else (if i.val < 873 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)] else [(⟨197, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨157, of_decide_eq_true rfl⟩, true)])) else (if i.val < 875 then [(⟨198, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] else (if i.val < 876 then [(⟨198, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else [(⟨198, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 883 then (if i.val < 880 then (if i.val < 878 then [(⟨198, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)] else (if i.val < 879 then [(⟨198, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, false)] else [(⟨198, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true), (⟨238, of_decide_eq_true rfl⟩, true)])) else (if i.val < 881 then [(⟨199, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, true)] else (if i.val < 882 then [(⟨200, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else [(⟨200, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 886 then (if i.val < 884 then [(⟨200, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else (if i.val < 885 then [(⟨200, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)] else [(⟨200, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)])) else (if i.val < 887 then [(⟨200, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)] else (if i.val < 888 then [(⟨200, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true), (⟨49, of_decide_eq_true rfl⟩, false)] else [(⟨200, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true), (⟨109, of_decide_eq_true rfl⟩, false)])))))) else (if i.val < 912 then (if i.val < 900 then (if i.val < 894 then (if i.val < 891 then (if i.val < 890 then [(⟨200, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true), (⟨97, of_decide_eq_true rfl⟩, false)] else [(⟨200, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, false)]) else (if i.val < 892 then [(⟨200, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true), (⟨171, of_decide_eq_true rfl⟩, true)] else (if i.val < 893 then [(⟨200, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true), (⟨238, of_decide_eq_true rfl⟩, true)] else [(⟨200, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 897 then (if i.val < 895 then [(⟨203, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else (if i.val < 896 then [(⟨203, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else [(⟨203, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)])) else (if i.val < 898 then [(⟨200, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else (if i.val < 899 then [(⟨200, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, true)] else [(⟨200, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 906 then (if i.val < 903 then (if i.val < 901 then [(⟨200, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] else (if i.val < 902 then [(⟨200, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨203, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, true)])) else (if i.val < 904 then [(⟨203, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else (if i.val < 905 then [(⟨203, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else [(⟨203, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 909 then (if i.val < 907 then [(⟨203, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else (if i.val < 908 then [(⟨203, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] else [(⟨203, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)])) else (if i.val < 910 then [(⟨203, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, true)] else (if i.val < 911 then [(⟨203, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨203, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 924 then (if i.val < 918 then (if i.val < 915 then (if i.val < 913 then [(⟨203, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true)] else (if i.val < 914 then [(⟨203, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨203, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true), (⟨30, of_decide_eq_true rfl⟩, true)])) else (if i.val < 916 then [(⟨203, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else (if i.val < 917 then [(⟨206, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else [(⟨206, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 921 then (if i.val < 919 then [(⟨209, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else (if i.val < 920 then [(⟨209, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else [(⟨209, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)])) else (if i.val < 922 then [(⟨209, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else (if i.val < 923 then [(⟨208, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨208, of_decide_eq_true rfl⟩, false), (⟨236, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 930 then (if i.val < 927 then (if i.val < 925 then [(⟨209, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] else (if i.val < 926 then [(⟨209, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else [(⟨209, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)])) else (if i.val < 928 then [(⟨166, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else (if i.val < 929 then [(⟨209, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else [(⟨209, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 933 then (if i.val < 931 then [(⟨209, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨249, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else (if i.val < 932 then [(⟨209, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true)] else [(⟨210, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)])) else (if i.val < 934 then [(⟨210, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)] else (if i.val < 935 then [(⟨210, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)] else [(⟨210, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 1029 then (if i.val < 982 then (if i.val < 959 then (if i.val < 947 then (if i.val < 941 then (if i.val < 938 then (if i.val < 937 then [(⟨210, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, true)] else [(⟨211, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)]) else (if i.val < 939 then [(⟨211, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true), (⟨113, of_decide_eq_true rfl⟩, true)] else (if i.val < 940 then [(⟨212, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else [(⟨212, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 944 then (if i.val < 942 then [(⟨212, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, true)] else (if i.val < 943 then [(⟨212, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨213, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)])) else (if i.val < 945 then [(⟨214, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] else (if i.val < 946 then [(⟨214, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)] else [(⟨214, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 953 then (if i.val < 950 then (if i.val < 948 then [(⟨214, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨189, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)] else (if i.val < 949 then [(⟨214, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)] else [(⟨214, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)])) else (if i.val < 951 then [(⟨243, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false)] else (if i.val < 952 then [(⟨243, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false)] else [(⟨243, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 956 then (if i.val < 954 then [(⟨243, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false)] else (if i.val < 955 then [(⟨243, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] else [(⟨214, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)])) else (if i.val < 957 then [(⟨214, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] else (if i.val < 958 then [(⟨214, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, true)] else [(⟨215, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 970 then (if i.val < 964 then (if i.val < 961 then (if i.val < 960 then [(⟨215, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else [(⟨216, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)]) else (if i.val < 962 then [(⟨216, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)] else (if i.val < 963 then [(⟨217, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)] else [(⟨217, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 967 then (if i.val < 965 then [(⟨218, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] else (if i.val < 966 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨161, of_decide_eq_true rfl⟩, true)] else [(⟨220, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, true)])) else (if i.val < 968 then [(⟨220, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)] else (if i.val < 969 then [(⟨221, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else [(⟨221, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 976 then (if i.val < 973 then (if i.val < 971 then [(⟨221, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else (if i.val < 972 then [(⟨221, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else [(⟨221, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false)])) else (if i.val < 974 then [(⟨221, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, true)] else (if i.val < 975 then [(⟨221, of_decide_eq_true rfl⟩, false), (⟨247, of_decide_eq_true rfl⟩, true)] else [(⟨221, of_decide_eq_true rfl⟩, false), (⟨253, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 979 then (if i.val < 977 then [(⟨221, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)] else (if i.val < 978 then [(⟨221, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else [(⟨232, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)])) else (if i.val < 980 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, true)] else (if i.val < 981 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, true), (⟨183, of_decide_eq_true rfl⟩, true)] else [(⟨232, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1005 then (if i.val < 993 then (if i.val < 987 then (if i.val < 984 then (if i.val < 983 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, false)]) else (if i.val < 985 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)] else (if i.val < 986 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 990 then (if i.val < 988 then [(⟨223, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else (if i.val < 989 then [(⟨223, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else [(⟨223, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, true)])) else (if i.val < 991 then [(⟨224, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else (if i.val < 992 then [(⟨224, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] else [(⟨224, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 999 then (if i.val < 996 then (if i.val < 994 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)] else (if i.val < 995 then [(⟨226, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)] else [(⟨226, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)])) else (if i.val < 997 then [(⟨227, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, true)] else (if i.val < 998 then [(⟨228, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] else [(⟨228, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1002 then (if i.val < 1000 then [(⟨229, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else (if i.val < 1001 then [(⟨229, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)] else [(⟨229, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true), (⟨252, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1003 then [(⟨229, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, true), (⟨251, of_decide_eq_true rfl⟩, true)] else (if i.val < 1004 then [(⟨229, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else [(⟨230, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1017 then (if i.val < 1011 then (if i.val < 1008 then (if i.val < 1006 then [(⟨230, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] else (if i.val < 1007 then [(⟨230, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨230, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1009 then [(⟨230, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)] else (if i.val < 1010 then [(⟨230, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] else [(⟨231, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1014 then (if i.val < 1012 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)] else (if i.val < 1013 then [(⟨233, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨236, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1015 then [(⟨236, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)] else (if i.val < 1016 then [(⟨236, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨236, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1023 then (if i.val < 1020 then (if i.val < 1018 then [(⟨236, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)] else (if i.val < 1019 then [(⟨236, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, true)] else [(⟨236, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1021 then [(⟨237, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, true)] else (if i.val < 1022 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1026 then (if i.val < 1024 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] else (if i.val < 1025 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1027 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else (if i.val < 1028 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 1076 then (if i.val < 1052 then (if i.val < 1040 then (if i.val < 1034 then (if i.val < 1031 then (if i.val < 1030 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1032 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else (if i.val < 1033 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1037 then (if i.val < 1035 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else (if i.val < 1036 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1038 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true)] else (if i.val < 1039 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1046 then (if i.val < 1043 then (if i.val < 1041 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, true)] else (if i.val < 1042 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1044 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨247, of_decide_eq_true rfl⟩, true)] else (if i.val < 1045 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨248, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨249, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1049 then (if i.val < 1047 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨253, of_decide_eq_true rfl⟩, true)] else (if i.val < 1048 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true), (⟨84, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1050 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] else (if i.val < 1051 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] else [(⟨239, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1064 then (if i.val < 1058 then (if i.val < 1055 then (if i.val < 1053 then [(⟨240, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else (if i.val < 1054 then [(⟨240, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)] else [(⟨240, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1056 then [(⟨241, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else (if i.val < 1057 then [(⟨241, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else [(⟨241, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1061 then (if i.val < 1059 then [(⟨241, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)] else (if i.val < 1060 then [(⟨241, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true)] else [(⟨241, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1062 then [(⟨241, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else (if i.val < 1063 then [(⟨242, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, true)] else [(⟨242, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1070 then (if i.val < 1067 then (if i.val < 1065 then [(⟨242, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, true)] else (if i.val < 1066 then [(⟨242, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨242, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1068 then [(⟨242, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)] else (if i.val < 1069 then [(⟨242, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, true)] else [(⟨242, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1073 then (if i.val < 1071 then [(⟨242, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else (if i.val < 1072 then [(⟨242, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)] else [(⟨242, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1074 then [(⟨242, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, false)] else (if i.val < 1075 then [(⟨242, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] else [(⟨242, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1099 then (if i.val < 1087 then (if i.val < 1081 then (if i.val < 1078 then (if i.val < 1077 then [(⟨243, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, true)] else [(⟨243, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1079 then [(⟨243, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else (if i.val < 1080 then [(⟨243, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] else [(⟨243, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1084 then (if i.val < 1082 then [(⟨243, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else (if i.val < 1083 then [(⟨243, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)] else [(⟨243, of_decide_eq_true rfl⟩, false), (⟨193, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1085 then [(⟨243, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else (if i.val < 1086 then [(⟨243, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)] else [(⟨243, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1093 then (if i.val < 1090 then (if i.val < 1088 then [(⟨245, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] else (if i.val < 1089 then [(⟨245, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else [(⟨245, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1091 then [(⟨244, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)] else (if i.val < 1092 then [(⟨244, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else [(⟨244, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1096 then (if i.val < 1094 then [(⟨246, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else (if i.val < 1095 then [(⟨250, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else [(⟨250, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1097 then [(⟨250, of_decide_eq_true rfl⟩, false), (⟨189, of_decide_eq_true rfl⟩, true)] else (if i.val < 1098 then [(⟨250, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)] else [(⟨250, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1111 then (if i.val < 1105 then (if i.val < 1102 then (if i.val < 1100 then [(⟨251, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else (if i.val < 1101 then [(⟨251, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else [(⟨251, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1103 then [(⟨251, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else (if i.val < 1104 then [(⟨251, of_decide_eq_true rfl⟩, false), (⟨205, of_decide_eq_true rfl⟩, true)] else [(⟨251, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1108 then (if i.val < 1106 then [(⟨251, of_decide_eq_true rfl⟩, false), (⟨247, of_decide_eq_true rfl⟩, true)] else (if i.val < 1107 then [(⟨251, of_decide_eq_true rfl⟩, false), (⟨248, of_decide_eq_true rfl⟩, true)] else [(⟨251, of_decide_eq_true rfl⟩, false), (⟨253, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1109 then [(⟨251, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else (if i.val < 1110 then [(⟨251, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] else [(⟨252, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1117 then (if i.val < 1114 then (if i.val < 1112 then [(⟨252, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else (if i.val < 1113 then [(⟨252, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, true)] else [(⟨252, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1115 then [(⟨254, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else (if i.val < 1116 then [(⟨254, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else [(⟨255, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true), (⟨44, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1120 then (if i.val < 1118 then [(⟨255, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true), (⟨91, of_decide_eq_true rfl⟩, true)] else (if i.val < 1119 then [(⟨255, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else [(⟨255, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1121 then [(⟨255, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else (if i.val < 1122 then [(⟨255, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else [(⟨255, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)]))))))))) else (if i.val < 1310 then (if i.val < 1216 then (if i.val < 1169 then (if i.val < 1146 then (if i.val < 1134 then (if i.val < 1128 then (if i.val < 1125 then (if i.val < 1124 then [(⟨255, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] else [(⟨255, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1126 then [(⟨255, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, true)] else (if i.val < 1127 then [(⟨255, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] else [(⟨255, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1131 then (if i.val < 1129 then [(⟨255, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else (if i.val < 1130 then [(⟨255, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)] else [(⟨256, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1132 then [(⟨256, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else (if i.val < 1133 then [(⟨257, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] else [(⟨257, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1140 then (if i.val < 1137 then (if i.val < 1135 then [(⟨258, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)] else (if i.val < 1136 then [(⟨258, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] else [(⟨259, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1138 then [(⟨260, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)] else (if i.val < 1139 then [(⟨261, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] else [(⟨261, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1143 then (if i.val < 1141 then [(⟨261, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)] else (if i.val < 1142 then [(⟨261, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true), (⟨76, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1144 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)] else (if i.val < 1145 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] else [(⟨266, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1157 then (if i.val < 1151 then (if i.val < 1148 then (if i.val < 1147 then [(⟨266, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else [(⟨267, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1149 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)] else (if i.val < 1150 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] else [(⟨267, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1154 then (if i.val < 1152 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true)] else (if i.val < 1153 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)] else [(⟨268, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1155 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else (if i.val < 1156 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨205, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1163 then (if i.val < 1160 then (if i.val < 1158 then [(⟨241, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true)] else (if i.val < 1159 then [(⟨271, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)] else [(⟨241, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1161 then [(⟨241, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else (if i.val < 1162 then [(⟨241, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, true)] else [(⟨272, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1166 then (if i.val < 1164 then [(⟨272, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else (if i.val < 1165 then [(⟨272, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)] else [(⟨137, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1167 then [(⟨272, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)] else (if i.val < 1168 then [(⟨272, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨272, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1192 then (if i.val < 1180 then (if i.val < 1174 then (if i.val < 1171 then (if i.val < 1170 then [(⟨272, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else [(⟨272, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1172 then [(⟨273, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)] else (if i.val < 1173 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1177 then (if i.val < 1175 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] else (if i.val < 1176 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1178 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else (if i.val < 1179 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1186 then (if i.val < 1183 then (if i.val < 1181 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)] else (if i.val < 1182 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1184 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)] else (if i.val < 1185 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1189 then (if i.val < 1187 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, true)] else (if i.val < 1188 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, false)])) else (if i.val < 1190 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false)] else (if i.val < 1191 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1204 then (if i.val < 1198 then (if i.val < 1195 then (if i.val < 1193 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else (if i.val < 1194 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1196 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else (if i.val < 1197 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨27, of_decide_eq_true rfl⟩, false)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1201 then (if i.val < 1199 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else (if i.val < 1200 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨31, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1202 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else (if i.val < 1203 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1210 then (if i.val < 1207 then (if i.val < 1205 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, false)] else (if i.val < 1206 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1208 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else (if i.val < 1209 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1213 then (if i.val < 1211 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else (if i.val < 1212 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1214 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else (if i.val < 1215 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false)]))))))) else (if i.val < 1263 then (if i.val < 1239 then (if i.val < 1227 then (if i.val < 1221 then (if i.val < 1218 then (if i.val < 1217 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1219 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, true)] else (if i.val < 1220 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1224 then (if i.val < 1222 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)] else (if i.val < 1223 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1225 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else (if i.val < 1226 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1233 then (if i.val < 1230 then (if i.val < 1228 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] else (if i.val < 1229 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1231 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)] else (if i.val < 1232 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1236 then (if i.val < 1234 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, false)] else (if i.val < 1235 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1237 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] else (if i.val < 1238 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1251 then (if i.val < 1245 then (if i.val < 1242 then (if i.val < 1240 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, true)] else (if i.val < 1241 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1243 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else (if i.val < 1244 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1248 then (if i.val < 1246 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)] else (if i.val < 1247 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1249 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)] else (if i.val < 1250 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1257 then (if i.val < 1254 then (if i.val < 1252 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)] else (if i.val < 1253 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1255 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else (if i.val < 1256 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1260 then (if i.val < 1258 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else (if i.val < 1259 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1261 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else (if i.val < 1262 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1286 then (if i.val < 1274 then (if i.val < 1268 then (if i.val < 1265 then (if i.val < 1264 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1266 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 1267 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1271 then (if i.val < 1269 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else (if i.val < 1270 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false)])) else (if i.val < 1272 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false)] else (if i.val < 1273 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1280 then (if i.val < 1277 then (if i.val < 1275 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] else (if i.val < 1276 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1278 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)] else (if i.val < 1279 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1283 then (if i.val < 1281 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)] else (if i.val < 1282 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1284 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else (if i.val < 1285 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1298 then (if i.val < 1292 then (if i.val < 1289 then (if i.val < 1287 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else (if i.val < 1288 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1290 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] else (if i.val < 1291 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1295 then (if i.val < 1293 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)] else (if i.val < 1294 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1296 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)] else (if i.val < 1297 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1304 then (if i.val < 1301 then (if i.val < 1299 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)] else (if i.val < 1300 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1302 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] else (if i.val < 1303 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨157, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨161, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1307 then (if i.val < 1305 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨162, of_decide_eq_true rfl⟩, true)] else (if i.val < 1306 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1308 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)] else (if i.val < 1309 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨167, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 1404 then (if i.val < 1357 then (if i.val < 1333 then (if i.val < 1321 then (if i.val < 1315 then (if i.val < 1312 then (if i.val < 1311 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1313 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] else (if i.val < 1314 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1318 then (if i.val < 1316 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, true)] else (if i.val < 1317 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1319 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)] else (if i.val < 1320 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1327 then (if i.val < 1324 then (if i.val < 1322 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, true)] else (if i.val < 1323 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1325 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨186, of_decide_eq_true rfl⟩, true)] else (if i.val < 1326 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1330 then (if i.val < 1328 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨189, of_decide_eq_true rfl⟩, true)] else (if i.val < 1329 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1331 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, true)] else (if i.val < 1332 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨193, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1345 then (if i.val < 1339 then (if i.val < 1336 then (if i.val < 1334 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, true)] else (if i.val < 1335 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1337 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] else (if i.val < 1338 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1342 then (if i.val < 1340 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else (if i.val < 1341 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨205, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1343 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true)] else (if i.val < 1344 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1351 then (if i.val < 1348 then (if i.val < 1346 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)] else (if i.val < 1347 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1349 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨213, of_decide_eq_true rfl⟩, true)] else (if i.val < 1350 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1354 then (if i.val < 1352 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, true)] else (if i.val < 1353 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1355 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)] else (if i.val < 1356 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1380 then (if i.val < 1368 then (if i.val < 1362 then (if i.val < 1359 then (if i.val < 1358 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1360 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, true)] else (if i.val < 1361 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨228, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1365 then (if i.val < 1363 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] else (if i.val < 1364 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1366 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)] else (if i.val < 1367 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1374 then (if i.val < 1371 then (if i.val < 1369 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨236, of_decide_eq_true rfl⟩, true)] else (if i.val < 1370 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1372 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, true)] else (if i.val < 1373 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1377 then (if i.val < 1375 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else (if i.val < 1376 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨247, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1378 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨248, of_decide_eq_true rfl⟩, true)] else (if i.val < 1379 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨249, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1392 then (if i.val < 1386 then (if i.val < 1383 then (if i.val < 1381 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, true)] else (if i.val < 1382 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨253, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1384 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] else (if i.val < 1385 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1389 then (if i.val < 1387 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else (if i.val < 1388 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1390 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, true)] else (if i.val < 1391 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1398 then (if i.val < 1395 then (if i.val < 1393 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)] else (if i.val < 1394 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1396 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else (if i.val < 1397 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨238, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1401 then (if i.val < 1399 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)] else (if i.val < 1400 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)] else [(⟨96, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1402 then [(⟨203, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else (if i.val < 1403 then [(⟨209, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨137, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 1451 then (if i.val < 1427 then (if i.val < 1415 then (if i.val < 1409 then (if i.val < 1406 then (if i.val < 1405 then [(⟨166, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨243, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1407 then [(⟨40, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else (if i.val < 1408 then [(⟨214, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨65, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1412 then (if i.val < 1410 then [(⟨211, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else (if i.val < 1411 then [(⟨267, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨241, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1413 then [(⟨242, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else (if i.val < 1414 then [(⟨262, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨197, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1421 then (if i.val < 1418 then (if i.val < 1416 then [(⟨45, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else (if i.val < 1417 then [(⟨170, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨44, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1419 then [(⟨185, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else (if i.val < 1420 then [(⟨46, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨183, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1424 then (if i.val < 1422 then [(⟨141, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else (if i.val < 1423 then [(⟨155, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨250, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1425 then [(⟨252, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else (if i.val < 1426 then [(⟨272, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨136, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1439 then (if i.val < 1433 then (if i.val < 1430 then (if i.val < 1428 then [(⟨53, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else (if i.val < 1429 then [(⟨76, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1431 then [(⟨207, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else (if i.val < 1432 then [(⟨187, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨157, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1436 then (if i.val < 1434 then [(⟨215, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else (if i.val < 1435 then [(⟨181, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨68, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1437 then [(⟨121, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else (if i.val < 1438 then [(⟨255, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨230, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1445 then (if i.val < 1442 then (if i.val < 1440 then [(⟨251, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else (if i.val < 1441 then [(⟨85, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨200, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1443 then [(⟨42, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else (if i.val < 1444 then [(⟨202, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨7, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1448 then (if i.val < 1446 then [(⟨115, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else (if i.val < 1447 then [(⟨14, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1449 then [(⟨96, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else (if i.val < 1450 then [(⟨203, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨209, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1474 then (if i.val < 1462 then (if i.val < 1456 then (if i.val < 1453 then (if i.val < 1452 then [(⟨137, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨166, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1454 then [(⟨243, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else (if i.val < 1455 then [(⟨40, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨214, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1459 then (if i.val < 1457 then [(⟨65, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else (if i.val < 1458 then [(⟨211, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨267, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1460 then [(⟨241, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else (if i.val < 1461 then [(⟨242, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1468 then (if i.val < 1465 then (if i.val < 1463 then [(⟨197, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else (if i.val < 1464 then [(⟨45, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨170, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1466 then [(⟨44, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else (if i.val < 1467 then [(⟨185, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨46, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1471 then (if i.val < 1469 then [(⟨183, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else (if i.val < 1470 then [(⟨141, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨155, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1472 then [(⟨250, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else (if i.val < 1473 then [(⟨252, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨272, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1486 then (if i.val < 1480 then (if i.val < 1477 then (if i.val < 1475 then [(⟨136, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else (if i.val < 1476 then [(⟨53, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨76, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1478 then [(⟨101, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else (if i.val < 1479 then [(⟨207, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨187, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1483 then (if i.val < 1481 then [(⟨157, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else (if i.val < 1482 then [(⟨215, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨181, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1484 then [(⟨68, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else (if i.val < 1485 then [(⟨121, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨255, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1492 then (if i.val < 1489 then (if i.val < 1487 then [(⟨230, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else (if i.val < 1488 then [(⟨251, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨85, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1490 then [(⟨200, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else (if i.val < 1491 then [(⟨42, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨7, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1495 then (if i.val < 1493 then [(⟨115, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else (if i.val < 1494 then [(⟨14, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1496 then [(⟨71, of_decide_eq_true rfl⟩, true)] else (if i.val < 1497 then [(⟨46, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, true)])))))))))))
/-- The coverage subtree at node 2; `checked2` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert2 : Certificate 276 1228 1498 := (.reject ⟨1495, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked2 : Certificate.checkMask projection candidates clauses 0 2361183241434822606848 cert2 = true := by
  decide +kernel
/-- The coverage subtree at node 4; `checked4` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert4 : Certificate 276 1228 1498 := (.reject ⟨333, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked4 : Certificate.checkMask projection candidates clauses 2361183241434822606848 2787593149816327892691964784081045188247552 cert4 = true := by
  decide +kernel
/-- The coverage subtree at node 6; `checked6` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert6 : Certificate 276 1228 1498 := (.reject ⟨334, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked6 : Certificate.checkMask projection candidates clauses 2787593149816327892694325967322480010854400 45671926166590716193865151022383844364247891968 cert6 = true := by
  decide +kernel
/-- The coverage subtree at node 8; `checked8` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert8 : Certificate 276 1228 1498 := (.reject ⟨335, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked8 : Certificate.checkMask projection candidates clauses 45674713759740532521757845348351166844258746368 14134776518227074636666380005943348126619871175004951664972849610340958208 cert8 = true := by
  decide +kernel
/-- The coverage subtree at node 10; `checked10` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert10 : Certificate 276 1228 1498 := (.reject ⟨515, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked10 : Certificate.checkMask projection candidates clauses 14134776518227074636666380051618061886360403696762797013324016454599704576 696898287454081973172991196020261297061888 cert10 = true := by
  decide +kernel
/-- The coverage subtree at node 12; `checked12` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert12 : Certificate 276 1228 1498 := (.reject ⟨646, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked12 : Certificate.checkMask projection candidates clauses 14134776518227074636666380051618758784647857778735970004520036715896766464 22300745198530623141535718272648361505980416 cert12 = true := by
  decide +kernel
/-- The coverage subtree at node 14; `checked14` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert14 : Certificate 276 1228 1498 := (.reject ⟨655, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked14 : Certificate.checkMask projection candidates clauses 14134776518227074636666380051641059529846388401877505722792685077402746880 95780971304118053647396689196894323976171195136475136 cert14 = true := by
  decide +kernel
/-- The coverage subtree at node 16; `checked16` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert16 : Certificate 276 1228 1498 := (.reject ⟨669, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked16 : Certificate.checkMask projection candidates clauses 14134776518227074636762161022945177583493785091074400046768856272539222016 7067388259113537318333190002971674063309935587502475832486424805170479104 cert16 = true := by
  decide +kernel
/-- The coverage subtree at node 18; `checked18` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert18 : Certificate 276 1228 1498 := (.reject ⟨688, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked18 : Certificate.checkMask projection candidates clauses 21202164777340611955095351025916851646803720678576875879255281077709701120 383123885216472214589586756787577295904684780545900544 cert18 = true := by
  decide +kernel
/-- The coverage subtree at node 20; `checked20` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert20 : Certificate 276 1228 1498 := (.reject ⟨1066, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked20 : Certificate.checkMask projection candidates clauses 21202164777340611955478474911133323861393307435364453175159965858255601664 4722366482869645213696 cert20 = true := by
  decide +kernel
/-- The coverage subtree at node 22; `checked22` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert22 : Certificate 276 1228 1498 := (.reject ⟨343, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked22 : Certificate.checkMask projection candidates clauses 21202164777340611955478474911133323861393307435364457897526448727900815360 3533694129556768659166595001485837031654967793751237916243212402585239552 cert22 = true := by
  decide +kernel
/-- The coverage subtree at node 24; `checked24` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert24 : Certificate 276 1228 1498 := (.reject ⟨1067, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked24 : Certificate.checkMask projection candidates clauses 24735858906897380614645069912619160893048275229115695813769661130486054912 3138550867693340381917894711603833208051177722232017256448 cert24 = true := by
  decide +kernel
/-- The coverage subtree at node 26; `checked26` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert26 : Certificate 276 1228 1498 := (.reject ⟨1068, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked26 : Certificate.checkMask projection candidates clauses 24735858906897383753195937605959542810942986832948903864947383362503311360 1766847064778384329583297500742918515827483896875618958121606201292619776 cert26 = true := by
  decide +kernel
/-- The coverage subtree at node 28; `checked28` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert28 : Certificate 276 1228 1498 := (.reject ⟨1076, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked28 : Certificate.checkMask projection candidates clauses 26502705971675768082779235106702461326770470729824522823068989563795931136 68719476736 cert28 = true := by
  decide +kernel
/-- The coverage subtree at node 30; `checked30` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert30 : Certificate 276 1228 1498 := (.reject ⟨1077, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked30 : Certificate.checkMask projection candidates clauses 26502705971675768082779235106702461326770470729824522823068989632515407872 340282366920938463463374607431768211456 cert30 = true := by
  decide +kernel
/-- The coverage subtree at node 32; `checked32` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert32 : Certificate 276 1228 1498 := (.reject ⟨599, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked32 : Certificate.checkMask projection candidates clauses 26502705971675768082779235106702461667052837650762986286443597064283619328 1361129467683753853853498429727072845824 cert32 = true := by
  decide +kernel
/-- The coverage subtree at node 34; `checked34` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert34 : Certificate 276 1228 1498 := (.reject ⟨600, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked34 : Certificate.checkMask projection candidates clauses 26502705971675768082779235106702463028182305334516840139942026791356465152 10889035741470030830827987437816582766592 cert34 = true := by
  decide +kernel
/-- The coverage subtree at node 36; `checked36` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert36 : Certificate 276 1228 1498 := (.reject ⟨605, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked36 : Certificate.checkMask projection candidates clauses 26502705971675768082779235106702473917218046804547670967929464607939231744 1852673427797059126777135760139006525652319754650249024631321344126610074238976 cert36 = true := by
  decide +kernel
/-- The coverage subtree at node 38; `checked38` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert38 : Certificate 276 1228 1498 := (.reject ⟨610, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked38 : Certificate.checkMask projection candidates clauses 1852699930503030802545218539374113228126236972697053572302289273591218013470720 137438953472 cert38 = true := by
  decide +kernel
/-- The coverage subtree at node 40; `checked40` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert40 : Certificate 276 1228 1498 := (.reject ⟨612, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked40 : Certificate.checkMask projection candidates clauses 1852699930503030802545218539374113228126236972697053572302289273591355452424192 3794275180128377091639574036764685364535950857523710002444946112771297432041422848 cert40 = true := by
  decide +kernel
/-- The coverage subtree at node 42; `checked42` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert42 : Certificate 276 1228 1498 := (.reject ⟨614, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked42 : Certificate.checkMask projection candidates clauses 3796127880058880122442119255304059477764077094496407056017248402044888787493847040 14821387422376473014217086081112052205218558037201992197050570753012880593911808 cert42 = true := by
  decide +kernel
/-- The coverage subtree at node 44; `checked44` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert44 : Certificate 276 1228 1498 := (.reject ⟨1079, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked44 : Certificate.checkMask projection candidates clauses 3810949267481256595456336341385171529969295652533609048214298972797901668087758848 713623846352979940529142984724747568191373312 cert44 = true := by
  decide +kernel
/-- The coverage subtree at node 46; `checked46` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert46 : Certificate 276 1228 1498 := (.reject ⟨676, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked46 : Certificate.checkMask projection candidates clauses 3810949267481256595456336341385171530682919498886588988743441957522649236279132160 1569275433846670190958947355801916604025588861116008628224 cert46 = true := by
  decide +kernel
/-- The coverage subtree at node 48; `checked48` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert48 : Certificate 276 1228 1498 := (.reject ⟨836, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked48 : Certificate.checkMask projection candidates clauses 3810949267481256595456337910660605377353110457833944790660045983111510352287760384 6739986666787659948666753771754907668409286105635143120275902562304 cert48 = true := by
  decide +kernel
/-- The coverage subtree at node 50; `checked50` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert50 : Certificate 276 1228 1498 := (.reject ⟨1080, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked50 : Certificate.checkMask projection candidates clauses 3810949267481263335443004698320554044106882212741613199946151618254630628190322688 6277101735386680763835789423207666416102355444464034512896 cert50 = true := by
  decide +kernel
/-- The coverage subtree at node 52; `checked52` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert52 : Certificate 276 1228 1498 := (.reject ⟨1496, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked52 : Certificate.checkMask projection candidates clauses 3810949267481263335443010975422289430787646048531036407612567720610075092224835584 70368744177664 cert52 = true := by
  decide +kernel
/-- The coverage subtree at node 54; `checked54` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert54 : Certificate 276 1228 1498 := (.reject ⟨202, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked54 : Certificate.checkMask projection candidates clauses 3810949267481263335443010975422289430787646048531036407612567720610145460969013248 32768 cert54 = true := by
  decide +kernel
/-- The coverage subtree at node 56; `checked56` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert56 : Certificate 276 1228 1498 := (.reject ⟨43, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked56 : Certificate.checkMask projection candidates clauses 3810949267481263335443010975422289430787646048531036407612567720610145460969046016 12259964326927110866866776217202473468949912977468817408 cert56 = true := by
  decide +kernel
/-- The coverage subtree at node 58; `checked58` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert58 : Certificate 276 1228 1498 := (.reject ⟨46, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked58 : Certificate.checkMask projection candidates clauses 3810949267481263335443010987682253757714756915397812624815041189560058438437863424 4835703278458516698824704 cert58 = true := by
  decide +kernel
/-- The coverage subtree at node 60; `checked60` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert60 : Certificate 276 1228 1498 := (.reject ⟨1497, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked60 : Certificate.checkMask projection candidates clauses 3810949267481263335443010987682253757714756915397812624819876892838516955136688128 1099511627776 cert60 = true := by
  decide +kernel
/-- The coverage subtree at node 62; `checked62` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert62 : Certificate 276 1228 1498 := (.reject ⟨110, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked62 : Certificate.checkMask projection candidates clauses 3810949267481263335443010987682253757714756915397812624819876892838518054648315904 50216813883093446110686315385661331328818843555712276103168 cert62 = true := by
  decide +kernel
/-- The coverage subtree at node 64; `checked64` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert64 : Certificate 276 1228 1498 := (.reject ⟨112, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked64 : Certificate.checkMask projection candidates clauses 3810949267481263335443061204496136851160867601713198286151205711682073766924419072 36893488147419103232 cert64 = true := by
  decide +kernel
/-- The coverage subtree at node 66; `checked66` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert66 : Certificate 276 1228 1498 := (.reject ⟨113, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked66 : Certificate.checkMask projection candidates clauses 3810949267481263335443061204496136851160867601713198286151205748575561914343522304 42535295865117307932921825928971026432 cert66 = true := by
  decide +kernel
/-- The coverage subtree at node 68; `checked68` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert68 : Certificate 276 1228 1498 := (.reject ⟨114, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked68 : Certificate.checkMask projection candidates clauses 3810949267481263335443061204496136851160867644248494151268513681497387843314548736 182687704666362864775460604089535377456991567872 cert68 = true := by
  decide +kernel
/-- The coverage subtree at node 70; `checked70` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert70 : Certificate 276 1228 1498 := (.reject ⟨115, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked70 : Certificate.checkMask projection candidates clauses 3810949267481263335443061204496137033848572310611358926729117771032765300306116608 5986310706507378352962293074805895248510699696029696 cert70 = true := by
  decide +kernel
/-- The coverage subtree at node 72; `checked72` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert72 : Certificate 276 1228 1498 := (.reject ⟨116, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked72 : Certificate.checkMask projection candidates clauses 3810949267481263335443061204502123344555079688964321219803923666281276000002146304 3064991081731777716716694054300618367237478244367204352 cert72 = true := by
  decide +kernel
/-- The coverage subtree at node 74; `checked74` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert74 : Certificate 276 1228 1498 := (.reject ⟨117, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked74 : Certificate.checkMask projection candidates clauses 3810949267481263335443061207567114426286857405681015274104542033518754244369350656 26328072917139296674479506920917608079723773850137277813577744384 cert74 = true := by
  decide +kernel
/-- The coverage subtree at node 76; `checked76` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert76 : Certificate 276 1228 1498 := (.reject ⟨118, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked76 : Certificate.checkMask projection candidates clauses 3810949267481263361771134124706411100766364326598623353828315883656032057947095040 237142198758023568227473377297792835283496928595231875152809132048206089502588928 cert76 = true := by
  decide +kernel
/-- The coverage subtree at node 78; `checked78` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert78 : Certificate 276 1228 1498 := (.reject ⟨145, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked78 : Certificate.checkMask projection candidates clauses 4048091466239286929998607502004203936049861255193855228981125015704238147449683968 549755813888 cert78 = true := by
  decide +kernel
/-- The coverage subtree at node 80; `checked80` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert80 : Certificate 276 1228 1498 := (.reject ⟨146, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked80 : Certificate.checkMask projection candidates clauses 4048091466239286929998607502004203936049861255193855228981125015704238697205497856 1496577676626844588240573268701473812127674924007424 cert80 = true := by
  decide +kernel
/-- The coverage subtree at node 82; `checked82` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert82 : Certificate 276 1228 1498 := (.reject ⟨180, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked82 : Certificate.checkMask projection candidates clauses 4048091466239286929998607502005700513726488099782095802249826489516366372129505280 281474976710656 cert82 = true := by
  decide +kernel
/-- The coverage subtree at node 84; `checked84` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert84 : Certificate 276 1228 1498 := (.reject ⟨181, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked84 : Certificate.checkMask projection candidates clauses 4048091466239286929998607502005700513726488099782095802249826489516647847106215936 748288838313422294120286634350736906063837462003712 cert84 = true := by
  decide +kernel
/-- The coverage subtree at node 86; `checked86` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert86 : Certificate 276 1228 1498 := (.reject ⟨293, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked86 : Certificate.checkMask projection candidates clauses 4048091466239286929998607502006448802564801522076216088884177226422711684568219648 295147905179352825856 cert86 = true := by
  decide +kernel
/-- The coverage subtree at node 88; `checked88` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert88 : Certificate 276 1228 1498 := (.reject ⟨294, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked88 : Certificate.checkMask projection candidates clauses 4048091466239286929998607502006448802564801522076216088884177521570616863921045504 87112285931760246646623899502532662132736 cert88 = true := by
  decide +kernel
/-- The coverage subtree at node 90; `checked90` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert90 : Certificate 276 1228 1498 := (.reject ⟨295, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked90 : Certificate.checkMask projection candidates clauses 4048091466239286929998607502006448802564888634362147849130824145470119396583178240 196159429230833773869868419475239575503198607639501078528 cert90 = true := by
  decide +kernel
/-- The coverage subtree at node 92; `checked92` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert92 : Certificate 276 1228 1498 := (.reject ⟨306, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked92 : Certificate.checkMask projection candidates clauses 4048091466239286929998607698165878033398662504230567324370399648668727036084256768 147573952589676412928 cert92 = true := by
  decide +kernel
/-- The coverage subtree at node 94; `checked94` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert94 : Certificate 276 1228 1498 := (.reject ⟨321, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked94 : Certificate.checkMask projection candidates clauses 4048091466239286929998607698165878033398662504230567324370399796242679625760669696 9903520314283042199192993792 cert94 = true := by
  decide +kernel
/-- The coverage subtree at node 96; `checked96` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert96 : Certificate 276 1228 1498 := (.reject ⟨322, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked96 : Certificate.checkMask projection candidates clauses 4048091466239286929998607698165878033398662504230567334273920110525721824953663488 4951760157141521099596496896 cert96 = true := by
  decide +kernel
/-- The coverage subtree at node 98; `checked98` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert98 : Certificate 276 1228 1498 := (.reject ⟨323, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked98 : Certificate.checkMask projection candidates clauses 4048091466239286929998607698165878033398662504230567339225680267667242924550160384 309485009821345068724781056 cert98 = true := by
  decide +kernel
/-- The coverage subtree at node 100; `checked100` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert100 : Certificate 276 1228 1498 := (.reject ⟨324, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked100 : Certificate.checkMask projection candidates clauses 4048091466239286929998607698165878033398662504230567339535165277488587993274941440 1393796574908163946345982392040522594123776 cert100 = true := by
  decide +kernel
/-- The coverage subtree at node 102; `checked102` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert102 : Certificate 276 1228 1498 := (.reject ⟨325, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked102 : Certificate.checkMask projection candidates clauses 4048091466239286929998607698165878033400056300805475503481511259880628515869065216 93536104789177786765035829293842113257979682750464 cert102 = true := by
  decide +kernel
/-- The coverage subtree at node 104; `checked104` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert104 : Certificate 276 1228 1498 := (.reject ⟨124, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked104 : Certificate.checkMask projection candidates clauses 4048091466239286929998607698165971569504845478592240539310805101993886495551815680 302231454903657293676544 cert104 = true := by
  decide +kernel
/-- The coverage subtree at node 106; `checked106` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert106 : Certificate 276 1228 1498 := (.reject ⟨125, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked106 : Certificate.checkMask projection candidates clauses 4048091466239286929998607698165971569504845478592240539311107333448790152845492224 604462909807314587353088 cert106 = true := by
  decide +kernel
/-- The coverage subtree at node 108; `checked108` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert108 : Certificate 276 1228 1498 := (.reject ⟨326, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked108 : Certificate.checkMask projection candidates clauses 4048091466239286929998607698165971569504845478592240539311711796358597467432845312 822752278660603021077484591278675252491367932816789931674304512 cert108 = true := by
  decide +kernel
/-- The coverage subtree at node 110; `checked110` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert110 : Certificate 276 1228 1498 := (.reject ⟨342, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked110 : Certificate.checkMask projection candidates clauses 4048091466239286930821359976826574590582330069870915791803079729175387399107149824 4398046511104 cert110 = true := by
  decide +kernel
/-- The coverage subtree at node 112; `checked112` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert112 : Certificate 276 1228 1498 := (.reject ⟨162, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked112 : Certificate.checkMask projection candidates clauses 4048091466239286930821359976826574590582330069870915791803079729175391797153660928 2097152 cert112 = true := by
  decide +kernel
/-- The coverage subtree at node 114; `checked114` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert114 : Certificate 276 1228 1498 := (.reject ⟨163, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked114 : Certificate.checkMask projection candidates clauses 4048091466239286930821359976826574590582330069870915791803079729175391797155758080 8589934592 cert114 = true := by
  decide +kernel
/-- The coverage subtree at node 116; `checked116` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert116 : Certificate 276 1228 1498 := (.reject ⟨96, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked116 : Certificate.checkMask projection candidates clauses 4048091466239286930821359976826574590582330069870915791803079729175391805745692672 28948022309329048855892746252171976963317496166410141009864396001978282409984 cert116 = true := by
  decide +kernel
/-- The coverage subtree at node 118; `checked118` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert118 : Certificate 276 1228 1498 := (.reject ⟨164, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked118 : Certificate.checkMask projection candidates clauses 4048120414261596259870215869572826762559293387367082201944089593571393784028102656 18889465931478580854784 cert118 = true := by
  decide +kernel
/-- The coverage subtree at node 120; `checked120` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert120 : Certificate 276 1228 1498 := (.reject ⟨183, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked120 : Certificate.checkMask projection candidates clauses 4048120414261596259870215869572826762559293387367082201944108483037325262608957440 98079714615416886934934209737619787751599303819750539264 cert120 = true := by
  decide +kernel
/-- The coverage subtree at node 122; `checked122` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert122 : Certificate 276 1228 1498 := (.reject ⟨346, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked122 : Certificate.checkMask projection candidates clauses 4048120414261596259870215967652541377976180322301291939563896234636629082359496704 35184372088832 cert122 = true := by
  decide +kernel
/-- The coverage subtree at node 124; `checked124` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert124 : Certificate 276 1228 1498 := (.reject ⟨174, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked124 : Certificate.checkMask projection candidates clauses 4048120414261596259870215967652541377976180322301291939563896234636664266731585536 200867255532373784442745261542645325315275374222849104412672 cert124 = true := by
  decide +kernel
/-- The coverage subtree at node 126; `checked126` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert126 : Certificate 276 1228 1498 := (.reject ⟨177, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked126 : Certificate.checkMask projection candidates clauses 4048120414261596259870416834908073751760623067562834584889211510010887115835998208 2535301200456458802993406410752 cert126 = true := by
  decide +kernel
/-- The coverage subtree at node 128; `checked128` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert128 : Certificate 276 1228 1498 := (.reject ⟨184, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked128 : Certificate.checkMask projection candidates clauses 4048120414261596259870416834908073751760623067562837120190411966469690109242408960 100433627766186892221372630771322662657637687111424552206336 cert128 = true := by
  decide +kernel
/-- The coverage subtree at node 130; `checked130` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert130 : Certificate 276 1228 1498 := (.reject ⟨395, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked130 : Certificate.checkMask projection candidates clauses 4048120414261596259870517268535839938652844440193608442853069604156801533794615296 9007199254740992 cert130 = true := by
  decide +kernel
/-- The coverage subtree at node 132; `checked132` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert132 : Certificate 276 1228 1498 := (.reject ⟨172, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked132 : Certificate.checkMask projection candidates clauses 4048120414261596259870517268535839938652844440193608442853069604165808733049356288 590295810358705651712 cert132 = true := by
  decide +kernel
/-- The coverage subtree at node 134; `checked134` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert134 : Certificate 276 1228 1498 := (.reject ⟨245, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked134 : Certificate.checkMask projection candidates clauses 4048120414261596259870517268535839938652844440193608442853070194461619091755008000 118571099379011784113736688648896417641748464297615937576404566024103044751294464 cert134 = true := by
  decide +kernel
/-- The coverage subtree at node 136; `checked136` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert136 : Certificate 276 1228 1498 := (.reject ⟨404, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked136 : Certificate.checkMask projection candidates clauses 4166691513640608043984253957184736356294592904491224380429474760485722136506302464 2251799813685248 cert136 = true := by
  decide +kernel
/-- The coverage subtree at node 138; `checked138` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert138 : Certificate 276 1228 1498 := (.reject ⟨233, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked138 : Certificate.checkMask projection candidates clauses 4166691513640608043984253957184736356294592904491224380429474760487973936319987712 316912650057057350374175801344 cert138 = true := by
  decide +kernel
/-- The coverage subtree at node 140; `checked140` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert140 : Certificate 276 1228 1498 := (.reject ⟨138, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked140 : Certificate.checkMask projection candidates clauses 4166691513640608043984253957184736356294592904491224697342124817545324310495789056 536870912 cert140 = true := by
  decide +kernel
/-- The coverage subtree at node 142; `checked142` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert142 : Certificate 276 1228 1498 := (.reject ⟨56, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked142 : Certificate.checkMask projection candidates clauses 4166691513640608043984253957184736356294592904491224697342124817545324311032659968 2147483648 cert142 = true := by
  decide +kernel
/-- The coverage subtree at node 144; `checked144` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert144 : Certificate 276 1228 1498 := (.reject ⟨88, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked144 : Certificate.checkMask projection candidates clauses 4166691513640608043984253957184736356294592904491224697342124817545324313180143616 268435456 cert144 = true := by
  decide +kernel
/-- The coverage subtree at node 146; `checked146` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert146 : Certificate 276 1228 1498 := (.reject ⟨133, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked146 : Certificate.checkMask projection candidates clauses 4166691513640608043984253957184736356294592904491224697342124817545324313448579072 1897137590064188545819787018382342682267975428761855001222473056385648716020711424 cert146 = true := by
  decide +kernel
/-- The coverage subtree at node 149; `checked149` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert149 : Certificate 276 1228 1498 := (.reject ⟨485, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked149 : Certificate.checkMask projection candidates clauses 6063829103704796589804040975567079038562568333253079698564597873930973029469290496 12554203470773361527671578846415332832204711029665557381120 cert149 = true := by
  decide +kernel
/-- The coverage subtree at node 151; `checked151` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert151 : Certificate 276 1228 1498 := (.reject ⟨486, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked151 : Certificate.checkMask projection candidates clauses 6063829103704796589804053529770549811924096004831926113897430078641861957538316288 1645504557321206042154969182557350504982735865633720600836964352 cert151 = true := by
  decide +kernel
/-- The coverage subtree at node 153; `checked153` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert153 : Certificate 276 1228 1498 := (.reject ⟨492, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked153 : Certificate.checkMask projection candidates clauses 6063829103704796591449558087091755854079065187389276618880165944275441820886925312 7410693711188236507108543040556026102609279018600996098525285376647177785311232 cert153 = true := by
  decide +kernel
/-- The coverage subtree at node 156; `checked156` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert156 : Certificate 276 1228 1498 := (.reject ⟨592, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked156 : Certificate.checkMask projection candidates clauses 6071239797415984827956666630132311880181674466407877614978691229651948261183881216 680564733841876926926749355635384516608 cert156 = true := by
  decide +kernel
/-- The coverage subtree at node 158; `checked158` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert158 : Certificate 276 1228 1498 := (.reject ⟨593, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked158 : Certificate.checkMask projection candidates clauses 6071239797415984827956666630132311880181675146972611456855618156401163124720304128 85070591730234615865843792629790146560 cert158 = true := by
  decide +kernel
/-- The coverage subtree at node 160; `checked160` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert160 : Certificate 276 1228 1498 := (.reject ⟨594, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked160 : Certificate.checkMask projection candidates clauses 6071239797415984827956666630132311880181675232043203187090234022244814982662356992 20769187434139310514262757164974080 cert160 = true := by
  decide +kernel
/-- The coverage subtree at node 162; `checked162` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert162 : Certificate 276 1228 1498 := (.reject ⟨597, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked162 : Certificate.checkMask projection candidates clauses 6071239797415984827956666630132311880181675232063972374524373332758936967979237376 5444517870735015415413993859680139476992 cert162 = true := by
  decide +kernel
/-- The coverage subtree at node 164; `checked164` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert164 : Certificate 276 1228 1498 := (.reject ⟨608, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked164 : Certificate.checkMask projection candidates clauses 6071239797415984827956666630132311880181680676581843109539788746752655876270620672 2722258935367507707706997000225993785344 cert164 = true := by
  decide +kernel
/-- The coverage subtree at node 166; `checked166` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert166 : Certificate 276 1228 1498 := (.reject ⟨607, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked166 : Certificate.checkMask projection candidates clauses 6071239797415984827956666630132311880181683398840778477047496453749515330416312320 140789027962880 cert166 = true := by
  decide +kernel
/-- The coverage subtree at node 168; `checked168` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert168 : Certificate 276 1228 1498 := (.reject ⟨621, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked168 : Certificate.checkMask projection candidates clauses 6071239797415984827956666630132311880181683398840778477047496453749515347596181504 144255959923949568 cert168 = true := by
  decide +kernel
/-- The coverage subtree at node 170; `checked170` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert170 : Certificate 276 1228 1498 := (.reject ⟨647, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked170 : Certificate.checkMask projection candidates clauses 6071239797415984827956666630132311880181683398840778477047496453893630535672037376 1266671754936320 cert170 = true := by
  decide +kernel
/-- The coverage subtree at node 172; `checked172` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert172 : Certificate 276 1228 1498 := (.reject ⟨708, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked172 : Certificate.checkMask projection candidates clauses 6071239797415984827956666630132311880181683398840778477047496453894756435578880000 9444733106511138521088 cert172 = true := by
  decide +kernel
/-- The coverage subtree at node 174; `checked174` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert174 : Certificate 276 1228 1498 := (.reject ⟨344, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked174 : Certificate.checkMask projection candidates clauses 6071239797415984827956666630132311880181683398840778477047505898627722174869307392 79228162514264478365392044032 cert174 = true := by
  decide +kernel
/-- The coverage subtree at node 176; `checked176` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert176 : Certificate 276 1228 1498 := (.reject ⟨345, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked176 : Certificate.checkMask projection candidates clauses 6071239797415984827956666630132311880181683398840778556275668412892059768413257728 102844034832575377634685573909834406561420991602239513307381760 cert176 = true := by
  decide +kernel
/-- The coverage subtree at node 178; `checked178` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert178 : Certificate 276 1228 1498 := (.reject ⟨474, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked178 : Certificate.checkMask projection candidates clauses 6071239797415984828059510664964887257816368972750612962837089404494158509872545792 140771848094720 cert178 = true := by
  decide +kernel
/-- The coverage subtree at node 180; `checked180` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert180 : Certificate 276 1228 1498 := (.reject ⟨33, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked180 : Certificate.checkMask projection candidates clauses 6071239797415984828059510664964887257816368972750612962837089404494158509872546816 140771848094208 cert180 = true := by
  decide +kernel
/-- The coverage subtree at node 182; `checked182` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert182 : Certificate 276 1228 1498 := (.reject ⟨32, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked182 : Certificate.checkMask projection candidates clauses 6071239797415984828059510664964887257816368972750612962837089404494158509872547328 140771848095744 cert182 = true := by
  decide +kernel
/-- The coverage subtree at node 184; `checked184` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert184 : Certificate 276 1228 1498 := (.reject ⟨34, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked184 : Certificate.checkMask projection candidates clauses 6071239797415984828059510664964887257816368972750612962837089404494158509872549376 140771848097792 cert184 = true := by
  decide +kernel
/-- The coverage subtree at node 186; `checked186` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert186 : Certificate 276 1228 1498 := (.reject ⟨35, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked186 : Certificate.checkMask projection candidates clauses 6071239797415984828059510664964887257816368972750612962837089404494158509872553472 140771848101888 cert186 = true := by
  decide +kernel
/-- The coverage subtree at node 188; `checked188` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert188 : Certificate 276 1228 1498 := (.reject ⟨477, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked188 : Certificate.checkMask projection candidates clauses 6071239797415984828059510664964887257816368972750612962837089404494158509872561664 10141204801825835352745473736704 cert188 = true := by
  decide +kernel
/-- The coverage subtree at node 190; `checked190` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert190 : Certificate 276 1228 1498 := (.reject ⟨710, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked190 : Certificate.checkMask projection candidates clauses 6071239797415984828059510664964887257816368972750623104041891230329370483498204672 166153499473114484113116654383136768 cert190 = true := by
  decide +kernel
/-- The coverage subtree at node 192; `checked192` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert192 : Certificate 276 1228 1498 := (.reject ⟨531, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked192 : Certificate.checkMask projection candidates clauses 6071239797415984828059510664964887257816368972916776603515005714442346366033247744 49039857307708443467467104868809893875799792681723363328 cert192 = true := by
  decide +kernel
/-- The coverage subtree at node 194; `checked194` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert194 : Certificate 276 1228 1498 := (.reject ⟨182, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked194 : Certificate.checkMask projection candidates clauses 6071239797415984828059510714004744565524812440383881472324899590241998275908517376 24519928653854221733733552434404946937899966726785728512 cert194 = true := by
  decide +kernel
/-- The coverage subtree at node 196; `checked196` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert196 : Certificate 276 1228 1498 := (.reject ⟨534, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked196 : Certificate.checkMask projection candidates clauses 6071239797415984828059510738524673219379034174117433906729846528141824230846152192 158364034138112 cert196 = true := by
  decide +kernel
/-- The coverage subtree at node 198; `checked198` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert198 : Certificate 276 1228 1498 := (.reject ⟨179, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked198 : Certificate.checkMask projection candidates clauses 6071239797415984828059510738524673219379034174117433906729846528141841823032196608 149567941115904 cert198 = true := by
  decide +kernel
/-- The coverage subtree at node 200; `checked200` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert200 : Certificate 276 1228 1498 := (.reject ⟨711, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked200 : Certificate.checkMask projection candidates clauses 6071239797415984828059510738524673219379034174117433906729846528141850619125218816 1427247692705959881058285969449635908230840320 cert200 = true := by
  decide +kernel
/-- The coverage subtree at node 202; `checked202` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert202 : Certificate 276 1228 1498 := (.reject ⟨680, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked202 : Certificate.checkMask projection candidates clauses 6071239797415984828059510738524673220806281866823393787788132497591345755507965440 91343852333181432387730302044767829500343877632 cert202 = true := by
  decide +kernel
/-- The coverage subtree at node 204; `checked204` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert204 : Certificate 276 1228 1498 := (.reject ⟨714, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked204 : Certificate.checkMask projection candidates clauses 6071239797415984828059510738524673312150134200004826175518434542359034484003749376 392318858461667547739736838950479151006397356050850250752 cert204 = true := by
  decide +kernel
/-- The coverage subtree at node 206; `checked206` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert206 : Certificate 276 1228 1498 := (.reject ⟨716, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked206 : Certificate.checkMask projection candidates clauses 6071239797415984828059511130843531773817681939741665125997585548756249763005906432 105312291668557186697918027683670432318895095400549252026159071232 cert206 = true := by
  decide +kernel
/-- The coverage subtree at node 208; `checked208` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert208 : Certificate 276 1228 1498 := (.reject ⟨246, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked208 : Certificate.checkMask projection candidates clauses 6071239797415984933371802799400718471735709623412097444892680949305361017316883968 12855504354071922204335696738729300820177623950403114530504704 cert208 = true := by
  decide +kernel
/-- The coverage subtree at node 210; `checked210` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert210 : Certificate 276 1228 1498 := (.reject ⟨437, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked210 : Certificate.checkMask projection candidates clauses 6071239797415984933384658303754790393940045320150826745712858573255623359999294976 36169568867057664 cert210 = true := by
  decide +kernel
/-- The coverage subtree at node 212; `checked212` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert212 : Certificate 276 1228 1498 := (.reject ⟨252, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked212 : Certificate.checkMask projection candidates clauses 6071239797415984933384658303754790393940045320150826745712858573291652157018258944 59285549689505892056868344324448208820874232148807968788202283012192294223740928 cert212 = true := by
  decide +kernel
/-- The coverage subtree at node 214; `checked214` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert214 : Certificate 276 1228 1498 := (.reject ⟨717, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked214 : Certificate.checkMask projection candidates clauses 6130525347105490825441526648079238602760919552299634714501060856303703679393906176 110427941548649020598956093796432407239217743554726184882741159428882432 cert214 = true := by
  decide +kernel
/-- The coverage subtree at node 216; `checked216` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert216 : Certificate 276 1228 1498 := (.reject ⟨755, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked216 : Certificate.checkMask projection candidates clauses 6130525347215918766990175668678194696557351959538852458055787041186304066974694912 1267650600228229542268551299072 cert216 = true := by
  decide +kernel
/-- The coverage subtree at node 218; `checked218` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert218 : Certificate 276 1228 1498 := (.reject ⟨491, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked218 : Certificate.checkMask projection candidates clauses 6130525347215918766990175668678194696557351959538853725706387269415705563677900288 633825300114114841520199696384 cert218 = true := by
  decide +kernel
/-- The coverage subtree at node 220; `checked220` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert220 : Certificate 276 1228 1498 := (.reject ⟨756, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked220 : Certificate.checkMask projection candidates clauses 6130525347215918766990175668678194696557351959538854359531687383530406312029502976 13164036458569648337239753460458804039861886925068779678636965888 cert220 = true := by
  decide +kernel
/-- The coverage subtree at node 222; `checked222` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert222 : Certificate 276 1228 1498 := (.reject ⟨796, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked222 : Certificate.checkMask projection candidates clauses 6130525347215918780154212127247843033797105419997658399393574308599045218818375168 174224571863520493293247799145837172359168 cert222 = true := by
  decide +kernel
/-- The coverage subtree at node 224; `checked224` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert224 : Certificate 276 1228 1498 := (.reject ⟨623, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked224 : Certificate.checkMask projection candidates clauses 6130525347215918780154212127247843033797279644569521919886867556398050284142640640 46768052394588893382517914646921056769761689468928 cert224 = true := by
  decide +kernel
/-- The coverage subtree at node 226; `checked226` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert226 : Certificate 276 1228 1498 := (.reject ⟨626, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked226 : Certificate.checkMask projection candidates clauses 6130525347215918780154212127247889801849674233462904437801514477454679273984015872 1532495540865888858358347027150309183618879894031695872 cert226 = true := by
  decide +kernel
/-- The coverage subtree at node 228; `checked228` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert228 : Certificate 276 1228 1498 := (.reject ⟨629, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked228 : Certificate.checkMask projection candidates clauses 6130525347215918780154212128780385342715563091821251464951823661073418396167618048 83076749736557242056628713115615232 cert228 = true := by
  decide +kernel
/-- The coverage subtree at node 230; `checked230` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert230 : Certificate 276 1228 1498 := (.reject ⟨527, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked230 : Certificate.checkMask projection candidates clauses 6130525347215918780154212128780385342715563091904328214688380903129906337435139584 4611826790275481600 cert230 = true := by
  decide +kernel
/-- The coverage subtree at node 232; `checked232` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert232 : Certificate 276 1228 1498 := (.reject ⟨613, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked232 : Certificate.checkMask projection candidates clauses 6130525347215918780154212128780385342715563091904328214688380907741592355862527488 3450873173395281893717377931138512726225554486085193277722033959993344 cert232 = true := by
  decide +kernel
/-- The coverage subtree at node 234; `checked234` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert234 : Certificate 276 1228 1498 := (.reject ⟨706, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked234 : Certificate.checkMask projection candidates clauses 6130525347219369653327607410674102720646701604630553769174466101019173617974427136 23384026197294446691258957323460528455266768781312 cert234 = true := by
  decide +kernel
/-- The coverage subtree at node 236; `checked236` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert236 : Certificate 276 1228 1498 := (.reject ⟨707, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked236 : Certificate.checkMask projection candidates clauses 6130525347219369653327607410674126104672898899077245028131789561547488112895114752 55213970774324510299478046898216203619608871777363092441440965638488064 cert236 = true := by
  decide +kernel
/-- The coverage subtree at node 238; `checked238` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert238 : Certificate 276 1228 1498 := (.reject ⟨805, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked238 : Certificate.checkMask projection candidates clauses 6130525347274583624101931920973604151571115102696853899909152653988788306685509120 13803492693581127574869511724554050904902217944340773110465820295692288 cert238 = true := by
  decide +kernel
/-- The coverage subtree at node 240; `checked240` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert240 : Certificate 276 1228 1498 := (.reject ⟨840, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked240 : Certificate.checkMask projection candidates clauses 6130525347288387116795513048548473663295669153601756117853493427099113355133107712 3291009114642412084309938365114701009965471731267300498545311744 cert240 = true := by
  decide +kernel
/-- The coverage subtree at node 242; `checked242` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert242 : Certificate 276 1228 1498 := (.reject ⟨851, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked242 : Certificate.checkMask projection candidates clauses 6130525347288387120086522163190885747605607518716457127818965158366273081830325760 187072209578355573530071658587684226656731213594624 cert242 = true := by
  decide +kernel
/-- The coverage subtree at node 244; `checked244` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert244 : Certificate 276 1228 1498 := (.reject ⟨859, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked244 : Certificate.checkMask projection candidates clauses 6130525347288387120086522163191072819815185874289987199477552842592789041195826688 205688069665150755269371147819668813122841983204338254766669824 cert244 = true := by
  decide +kernel
/-- The coverage subtree at node 246; `checked246` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert246 : Certificate 276 1228 1498 := (.reject ⟨903, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked246 : Certificate.checkMask projection candidates clauses 6130525347288387120292210232856223575084557022109656012600394825796986524114402816 576601524151517184 cert246 = true := by
  decide +kernel
/-- The coverage subtree at node 248; `checked248` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert248 : Certificate 276 1228 1498 := (.reject ⟨272, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked248 : Certificate.checkMask projection candidates clauses 6130525347288387120292210232856223575084557022109656012600394826373447276417826304 1153062276454940672 cert248 = true := by
  decide +kernel
/-- The coverage subtree at node 250; `checked250` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert250 : Certificate 276 1228 1498 := (.reject ⟨273, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked250 : Certificate.checkMask projection candidates clauses 6130525347288387120292210232856223575084557022109656012600394827526368781024673280 210624583337114373395836055367340864637790190801098363280470048768 cert250 = true := by
  decide +kernel
/-- The coverage subtree at node 252; `checked252` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert252 : Certificate 276 1228 1498 := (.reject ⟨277, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked252 : Certificate.checkMask projection candidates clauses 6130525347288387330916793569970596970920612389450520650390585628624591289646628352 332306998946228968226092536918179840 cert252 = true := by
  decide +kernel
/-- The coverage subtree at node 254; `checked254` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert254 : Certificate 276 1228 1498 := (.reject ⟨278, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked254 : Certificate.checkMask projection candidates clauses 6130525347288387330916793569970596970920612389782827649336814596850543054716714496 421249166674228746791672110734681729275580381602196585789092003840 cert254 = true := by
  decide +kernel
/-- The coverage subtree at node 256; `checked256` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert256 : Certificate 276 1228 1498 := (.reject ⟨536, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked256 : Certificate.checkMask projection candidates clauses 6130525347288387752165960244199343762592723124464556924917196199046988071960624640 9223512808702869504 cert256 = true := by
  decide +kernel
/-- The coverage subtree at node 258; `checked258` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert258 : Certificate 276 1228 1498 := (.reject ⟨849, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked258 : Certificate.checkMask projection candidates clauses 6130525347288387752165960244199343762592723124464556924917196208270360108815400448 140771848093760 cert258 = true := by
  decide +kernel
/-- The coverage subtree at node 260; `checked260` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert260 : Certificate 276 1228 1498 := (.reject ⟨850, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked260 : Certificate.checkMask projection candidates clauses 6130525347288387752165960244199343762592723124464556924917196208270360108815400512 4644371475464192 cert260 = true := by
  decide +kernel
/-- The coverage subtree at node 262; `checked262` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert262 : Certificate 276 1228 1498 := (.reject ⟨854, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked262 : Certificate.checkMask projection candidates clauses 6130525347288387752165960244199343762592723124464556924917196208274863708442771008 140771848093728 cert262 = true := by
  decide +kernel
/-- The coverage subtree at node 264; `checked264` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert264 : Certificate 276 1228 1498 := (.reject ⟨855, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked264 : Certificate.checkMask projection candidates clauses 6130525347288387752165960244199343762592723124464556924917196208274863708442771040 1684996666696914987166688442938726917102321526408785920840823734272 cert264 = true := by
  decide +kernel
/-- The coverage subtree at node 266; `checked266` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert266 : Certificate 276 1228 1498 := (.reject ⟨917, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked266 : Certificate.checkMask projection candidates clauses 6130525347288389437162626941114330929281166063191474027238722617060643777418411616 883423532389192164791648750371459257913741948437809479060943872494403584 cert266 = true := by
  decide +kernel
/-- The coverage subtree at node 268; `checked268` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert268 : Certificate 276 1228 1498 := (.reject ⟨945, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked268 : Certificate.checkMask projection candidates clauses 6130525348171812969551819105905979679652625321105215975676532096121446878064721504 842498333348457493583344221469363458551160763204393030806335913984 cert268 = true := by
  decide +kernel
/-- The coverage subtree at node 270; `checked270` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert270 : Certificate 276 1228 1498 := (.reject ⟨957, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked270 : Certificate.checkMask projection candidates clauses 6130525348171813812050152454363473262996846790468674526837295300514336912552541792 52656145834278593348959013841835216159447547700274696399003582464 cert270 = true := by
  decide +kernel
/-- The coverage subtree at node 272; `checked272` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert272 : Certificate 276 1228 1498 := (.reject ⟨965, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked272 : Certificate.checkMask projection candidates clauses 6130525348171813864706298288642066611955860632303890686284843000788892539708030560 2923003274661805836407369665432566180083713179648 cert272 = true := by
  decide +kernel
/-- The coverage subtree at node 274; `checked274` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert274 : Certificate 276 1228 1498 := (.reject ⟨698, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked274 : Certificate.checkMask projection candidates clauses 6130525348171813864706298288642069534959135294109727093654508433354931851573116512 140771848093697 cert274 = true := by
  decide +kernel
/-- The coverage subtree at node 276; `checked276` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert276 : Certificate 276 1228 1498 := (.reject ⟨0, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked276 : Certificate.checkMask projection candidates clauses 6130525348171813864706298288642069534959135294109727093654508433354931851573116513 215679573337205118357336120696157045389097155380324579989600730087424 cert276 = true := by
  decide +kernel
/-- The coverage subtree at node 278; `checked278` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert278 : Certificate 276 1228 1498 := (.reject ⟨996, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked278 : Certificate.checkMask projection candidates clauses 6130525348172029544279635493760426871079831451155116190809888757934780680455110241 11692013098647223345629478661730264298019308437504 cert278 = true := by
  decide +kernel
/-- The coverage subtree at node 280; `checked280` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert280 : Certificate 276 1228 1498 := (.reject ⟨1016, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked280 : Certificate.checkMask projection candidates clauses 6130525348172029544279635493760438563092930098378461820288550488198937927915454049 5070602400912917746758660915200 cert280 = true := by
  decide +kernel
/-- The coverage subtree at node 282; `checked282` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert282 : Certificate 276 1228 1498 := (.reject ⟨1018, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked282 : Certificate.checkMask projection candidates clauses 6130525348172029544279635493760438563092930098378466890890951401116543914728275553 411376139330301510538742295639337626245683966408535737685245952 cert282 = true := by
  decide +kernel
/-- The coverage subtree at node 290; `checked290` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert290 : Certificate 276 1228 1498 := (.reject ⟨62, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked290 : Certificate.checkMask projection candidates clauses 6130525348172029544691011633090740073631672394017804517136635367524938880565427809 441711766202630772617119326563439442077032778801347500307070411203477760 cert290 = true := by
  decide +kernel
/-- The coverage subtree at node 293; `checked293` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert293 : Certificate 276 1228 1498 := (.reject ⟨89, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked293 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242387169167546724179500070051906633313 441711766196203020440083365461271593707668128391258688331939240944402688 cert293 = true := by
  decide +kernel
/-- The coverage subtree at node 312; `checked312` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert312 : Certificate 276 1228 1498 := (.reject ⟨398, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked312 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242387169167546724179500070052980375137 1809693106099262159032885505797113812771064167651073503339357033644641304960 cert312 = true := by
  decide +kernel
/-- The coverage subtree at node 321; `checked321` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert321 : Certificate 276 1228 1498 := (.reject ⟨587, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked321 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045638815329 7588552169977467267928469361564615549634822593272135154017672217568735260272050560 cert321 = true := by
  decide +kernel
/-- The coverage subtree at node 323; `checked323` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert323 : Certificate 276 1228 1498 := (.reject ⟨54, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked323 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045639077473 7588552169977467267928469361564615549634822593272135154017672217568735260272312704 cert323 = true := by
  decide +kernel
/-- The coverage subtree at node 350; `checked350` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert350 : Certificate 276 1228 1498 := (.reject ⟨1423, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked350 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045639601761 53120270459340886214920069619406554982138420228660787780529716217911155176231747968 cert350 = true := by
  decide +kernel
/-- The coverage subtree at node 352; `checked352` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert352 : Certificate 276 1228 1498 := (.reject ⟨131, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked352 : Certificate.checkMask projection candidates clauses 36484726789199046277814031679385258951021447102587233780823362736927510501970984545 22766069018313869481803477325289072065850813368471148325789354619081623614402937216 cert352 = true := by
  decide +kernel
/-- The coverage subtree at node 354; `checked354` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert354 : Certificate 276 1228 1498 := (.reject ⟨1471, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked354 : Certificate.checkMask projection candidates clauses 36484726789199046277814031679385258951021447102587274345642570040268358396473556577 83474471900367902948036661913524037898426027088850467800089285120081534632563130752 cert354 = true := by
  decide +kernel
/-- The coverage subtree at node 373; `checked373` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert373 : Certificate 276 1228 1498 := (.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨194, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨0, of_decide_eq_true rfl⟩)
(.accept ⟨1, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨9, of_decide_eq_true rfl⟩)
(.accept ⟨10, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨18, of_decide_eq_true rfl⟩)
(.accept ⟨19, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨27, of_decide_eq_true rfl⟩)
(.accept ⟨28, of_decide_eq_true rfl⟩))))
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨36, of_decide_eq_true rfl⟩)
(.accept ⟨37, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨45, of_decide_eq_true rfl⟩)
(.accept ⟨46, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨54, of_decide_eq_true rfl⟩)
(.accept ⟨55, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨63, of_decide_eq_true rfl⟩)
(.accept ⟨64, of_decide_eq_true rfl⟩)))))
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨99, of_decide_eq_true rfl⟩)
(.accept ⟨100, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨108, of_decide_eq_true rfl⟩)
(.accept ⟨109, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨117, of_decide_eq_true rfl⟩)
(.accept ⟨118, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨126, of_decide_eq_true rfl⟩)
(.accept ⟨127, of_decide_eq_true rfl⟩))))
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨135, of_decide_eq_true rfl⟩)
(.accept ⟨136, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨144, of_decide_eq_true rfl⟩)
(.accept ⟨145, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨153, of_decide_eq_true rfl⟩)
(.accept ⟨154, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨162, of_decide_eq_true rfl⟩)
(.accept ⟨163, of_decide_eq_true rfl⟩))))))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨198, of_decide_eq_true rfl⟩)
(.accept ⟨199, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨207, of_decide_eq_true rfl⟩)
(.accept ⟨208, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨216, of_decide_eq_true rfl⟩)
(.accept ⟨217, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨225, of_decide_eq_true rfl⟩)
(.accept ⟨226, of_decide_eq_true rfl⟩))))
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨234, of_decide_eq_true rfl⟩)
(.accept ⟨235, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨243, of_decide_eq_true rfl⟩)
(.accept ⟨244, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨252, of_decide_eq_true rfl⟩)
(.accept ⟨253, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨261, of_decide_eq_true rfl⟩)
(.accept ⟨262, of_decide_eq_true rfl⟩)))))
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨297, of_decide_eq_true rfl⟩)
(.accept ⟨298, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨306, of_decide_eq_true rfl⟩)
(.accept ⟨307, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨315, of_decide_eq_true rfl⟩)
(.accept ⟨316, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨326, of_decide_eq_true rfl⟩)
(.accept ⟨327, of_decide_eq_true rfl⟩))))
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨335, of_decide_eq_true rfl⟩)
(.accept ⟨336, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨344, of_decide_eq_true rfl⟩)
(.accept ⟨345, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨353, of_decide_eq_true rfl⟩)
(.accept ⟨354, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨362, of_decide_eq_true rfl⟩)
(.accept ⟨363, of_decide_eq_true rfl⟩)))))))
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨484, of_decide_eq_true rfl⟩)
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨6, of_decide_eq_true rfl⟩)
(.accept ⟨15, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨24, of_decide_eq_true rfl⟩)
(.accept ⟨33, of_decide_eq_true rfl⟩)))
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨42, of_decide_eq_true rfl⟩)
(.accept ⟨51, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨60, of_decide_eq_true rfl⟩)
(.accept ⟨69, of_decide_eq_true rfl⟩))))
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨105, of_decide_eq_true rfl⟩)
(.accept ⟨114, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨123, of_decide_eq_true rfl⟩)
(.accept ⟨132, of_decide_eq_true rfl⟩)))
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨141, of_decide_eq_true rfl⟩)
(.accept ⟨150, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨159, of_decide_eq_true rfl⟩)
(.accept ⟨168, of_decide_eq_true rfl⟩)))))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨204, of_decide_eq_true rfl⟩)
(.accept ⟨213, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨222, of_decide_eq_true rfl⟩)
(.accept ⟨231, of_decide_eq_true rfl⟩)))
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨240, of_decide_eq_true rfl⟩)
(.accept ⟨249, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨258, of_decide_eq_true rfl⟩)
(.accept ⟨267, of_decide_eq_true rfl⟩))))
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨303, of_decide_eq_true rfl⟩)
(.accept ⟨312, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨323, of_decide_eq_true rfl⟩)
(.accept ⟨332, of_decide_eq_true rfl⟩)))
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨341, of_decide_eq_true rfl⟩)
(.accept ⟨350, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨359, of_decide_eq_true rfl⟩)
(.accept ⟨368, of_decide_eq_true rfl⟩))))))))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨72, of_decide_eq_true rfl⟩)
(.accept ⟨73, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨81, of_decide_eq_true rfl⟩)
(.accept ⟨82, of_decide_eq_true rfl⟩)))
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨171, of_decide_eq_true rfl⟩)
(.accept ⟨172, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨180, of_decide_eq_true rfl⟩)
(.accept ⟨181, of_decide_eq_true rfl⟩))))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨270, of_decide_eq_true rfl⟩)
(.accept ⟨271, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨279, of_decide_eq_true rfl⟩)
(.accept ⟨280, of_decide_eq_true rfl⟩)))
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨371, of_decide_eq_true rfl⟩)
(.accept ⟨372, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨380, of_decide_eq_true rfl⟩)
(.accept ⟨381, of_decide_eq_true rfl⟩)))))
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨484, of_decide_eq_true rfl⟩)
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨253, of_decide_eq_true rfl⟩
(.accept ⟨78, of_decide_eq_true rfl⟩)
(.accept ⟨87, of_decide_eq_true rfl⟩))
(.split ⟨253, of_decide_eq_true rfl⟩
(.accept ⟨177, of_decide_eq_true rfl⟩)
(.accept ⟨186, of_decide_eq_true rfl⟩)))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨253, of_decide_eq_true rfl⟩
(.accept ⟨276, of_decide_eq_true rfl⟩)
(.accept ⟨285, of_decide_eq_true rfl⟩))
(.split ⟨253, of_decide_eq_true rfl⟩
(.accept ⟨377, of_decide_eq_true rfl⟩)
(.accept ⟨386, of_decide_eq_true rfl⟩))))))
(.reject ⟨844, of_decide_eq_true rfl⟩))
(.reject ⟨843, of_decide_eq_true rfl⟩)))
(.split ⟨58, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨194, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨2, of_decide_eq_true rfl⟩)
(.accept ⟨3, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨11, of_decide_eq_true rfl⟩)
(.accept ⟨12, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨20, of_decide_eq_true rfl⟩)
(.accept ⟨21, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨29, of_decide_eq_true rfl⟩)
(.accept ⟨30, of_decide_eq_true rfl⟩))))
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨38, of_decide_eq_true rfl⟩)
(.accept ⟨39, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨47, of_decide_eq_true rfl⟩)
(.accept ⟨48, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨56, of_decide_eq_true rfl⟩)
(.accept ⟨57, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨65, of_decide_eq_true rfl⟩)
(.accept ⟨66, of_decide_eq_true rfl⟩)))))
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨101, of_decide_eq_true rfl⟩)
(.accept ⟨102, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨110, of_decide_eq_true rfl⟩)
(.accept ⟨111, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨119, of_decide_eq_true rfl⟩)
(.accept ⟨120, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨128, of_decide_eq_true rfl⟩)
(.accept ⟨129, of_decide_eq_true rfl⟩))))
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨137, of_decide_eq_true rfl⟩)
(.accept ⟨138, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨146, of_decide_eq_true rfl⟩)
(.accept ⟨147, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨155, of_decide_eq_true rfl⟩)
(.accept ⟨156, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨164, of_decide_eq_true rfl⟩)
(.accept ⟨165, of_decide_eq_true rfl⟩))))))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨200, of_decide_eq_true rfl⟩)
(.accept ⟨201, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨209, of_decide_eq_true rfl⟩)
(.accept ⟨210, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨218, of_decide_eq_true rfl⟩)
(.accept ⟨219, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨227, of_decide_eq_true rfl⟩)
(.accept ⟨228, of_decide_eq_true rfl⟩))))
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨236, of_decide_eq_true rfl⟩)
(.accept ⟨237, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨245, of_decide_eq_true rfl⟩)
(.accept ⟨246, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨254, of_decide_eq_true rfl⟩)
(.accept ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨263, of_decide_eq_true rfl⟩)
(.accept ⟨264, of_decide_eq_true rfl⟩)))))
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨299, of_decide_eq_true rfl⟩)
(.accept ⟨300, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨308, of_decide_eq_true rfl⟩)
(.accept ⟨309, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨317, of_decide_eq_true rfl⟩)
(.accept ⟨318, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨328, of_decide_eq_true rfl⟩)
(.accept ⟨329, of_decide_eq_true rfl⟩))))
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨337, of_decide_eq_true rfl⟩)
(.accept ⟨338, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨346, of_decide_eq_true rfl⟩)
(.accept ⟨347, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨355, of_decide_eq_true rfl⟩)
(.accept ⟨356, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨364, of_decide_eq_true rfl⟩)
(.accept ⟨365, of_decide_eq_true rfl⟩)))))))
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨484, of_decide_eq_true rfl⟩)
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨7, of_decide_eq_true rfl⟩)
(.accept ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨25, of_decide_eq_true rfl⟩)
(.accept ⟨34, of_decide_eq_true rfl⟩)))
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨43, of_decide_eq_true rfl⟩)
(.accept ⟨52, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨61, of_decide_eq_true rfl⟩)
(.accept ⟨70, of_decide_eq_true rfl⟩))))
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨106, of_decide_eq_true rfl⟩)
(.accept ⟨115, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨124, of_decide_eq_true rfl⟩)
(.accept ⟨133, of_decide_eq_true rfl⟩)))
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨142, of_decide_eq_true rfl⟩)
(.accept ⟨151, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨160, of_decide_eq_true rfl⟩)
(.accept ⟨169, of_decide_eq_true rfl⟩)))))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨205, of_decide_eq_true rfl⟩)
(.accept ⟨214, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨223, of_decide_eq_true rfl⟩)
(.accept ⟨232, of_decide_eq_true rfl⟩)))
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨241, of_decide_eq_true rfl⟩)
(.accept ⟨250, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨259, of_decide_eq_true rfl⟩)
(.accept ⟨268, of_decide_eq_true rfl⟩))))
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨304, of_decide_eq_true rfl⟩)
(.accept ⟨313, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨324, of_decide_eq_true rfl⟩)
(.accept ⟨333, of_decide_eq_true rfl⟩)))
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨342, of_decide_eq_true rfl⟩)
(.accept ⟨351, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨360, of_decide_eq_true rfl⟩)
(.accept ⟨369, of_decide_eq_true rfl⟩))))))))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨74, of_decide_eq_true rfl⟩)
(.accept ⟨75, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨83, of_decide_eq_true rfl⟩)
(.accept ⟨84, of_decide_eq_true rfl⟩)))
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨173, of_decide_eq_true rfl⟩)
(.accept ⟨174, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨182, of_decide_eq_true rfl⟩)
(.accept ⟨183, of_decide_eq_true rfl⟩))))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨272, of_decide_eq_true rfl⟩)
(.accept ⟨273, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨281, of_decide_eq_true rfl⟩)
(.accept ⟨282, of_decide_eq_true rfl⟩)))
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨373, of_decide_eq_true rfl⟩)
(.accept ⟨374, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨382, of_decide_eq_true rfl⟩)
(.accept ⟨383, of_decide_eq_true rfl⟩)))))
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨484, of_decide_eq_true rfl⟩)
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨253, of_decide_eq_true rfl⟩
(.accept ⟨79, of_decide_eq_true rfl⟩)
(.accept ⟨88, of_decide_eq_true rfl⟩))
(.split ⟨253, of_decide_eq_true rfl⟩
(.accept ⟨178, of_decide_eq_true rfl⟩)
(.accept ⟨187, of_decide_eq_true rfl⟩)))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨253, of_decide_eq_true rfl⟩
(.accept ⟨277, of_decide_eq_true rfl⟩)
(.accept ⟨286, of_decide_eq_true rfl⟩))
(.split ⟨253, of_decide_eq_true rfl⟩
(.accept ⟨378, of_decide_eq_true rfl⟩)
(.accept ⟨387, of_decide_eq_true rfl⟩))))))
(.reject ⟨844, of_decide_eq_true rfl⟩))
(.reject ⟨843, of_decide_eq_true rfl⟩)))
(.reject ⟨439, of_decide_eq_true rfl⟩))
(.reject ⟨259, of_decide_eq_true rfl⟩)))
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨194, of_decide_eq_true rfl⟩
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨398, of_decide_eq_true rfl⟩)
(.accept ⟨399, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨407, of_decide_eq_true rfl⟩)
(.accept ⟨408, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨479, of_decide_eq_true rfl⟩)
(.accept ⟨480, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨488, of_decide_eq_true rfl⟩)
(.accept ⟨489, of_decide_eq_true rfl⟩))))
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨484, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨404, of_decide_eq_true rfl⟩)
(.accept ⟨413, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨485, of_decide_eq_true rfl⟩)
(.accept ⟨494, of_decide_eq_true rfl⟩)))))
(.reject ⟨340, of_decide_eq_true rfl⟩))
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨416, of_decide_eq_true rfl⟩)
(.accept ⟨417, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨425, of_decide_eq_true rfl⟩)
(.accept ⟨426, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨434, of_decide_eq_true rfl⟩)
(.accept ⟨435, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨443, of_decide_eq_true rfl⟩)
(.accept ⟨444, of_decide_eq_true rfl⟩))))
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨497, of_decide_eq_true rfl⟩)
(.accept ⟨498, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨506, of_decide_eq_true rfl⟩)
(.accept ⟨507, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨515, of_decide_eq_true rfl⟩)
(.accept ⟨516, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨524, of_decide_eq_true rfl⟩)
(.accept ⟨525, of_decide_eq_true rfl⟩)))))
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨484, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨422, of_decide_eq_true rfl⟩)
(.accept ⟨431, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨440, of_decide_eq_true rfl⟩)
(.accept ⟨449, of_decide_eq_true rfl⟩)))
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨503, of_decide_eq_true rfl⟩)
(.accept ⟨512, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨521, of_decide_eq_true rfl⟩)
(.accept ⟨530, of_decide_eq_true rfl⟩)))))))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨452, of_decide_eq_true rfl⟩)
(.accept ⟨453, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨461, of_decide_eq_true rfl⟩)
(.accept ⟨462, of_decide_eq_true rfl⟩)))
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨533, of_decide_eq_true rfl⟩)
(.accept ⟨534, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨542, of_decide_eq_true rfl⟩)
(.accept ⟨543, of_decide_eq_true rfl⟩))))
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨484, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨253, of_decide_eq_true rfl⟩
(.accept ⟨458, of_decide_eq_true rfl⟩)
(.accept ⟨467, of_decide_eq_true rfl⟩))
(.split ⟨253, of_decide_eq_true rfl⟩
(.accept ⟨539, of_decide_eq_true rfl⟩)
(.accept ⟨548, of_decide_eq_true rfl⟩)))))
(.reject ⟨844, of_decide_eq_true rfl⟩))
(.reject ⟨843, of_decide_eq_true rfl⟩)))
(.split ⟨58, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨194, of_decide_eq_true rfl⟩
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨400, of_decide_eq_true rfl⟩)
(.accept ⟨401, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨409, of_decide_eq_true rfl⟩)
(.accept ⟨410, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨481, of_decide_eq_true rfl⟩)
(.accept ⟨482, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨490, of_decide_eq_true rfl⟩)
(.accept ⟨491, of_decide_eq_true rfl⟩))))
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨484, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨405, of_decide_eq_true rfl⟩)
(.accept ⟨414, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨486, of_decide_eq_true rfl⟩)
(.accept ⟨495, of_decide_eq_true rfl⟩)))))
(.reject ⟨340, of_decide_eq_true rfl⟩))
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨418, of_decide_eq_true rfl⟩)
(.accept ⟨419, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨427, of_decide_eq_true rfl⟩)
(.accept ⟨428, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨436, of_decide_eq_true rfl⟩)
(.accept ⟨437, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨445, of_decide_eq_true rfl⟩)
(.accept ⟨446, of_decide_eq_true rfl⟩))))
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨499, of_decide_eq_true rfl⟩)
(.accept ⟨500, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨508, of_decide_eq_true rfl⟩)
(.accept ⟨509, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨517, of_decide_eq_true rfl⟩)
(.accept ⟨518, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨526, of_decide_eq_true rfl⟩)
(.accept ⟨527, of_decide_eq_true rfl⟩)))))
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨484, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨423, of_decide_eq_true rfl⟩)
(.accept ⟨432, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨441, of_decide_eq_true rfl⟩)
(.accept ⟨450, of_decide_eq_true rfl⟩)))
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨504, of_decide_eq_true rfl⟩)
(.accept ⟨513, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨522, of_decide_eq_true rfl⟩)
(.accept ⟨531, of_decide_eq_true rfl⟩)))))))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨454, of_decide_eq_true rfl⟩)
(.accept ⟨455, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨463, of_decide_eq_true rfl⟩)
(.accept ⟨464, of_decide_eq_true rfl⟩)))
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨535, of_decide_eq_true rfl⟩)
(.accept ⟨536, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨544, of_decide_eq_true rfl⟩)
(.accept ⟨545, of_decide_eq_true rfl⟩))))
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨484, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨253, of_decide_eq_true rfl⟩
(.accept ⟨459, of_decide_eq_true rfl⟩)
(.accept ⟨468, of_decide_eq_true rfl⟩))
(.split ⟨253, of_decide_eq_true rfl⟩
(.accept ⟨540, of_decide_eq_true rfl⟩)
(.accept ⟨549, of_decide_eq_true rfl⟩)))))
(.reject ⟨844, of_decide_eq_true rfl⟩))
(.reject ⟨843, of_decide_eq_true rfl⟩)))
(.reject ⟨439, of_decide_eq_true rfl⟩))
(.reject ⟨259, of_decide_eq_true rfl⟩)))
(.reject ⟨341, of_decide_eq_true rfl⟩)))
(.reject ⟨809, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked373 : Certificate.checkMask projection candidates clauses 97193129671253079744047216267620224783596660822966634384761707844609117309136322145 22770700701891129964253892942971819958495476256713485760213045981954433145015189914 cert373 = true := by
  decide +kernel
/-- The coverage subtree at node 374; `checked374` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert374 : Certificate 276 1228 1498 := (.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨194, of_decide_eq_true rfl⟩
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨560, of_decide_eq_true rfl⟩)
(.accept ⟨561, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨569, of_decide_eq_true rfl⟩)
(.accept ⟨570, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨587, of_decide_eq_true rfl⟩)
(.accept ⟨588, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨597, of_decide_eq_true rfl⟩)
(.accept ⟨598, of_decide_eq_true rfl⟩))))
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨617, of_decide_eq_true rfl⟩)
(.accept ⟨618, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨626, of_decide_eq_true rfl⟩)
(.accept ⟨627, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨644, of_decide_eq_true rfl⟩)
(.accept ⟨645, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨654, of_decide_eq_true rfl⟩)
(.accept ⟨655, of_decide_eq_true rfl⟩)))))
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨484, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨566, of_decide_eq_true rfl⟩)
(.accept ⟨575, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨594, of_decide_eq_true rfl⟩)
(.accept ⟨604, of_decide_eq_true rfl⟩)))
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨623, of_decide_eq_true rfl⟩)
(.accept ⟨632, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨651, of_decide_eq_true rfl⟩)
(.accept ⟨661, of_decide_eq_true rfl⟩))))))
(.reject ⟨338, of_decide_eq_true rfl⟩))
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨674, of_decide_eq_true rfl⟩)
(.accept ⟨675, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨683, of_decide_eq_true rfl⟩)
(.accept ⟨684, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨692, of_decide_eq_true rfl⟩)
(.accept ⟨693, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨701, of_decide_eq_true rfl⟩)
(.accept ⟨702, of_decide_eq_true rfl⟩))))
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨719, of_decide_eq_true rfl⟩)
(.accept ⟨720, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨729, of_decide_eq_true rfl⟩)
(.accept ⟨730, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨739, of_decide_eq_true rfl⟩)
(.accept ⟨740, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨749, of_decide_eq_true rfl⟩)
(.accept ⟨750, of_decide_eq_true rfl⟩)))))
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨769, of_decide_eq_true rfl⟩)
(.accept ⟨770, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨778, of_decide_eq_true rfl⟩)
(.accept ⟨779, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨787, of_decide_eq_true rfl⟩)
(.accept ⟨788, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨798, of_decide_eq_true rfl⟩)
(.accept ⟨799, of_decide_eq_true rfl⟩))))
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨818, of_decide_eq_true rfl⟩)
(.accept ⟨819, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨828, of_decide_eq_true rfl⟩)
(.accept ⟨829, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨838, of_decide_eq_true rfl⟩)
(.accept ⟨839, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨850, of_decide_eq_true rfl⟩)
(.accept ⟨851, of_decide_eq_true rfl⟩))))))
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨484, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨680, of_decide_eq_true rfl⟩)
(.accept ⟨689, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨698, of_decide_eq_true rfl⟩)
(.accept ⟨707, of_decide_eq_true rfl⟩)))
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨726, of_decide_eq_true rfl⟩)
(.accept ⟨736, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨746, of_decide_eq_true rfl⟩)
(.accept ⟨756, of_decide_eq_true rfl⟩))))
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨775, of_decide_eq_true rfl⟩)
(.accept ⟨784, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨795, of_decide_eq_true rfl⟩)
(.accept ⟨806, of_decide_eq_true rfl⟩)))
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨825, of_decide_eq_true rfl⟩)
(.accept ⟨835, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨847, of_decide_eq_true rfl⟩)
(.accept ⟨860, of_decide_eq_true rfl⟩))))))))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨578, of_decide_eq_true rfl⟩)
(.accept ⟨579, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨607, of_decide_eq_true rfl⟩)
(.accept ⟨608, of_decide_eq_true rfl⟩)))
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨635, of_decide_eq_true rfl⟩)
(.accept ⟨636, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨664, of_decide_eq_true rfl⟩)
(.accept ⟨665, of_decide_eq_true rfl⟩))))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨710, of_decide_eq_true rfl⟩)
(.accept ⟨711, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨759, of_decide_eq_true rfl⟩)
(.accept ⟨760, of_decide_eq_true rfl⟩)))
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨809, of_decide_eq_true rfl⟩)
(.accept ⟨810, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨863, of_decide_eq_true rfl⟩)
(.accept ⟨864, of_decide_eq_true rfl⟩)))))
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨484, of_decide_eq_true rfl⟩)
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.accept ⟨584, of_decide_eq_true rfl⟩)
(.accept ⟨614, of_decide_eq_true rfl⟩))
(.split ⟨104, of_decide_eq_true rfl⟩
(.accept ⟨641, of_decide_eq_true rfl⟩)
(.accept ⟨671, of_decide_eq_true rfl⟩)))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.accept ⟨716, of_decide_eq_true rfl⟩)
(.accept ⟨766, of_decide_eq_true rfl⟩))
(.split ⟨104, of_decide_eq_true rfl⟩
(.accept ⟨815, of_decide_eq_true rfl⟩)
(.accept ⟨870, of_decide_eq_true rfl⟩))))))
(.reject ⟨844, of_decide_eq_true rfl⟩))
(.reject ⟨843, of_decide_eq_true rfl⟩)))
(.split ⟨58, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨194, of_decide_eq_true rfl⟩
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨562, of_decide_eq_true rfl⟩)
(.accept ⟨563, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨571, of_decide_eq_true rfl⟩)
(.accept ⟨572, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨589, of_decide_eq_true rfl⟩)
(.accept ⟨590, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨599, of_decide_eq_true rfl⟩)
(.accept ⟨600, of_decide_eq_true rfl⟩))))
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨619, of_decide_eq_true rfl⟩)
(.accept ⟨620, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨628, of_decide_eq_true rfl⟩)
(.accept ⟨629, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨646, of_decide_eq_true rfl⟩)
(.accept ⟨647, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨656, of_decide_eq_true rfl⟩)
(.accept ⟨657, of_decide_eq_true rfl⟩)))))
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨484, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨567, of_decide_eq_true rfl⟩)
(.accept ⟨576, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨595, of_decide_eq_true rfl⟩)
(.accept ⟨605, of_decide_eq_true rfl⟩)))
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨624, of_decide_eq_true rfl⟩)
(.accept ⟨633, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨652, of_decide_eq_true rfl⟩)
(.accept ⟨662, of_decide_eq_true rfl⟩))))))
(.reject ⟨338, of_decide_eq_true rfl⟩))
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨676, of_decide_eq_true rfl⟩)
(.accept ⟨677, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨685, of_decide_eq_true rfl⟩)
(.accept ⟨686, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨694, of_decide_eq_true rfl⟩)
(.accept ⟨695, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨703, of_decide_eq_true rfl⟩)
(.accept ⟨704, of_decide_eq_true rfl⟩))))
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨721, of_decide_eq_true rfl⟩)
(.accept ⟨722, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨731, of_decide_eq_true rfl⟩)
(.accept ⟨732, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨741, of_decide_eq_true rfl⟩)
(.accept ⟨742, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨751, of_decide_eq_true rfl⟩)
(.accept ⟨752, of_decide_eq_true rfl⟩)))))
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨771, of_decide_eq_true rfl⟩)
(.accept ⟨772, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨780, of_decide_eq_true rfl⟩)
(.accept ⟨781, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨789, of_decide_eq_true rfl⟩)
(.accept ⟨790, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨800, of_decide_eq_true rfl⟩)
(.accept ⟨801, of_decide_eq_true rfl⟩))))
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨820, of_decide_eq_true rfl⟩)
(.accept ⟨821, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨830, of_decide_eq_true rfl⟩)
(.accept ⟨831, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨840, of_decide_eq_true rfl⟩)
(.accept ⟨841, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨852, of_decide_eq_true rfl⟩)
(.accept ⟨853, of_decide_eq_true rfl⟩))))))
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨484, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨681, of_decide_eq_true rfl⟩)
(.accept ⟨690, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨699, of_decide_eq_true rfl⟩)
(.accept ⟨708, of_decide_eq_true rfl⟩)))
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨727, of_decide_eq_true rfl⟩)
(.accept ⟨737, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨747, of_decide_eq_true rfl⟩)
(.accept ⟨757, of_decide_eq_true rfl⟩))))
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨776, of_decide_eq_true rfl⟩)
(.accept ⟨785, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨796, of_decide_eq_true rfl⟩)
(.accept ⟨807, of_decide_eq_true rfl⟩)))
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨826, of_decide_eq_true rfl⟩)
(.accept ⟨836, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨848, of_decide_eq_true rfl⟩)
(.accept ⟨861, of_decide_eq_true rfl⟩))))))))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨580, of_decide_eq_true rfl⟩)
(.accept ⟨581, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨609, of_decide_eq_true rfl⟩)
(.accept ⟨610, of_decide_eq_true rfl⟩)))
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨637, of_decide_eq_true rfl⟩)
(.accept ⟨638, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨666, of_decide_eq_true rfl⟩)
(.accept ⟨667, of_decide_eq_true rfl⟩))))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨712, of_decide_eq_true rfl⟩)
(.accept ⟨713, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨761, of_decide_eq_true rfl⟩)
(.accept ⟨762, of_decide_eq_true rfl⟩)))
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨811, of_decide_eq_true rfl⟩)
(.accept ⟨812, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨865, of_decide_eq_true rfl⟩)
(.accept ⟨866, of_decide_eq_true rfl⟩)))))
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨484, of_decide_eq_true rfl⟩)
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.accept ⟨585, of_decide_eq_true rfl⟩)
(.accept ⟨615, of_decide_eq_true rfl⟩))
(.split ⟨104, of_decide_eq_true rfl⟩
(.accept ⟨642, of_decide_eq_true rfl⟩)
(.accept ⟨672, of_decide_eq_true rfl⟩)))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.accept ⟨717, of_decide_eq_true rfl⟩)
(.accept ⟨767, of_decide_eq_true rfl⟩))
(.split ⟨104, of_decide_eq_true rfl⟩
(.accept ⟨816, of_decide_eq_true rfl⟩)
(.accept ⟨871, of_decide_eq_true rfl⟩))))))
(.reject ⟨844, of_decide_eq_true rfl⟩))
(.reject ⟨843, of_decide_eq_true rfl⟩)))
(.reject ⟨439, of_decide_eq_true rfl⟩))
(.reject ⟨259, of_decide_eq_true rfl⟩)))
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨194, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨873, of_decide_eq_true rfl⟩)
(.accept ⟨874, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨882, of_decide_eq_true rfl⟩)
(.accept ⟨883, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨900, of_decide_eq_true rfl⟩)
(.accept ⟨901, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨910, of_decide_eq_true rfl⟩)
(.accept ⟨911, of_decide_eq_true rfl⟩))))
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨930, of_decide_eq_true rfl⟩)
(.accept ⟨931, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨939, of_decide_eq_true rfl⟩)
(.accept ⟨940, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨957, of_decide_eq_true rfl⟩)
(.accept ⟨958, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨967, of_decide_eq_true rfl⟩)
(.accept ⟨968, of_decide_eq_true rfl⟩)))))
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨484, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨879, of_decide_eq_true rfl⟩)
(.accept ⟨888, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨907, of_decide_eq_true rfl⟩)
(.accept ⟨917, of_decide_eq_true rfl⟩)))
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨936, of_decide_eq_true rfl⟩)
(.accept ⟨945, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨964, of_decide_eq_true rfl⟩)
(.accept ⟨974, of_decide_eq_true rfl⟩))))))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨891, of_decide_eq_true rfl⟩)
(.accept ⟨892, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨920, of_decide_eq_true rfl⟩)
(.accept ⟨921, of_decide_eq_true rfl⟩)))
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨948, of_decide_eq_true rfl⟩)
(.accept ⟨949, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨977, of_decide_eq_true rfl⟩)
(.accept ⟨978, of_decide_eq_true rfl⟩))))
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨484, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.accept ⟨897, of_decide_eq_true rfl⟩)
(.accept ⟨927, of_decide_eq_true rfl⟩))
(.split ⟨104, of_decide_eq_true rfl⟩
(.accept ⟨954, of_decide_eq_true rfl⟩)
(.accept ⟨984, of_decide_eq_true rfl⟩)))))
(.reject ⟨843, of_decide_eq_true rfl⟩)))
(.split ⟨58, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨194, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨875, of_decide_eq_true rfl⟩)
(.accept ⟨876, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨884, of_decide_eq_true rfl⟩)
(.accept ⟨885, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨902, of_decide_eq_true rfl⟩)
(.accept ⟨903, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨912, of_decide_eq_true rfl⟩)
(.accept ⟨913, of_decide_eq_true rfl⟩))))
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨932, of_decide_eq_true rfl⟩)
(.accept ⟨933, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨941, of_decide_eq_true rfl⟩)
(.accept ⟨942, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨959, of_decide_eq_true rfl⟩)
(.accept ⟨960, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨969, of_decide_eq_true rfl⟩)
(.accept ⟨970, of_decide_eq_true rfl⟩)))))
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨484, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨880, of_decide_eq_true rfl⟩)
(.accept ⟨889, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨908, of_decide_eq_true rfl⟩)
(.accept ⟨918, of_decide_eq_true rfl⟩)))
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨937, of_decide_eq_true rfl⟩)
(.accept ⟨946, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨965, of_decide_eq_true rfl⟩)
(.accept ⟨975, of_decide_eq_true rfl⟩))))))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨893, of_decide_eq_true rfl⟩)
(.accept ⟨894, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨922, of_decide_eq_true rfl⟩)
(.accept ⟨923, of_decide_eq_true rfl⟩)))
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨950, of_decide_eq_true rfl⟩)
(.accept ⟨951, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨979, of_decide_eq_true rfl⟩)
(.accept ⟨980, of_decide_eq_true rfl⟩))))
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨484, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.accept ⟨898, of_decide_eq_true rfl⟩)
(.accept ⟨928, of_decide_eq_true rfl⟩))
(.split ⟨104, of_decide_eq_true rfl⟩
(.accept ⟨955, of_decide_eq_true rfl⟩)
(.accept ⟨985, of_decide_eq_true rfl⟩)))))
(.reject ⟨843, of_decide_eq_true rfl⟩)))
(.reject ⟨439, of_decide_eq_true rfl⟩))
(.reject ⟨259, of_decide_eq_true rfl⟩)))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨340, of_decide_eq_true rfl⟩)))
(.reject ⟨339, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked374 : Certificate.checkMask projection candidates clauses 97193129671253079744047216267620224783596660822966634384761707844609117309136322147 22770700701891129964253892942971819958495476256713485760213045981954433145015189912 cert374 = true := by
  decide +kernel
/-- The coverage subtree at node 372; `checked372` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert372 : Certificate 276 1228 1498 := .split ⟨1, of_decide_eq_true rfl⟩ cert373 cert374
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked372 : Certificate.checkMask projection candidates clauses 97193129671253079744047216267620224783596660822966634384761707844609117309136322145 22770700701891129964253892942971819958495476256713485760213045981954433145015189912 cert372 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97193129671253079744047216267620224783596660822966634384761707844609117309136322145 22770700701891129964253892942971819958495476256713485760213045981954433145015189912 97193129671253079744047216267620224783596660822966634384761707844609117309136322147 22770700701891129964253892942971819958495476256713485760213045981954433145015189914 ⟨1, of_decide_eq_true rfl⟩ cert373 cert374 (by decide +kernel) checked373 checked374
/-- The coverage subtree at node 375; `checked375` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert375 : Certificate 276 1228 1498 := (.split ⟨194, of_decide_eq_true rfl⟩
(.reject ⟨3, of_decide_eq_true rfl⟩)
(.split ⟨248, of_decide_eq_true rfl⟩
(.reject ⟨4, of_decide_eq_true rfl⟩)
(.split ⟨253, of_decide_eq_true rfl⟩
(.reject ⟨5, of_decide_eq_true rfl⟩)
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨90, of_decide_eq_true rfl⟩)
(.accept ⟨91, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨189, of_decide_eq_true rfl⟩)
(.accept ⟨190, of_decide_eq_true rfl⟩)))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨288, of_decide_eq_true rfl⟩)
(.accept ⟨289, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨389, of_decide_eq_true rfl⟩)
(.accept ⟨390, of_decide_eq_true rfl⟩))))
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨484, of_decide_eq_true rfl⟩)
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.accept ⟨96, of_decide_eq_true rfl⟩)
(.accept ⟨195, of_decide_eq_true rfl⟩))
(.split ⟨17, of_decide_eq_true rfl⟩
(.accept ⟨294, of_decide_eq_true rfl⟩)
(.accept ⟨395, of_decide_eq_true rfl⟩)))))
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨470, of_decide_eq_true rfl⟩)
(.accept ⟨471, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨551, of_decide_eq_true rfl⟩)
(.accept ⟨552, of_decide_eq_true rfl⟩)))
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨484, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.accept ⟨476, of_decide_eq_true rfl⟩)
(.accept ⟨557, of_decide_eq_true rfl⟩))))
(.reject ⟨341, of_decide_eq_true rfl⟩)))
(.split ⟨58, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨92, of_decide_eq_true rfl⟩)
(.accept ⟨93, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨191, of_decide_eq_true rfl⟩)
(.accept ⟨192, of_decide_eq_true rfl⟩)))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨290, of_decide_eq_true rfl⟩)
(.accept ⟨291, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨391, of_decide_eq_true rfl⟩)
(.accept ⟨392, of_decide_eq_true rfl⟩))))
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨484, of_decide_eq_true rfl⟩)
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.accept ⟨97, of_decide_eq_true rfl⟩)
(.accept ⟨196, of_decide_eq_true rfl⟩))
(.split ⟨17, of_decide_eq_true rfl⟩
(.accept ⟨295, of_decide_eq_true rfl⟩)
(.accept ⟨396, of_decide_eq_true rfl⟩)))))
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨472, of_decide_eq_true rfl⟩)
(.accept ⟨473, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨553, of_decide_eq_true rfl⟩)
(.accept ⟨554, of_decide_eq_true rfl⟩)))
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨484, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.accept ⟨477, of_decide_eq_true rfl⟩)
(.accept ⟨558, of_decide_eq_true rfl⟩))))
(.reject ⟨341, of_decide_eq_true rfl⟩)))
(.reject ⟨439, of_decide_eq_true rfl⟩))
(.reject ⟨259, of_decide_eq_true rfl⟩)))
(.reject ⟨843, of_decide_eq_true rfl⟩))
(.reject ⟨809, of_decide_eq_true rfl⟩))
(.reject ⟨339, of_decide_eq_true rfl⟩)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked375 : Certificate.checkMask projection candidates clauses 97193129671253079744047216267620224783596660822966634384761707844609117309136322153 22770700701891129964253892942971819958495476256713485760213045981954433145015189904 cert375 = true := by
  decide +kernel
/-- The coverage subtree at node 371; `checked371` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert371 : Certificate 276 1228 1498 := .split ⟨3, of_decide_eq_true rfl⟩ cert372 cert375
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked371 : Certificate.checkMask projection candidates clauses 97193129671253079744047216267620224783596660822966634384761707844609117309136322145 22770700701891129964253892942971819958495476256713485760213045981954433145015189904 cert371 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97193129671253079744047216267620224783596660822966634384761707844609117309136322145 22770700701891129964253892942971819958495476256713485760213045981954433145015189904 97193129671253079744047216267620224783596660822966634384761707844609117309136322153 22770700701891129964253892942971819958495476256713485760213045981954433145015189912 ⟨3, of_decide_eq_true rfl⟩ cert372 cert375 (by decide +kernel) checked372 checked375
/-- The coverage subtree at node 376; `checked376` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert376 : Certificate 276 1228 1498 := (.reject ⟨946, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked376 : Certificate.checkMask projection candidates clauses 97193129671253079744047216267620224783596660822966796644038537057972508887146610273 22770700701891129964253892942971819958495476256713323500936216768591041567004901776 cert376 = true := by
  decide +kernel
/-- The coverage subtree at node 370; `checked370` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert370 : Certificate 276 1228 1498 := .split ⟨107, of_decide_eq_true rfl⟩ cert371 cert376
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked370 : Certificate.checkMask projection candidates clauses 97193129671253079744047216267620224783596660822966634384761707844609117309136322145 22770700701891129964253892942971819958495476256713323500936216768591041567004901776 cert370 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97193129671253079744047216267620224783596660822966634384761707844609117309136322145 22770700701891129964253892942971819958495476256713323500936216768591041567004901776 97193129671253079744047216267620224783596660822966796644038537057972508887146610273 22770700701891129964253892942971819958495476256713485760213045981954433145015189904 ⟨107, of_decide_eq_true rfl⟩ cert371 cert376 (by decide +kernel) checked371 checked376
/-- The coverage subtree at node 377; `checked377` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert377 : Certificate 276 1228 1498 := (.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨314, of_decide_eq_true rfl⟩)
(.split ⟨247, of_decide_eq_true rfl⟩
(.reject ⟨315, of_decide_eq_true rfl⟩)
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.reject ⟨319, of_decide_eq_true rfl⟩)
(.split ⟨58, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.reject ⟨320, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨194, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨321, of_decide_eq_true rfl⟩)
(.accept ⟨322, of_decide_eq_true rfl⟩))
(.reject ⟨809, of_decide_eq_true rfl⟩))
(.reject ⟨309, of_decide_eq_true rfl⟩))
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨793, of_decide_eq_true rfl⟩)
(.accept ⟨794, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨804, of_decide_eq_true rfl⟩)
(.accept ⟨805, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨845, of_decide_eq_true rfl⟩)
(.accept ⟨846, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨857, of_decide_eq_true rfl⟩)
(.accept ⟨858, of_decide_eq_true rfl⟩)))))
(.reject ⟨844, of_decide_eq_true rfl⟩))
(.reject ⟨439, of_decide_eq_true rfl⟩))
(.reject ⟨340, of_decide_eq_true rfl⟩)))
(.reject ⟨259, of_decide_eq_true rfl⟩)))
(.reject ⟨5, of_decide_eq_true rfl⟩))
(.reject ⟨317, of_decide_eq_true rfl⟩))
(.reject ⟨316, of_decide_eq_true rfl⟩))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked377 : Certificate.checkMask projection candidates clauses 97193129671253079744047216267620224783596660822966634384761745623540980266298031713 22770700701891129964253892942971819958495476256713323500936178989659178609843192208 cert377 = true := by
  decide +kernel
/-- The coverage subtree at node 369; `checked369` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert369 : Certificate 276 1228 1498 := .split ⟨75, of_decide_eq_true rfl⟩ cert370 cert377
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked369 : Certificate.checkMask projection candidates clauses 97193129671253079744047216267620224783596660822966634384761707844609117309136322145 22770700701891129964253892942971819958495476256713323500936178989659178609843192208 cert369 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97193129671253079744047216267620224783596660822966634384761707844609117309136322145 22770700701891129964253892942971819958495476256713323500936178989659178609843192208 97193129671253079744047216267620224783596660822966634384761745623540980266298031713 22770700701891129964253892942971819958495476256713323500936216768591041567004901776 ⟨75, of_decide_eq_true rfl⟩ cert370 cert377 (by decide +kernel) checked370 checked377
/-- The coverage subtree at node 378; `checked378` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert378 : Certificate 276 1228 1498 := (.reject ⟨743, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked378 : Certificate.checkMask projection candidates clauses 97194056007966978273610604835500294286859486982843959509274023505281180614173441633 22769774365177231434690504375091750455232650096835998376423863328987115304806072720 cert378 = true := by
  decide +kernel
/-- The coverage subtree at node 368; `checked368` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert368 : Certificate 276 1228 1498 := .split ⟨259, of_decide_eq_true rfl⟩ cert369 cert378
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked368 : Certificate.checkMask projection candidates clauses 97193129671253079744047216267620224783596660822966634384761707844609117309136322145 22769774365177231434690504375091750455232650096835998376423863328987115304806072720 cert368 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97193129671253079744047216267620224783596660822966634384761707844609117309136322145 22769774365177231434690504375091750455232650096835998376423863328987115304806072720 97194056007966978273610604835500294286859486982843959509274023505281180614173441633 22770700701891129964253892942971819958495476256713323500936178989659178609843192208 ⟨259, of_decide_eq_true rfl⟩ cert369 cert378 (by decide +kernel) checked369 checked378
/-- The coverage subtree at node 379; `checked379` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert379 : Certificate 276 1228 1498 := (.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨968, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨970, of_decide_eq_true rfl⟩)
(.split ⟨247, of_decide_eq_true rfl⟩
(.reject ⟨974, of_decide_eq_true rfl⟩)
(.split ⟨253, of_decide_eq_true rfl⟩
(.reject ⟨975, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨259, of_decide_eq_true rfl⟩
(.reject ⟨976, of_decide_eq_true rfl⟩)
(.split ⟨269, of_decide_eq_true rfl⟩
(.reject ⟨977, of_decide_eq_true rfl⟩)
(.split ⟨205, of_decide_eq_true rfl⟩
(.reject ⟨1156, of_decide_eq_true rfl⟩)
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨194, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨988, of_decide_eq_true rfl⟩)
(.accept ⟨989, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨997, of_decide_eq_true rfl⟩)
(.accept ⟨998, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1006, of_decide_eq_true rfl⟩)
(.accept ⟨1007, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1015, of_decide_eq_true rfl⟩)
(.accept ⟨1016, of_decide_eq_true rfl⟩))))
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1042, of_decide_eq_true rfl⟩)
(.accept ⟨1043, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1052, of_decide_eq_true rfl⟩)
(.accept ⟨1053, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1062, of_decide_eq_true rfl⟩)
(.accept ⟨1063, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1072, of_decide_eq_true rfl⟩)
(.accept ⟨1073, of_decide_eq_true rfl⟩)))))
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1102, of_decide_eq_true rfl⟩)
(.accept ⟨1103, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1111, of_decide_eq_true rfl⟩)
(.accept ⟨1112, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1120, of_decide_eq_true rfl⟩)
(.accept ⟨1121, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1129, of_decide_eq_true rfl⟩)
(.accept ⟨1130, of_decide_eq_true rfl⟩))))
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1156, of_decide_eq_true rfl⟩)
(.accept ⟨1157, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1166, of_decide_eq_true rfl⟩)
(.accept ⟨1167, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1176, of_decide_eq_true rfl⟩)
(.accept ⟨1177, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1186, of_decide_eq_true rfl⟩)
(.accept ⟨1187, of_decide_eq_true rfl⟩))))))
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨484, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨994, of_decide_eq_true rfl⟩)
(.accept ⟨1003, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨1012, of_decide_eq_true rfl⟩)
(.accept ⟨1021, of_decide_eq_true rfl⟩)))
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨1049, of_decide_eq_true rfl⟩)
(.accept ⟨1059, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨1069, of_decide_eq_true rfl⟩)
(.accept ⟨1079, of_decide_eq_true rfl⟩))))
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨1108, of_decide_eq_true rfl⟩)
(.accept ⟨1117, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨1126, of_decide_eq_true rfl⟩)
(.accept ⟨1135, of_decide_eq_true rfl⟩)))
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨1163, of_decide_eq_true rfl⟩)
(.accept ⟨1173, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨1183, of_decide_eq_true rfl⟩)
(.accept ⟨1193, of_decide_eq_true rfl⟩)))))))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1024, of_decide_eq_true rfl⟩)
(.accept ⟨1025, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1082, of_decide_eq_true rfl⟩)
(.accept ⟨1083, of_decide_eq_true rfl⟩)))
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1138, of_decide_eq_true rfl⟩)
(.accept ⟨1139, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1196, of_decide_eq_true rfl⟩)
(.accept ⟨1197, of_decide_eq_true rfl⟩))))
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨484, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.accept ⟨1030, of_decide_eq_true rfl⟩)
(.accept ⟨1089, of_decide_eq_true rfl⟩))
(.split ⟨104, of_decide_eq_true rfl⟩
(.accept ⟨1144, of_decide_eq_true rfl⟩)
(.accept ⟨1203, of_decide_eq_true rfl⟩)))))
(.reject ⟨844, of_decide_eq_true rfl⟩))
(.reject ⟨843, of_decide_eq_true rfl⟩)))
(.split ⟨58, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨194, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨990, of_decide_eq_true rfl⟩)
(.accept ⟨991, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨999, of_decide_eq_true rfl⟩)
(.accept ⟨1000, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1008, of_decide_eq_true rfl⟩)
(.accept ⟨1009, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1017, of_decide_eq_true rfl⟩)
(.accept ⟨1018, of_decide_eq_true rfl⟩))))
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1044, of_decide_eq_true rfl⟩)
(.accept ⟨1045, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1054, of_decide_eq_true rfl⟩)
(.accept ⟨1055, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1064, of_decide_eq_true rfl⟩)
(.accept ⟨1065, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1074, of_decide_eq_true rfl⟩)
(.accept ⟨1075, of_decide_eq_true rfl⟩)))))
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1104, of_decide_eq_true rfl⟩)
(.accept ⟨1105, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1113, of_decide_eq_true rfl⟩)
(.accept ⟨1114, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1122, of_decide_eq_true rfl⟩)
(.accept ⟨1123, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1131, of_decide_eq_true rfl⟩)
(.accept ⟨1132, of_decide_eq_true rfl⟩))))
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1158, of_decide_eq_true rfl⟩)
(.accept ⟨1159, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1168, of_decide_eq_true rfl⟩)
(.accept ⟨1169, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1178, of_decide_eq_true rfl⟩)
(.accept ⟨1179, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1188, of_decide_eq_true rfl⟩)
(.accept ⟨1189, of_decide_eq_true rfl⟩))))))
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨484, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨995, of_decide_eq_true rfl⟩)
(.accept ⟨1004, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨1013, of_decide_eq_true rfl⟩)
(.accept ⟨1022, of_decide_eq_true rfl⟩)))
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨1050, of_decide_eq_true rfl⟩)
(.accept ⟨1060, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨1070, of_decide_eq_true rfl⟩)
(.accept ⟨1080, of_decide_eq_true rfl⟩))))
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨1109, of_decide_eq_true rfl⟩)
(.accept ⟨1118, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨1127, of_decide_eq_true rfl⟩)
(.accept ⟨1136, of_decide_eq_true rfl⟩)))
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨1164, of_decide_eq_true rfl⟩)
(.accept ⟨1174, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨1184, of_decide_eq_true rfl⟩)
(.accept ⟨1194, of_decide_eq_true rfl⟩)))))))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1026, of_decide_eq_true rfl⟩)
(.accept ⟨1027, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1084, of_decide_eq_true rfl⟩)
(.accept ⟨1085, of_decide_eq_true rfl⟩)))
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1140, of_decide_eq_true rfl⟩)
(.accept ⟨1141, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1198, of_decide_eq_true rfl⟩)
(.accept ⟨1199, of_decide_eq_true rfl⟩))))
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨484, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.accept ⟨1031, of_decide_eq_true rfl⟩)
(.accept ⟨1090, of_decide_eq_true rfl⟩))
(.split ⟨104, of_decide_eq_true rfl⟩
(.accept ⟨1145, of_decide_eq_true rfl⟩)
(.accept ⟨1204, of_decide_eq_true rfl⟩)))))
(.reject ⟨844, of_decide_eq_true rfl⟩))
(.reject ⟨843, of_decide_eq_true rfl⟩)))
(.reject ⟨439, of_decide_eq_true rfl⟩))
(.reject ⟨259, of_decide_eq_true rfl⟩)))
(.split ⟨194, of_decide_eq_true rfl⟩
(.reject ⟨3, of_decide_eq_true rfl⟩)
(.split ⟨248, of_decide_eq_true rfl⟩
(.reject ⟨4, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1033, of_decide_eq_true rfl⟩)
(.accept ⟨1034, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1092, of_decide_eq_true rfl⟩)
(.accept ⟨1093, of_decide_eq_true rfl⟩)))
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1147, of_decide_eq_true rfl⟩)
(.accept ⟨1148, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1206, of_decide_eq_true rfl⟩)
(.accept ⟨1207, of_decide_eq_true rfl⟩))))
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨484, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.accept ⟨1039, of_decide_eq_true rfl⟩)
(.accept ⟨1099, of_decide_eq_true rfl⟩))
(.split ⟨104, of_decide_eq_true rfl⟩
(.accept ⟨1153, of_decide_eq_true rfl⟩)
(.accept ⟨1213, of_decide_eq_true rfl⟩)))))
(.split ⟨58, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1035, of_decide_eq_true rfl⟩)
(.accept ⟨1036, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1094, of_decide_eq_true rfl⟩)
(.accept ⟨1095, of_decide_eq_true rfl⟩)))
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1149, of_decide_eq_true rfl⟩)
(.accept ⟨1150, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1208, of_decide_eq_true rfl⟩)
(.accept ⟨1209, of_decide_eq_true rfl⟩))))
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨484, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.accept ⟨1040, of_decide_eq_true rfl⟩)
(.accept ⟨1100, of_decide_eq_true rfl⟩))
(.split ⟨104, of_decide_eq_true rfl⟩
(.accept ⟨1154, of_decide_eq_true rfl⟩)
(.accept ⟨1214, of_decide_eq_true rfl⟩)))))
(.reject ⟨439, of_decide_eq_true rfl⟩))
(.reject ⟨259, of_decide_eq_true rfl⟩)))
(.reject ⟨843, of_decide_eq_true rfl⟩))))))))
(.reject ⟨946, of_decide_eq_true rfl⟩))
(.reject ⟨317, of_decide_eq_true rfl⟩))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked379 : Certificate.checkMask projection candidates clauses 97193129671253083114040549661450199116973546700420468589404760662180677447087603297 22769774365177228064697170981261776121855764219382164171780810511415555166854791568 cert379 = true := by
  decide +kernel
/-- The coverage subtree at node 367; `checked367` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert367 : Certificate 276 1228 1498 := .split ⟨221, of_decide_eq_true rfl⟩ cert368 cert379
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked367 : Certificate.checkMask projection candidates clauses 97193129671253079744047216267620224783596660822966634384761707844609117309136322145 22769774365177228064697170981261776121855764219382164171780810511415555166854791568 cert367 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97193129671253079744047216267620224783596660822966634384761707844609117309136322145 22769774365177228064697170981261776121855764219382164171780810511415555166854791568 97193129671253083114040549661450199116973546700420468589404760662180677447087603297 22769774365177231434690504375091750455232650096835998376423863328987115304806072720 ⟨221, of_decide_eq_true rfl⟩ cert368 cert379 (by decide +kernel) checked368 checked379
/-- The coverage subtree at node 380; `checked380` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert380 : Certificate 276 1228 1498 := (.reject ⟨160, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked380 : Certificate.checkMask projection candidates clauses 97193129671253079744047216267620224783596660822966634384761707844609119508159577697 22769774365177228064697170981261776121855764219382164171780810511415552967831536016 cert380 = true := by
  decide +kernel
/-- The coverage subtree at node 366; `checked366` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert366 : Certificate 276 1228 1498 := .split ⟨41, of_decide_eq_true rfl⟩ cert367 cert380
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked366 : Certificate.checkMask projection candidates clauses 97193129671253079744047216267620224783596660822966634384761707844609117309136322145 22769774365177228064697170981261776121855764219382164171780810511415552967831536016 cert366 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97193129671253079744047216267620224783596660822966634384761707844609117309136322145 22769774365177228064697170981261776121855764219382164171780810511415552967831536016 97193129671253079744047216267620224783596660822966634384761707844609119508159577697 22769774365177228064697170981261776121855764219382164171780810511415555166854791568 ⟨41, of_decide_eq_true rfl⟩ cert367 cert380 (by decide +kernel) checked367 checked380
/-- The coverage subtree at node 381; `checked381` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert381 : Certificate 276 1228 1498 := (.reject ⟨201, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked381 : Certificate.checkMask projection candidates clauses 97193129671253079744047216267620224783597009272110361425748294340207127439784853089 22769774365177228064697170981261776121855415770238437130794224015817542837183005072 cert381 = true := by
  decide +kernel
/-- The coverage subtree at node 365; `checked365` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert365 : Certificate 276 1228 1498 := .split ⟨138, of_decide_eq_true rfl⟩ cert366 cert381
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked365 : Certificate.checkMask projection candidates clauses 97193129671253079744047216267620224783596660822966634384761707844609117309136322145 22769774365177228064697170981261776121855415770238437130794224015817542837183005072 cert365 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97193129671253079744047216267620224783596660822966634384761707844609117309136322145 22769774365177228064697170981261776121855415770238437130794224015817542837183005072 97193129671253079744047216267620224783597009272110361425748294340207127439784853089 22769774365177228064697170981261776121855764219382164171780810511415552967831536016 ⟨138, of_decide_eq_true rfl⟩ cert366 cert381 (by decide +kernel) checked366 checked381
/-- The coverage subtree at node 382; `checked382` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert382 : Certificate 276 1228 1498 := (.reject ⟨208, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked382 : Certificate.checkMask projection candidates clauses 97193129671253079744047216267620224783596660822966634384764125696248346567485734497 22769774365177228064697170981261776121855415770238437130791806164178313578833592720 cert382 = true := by
  decide +kernel
/-- The coverage subtree at node 364; `checked364` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert364 : Certificate 276 1228 1498 := .split ⟨81, of_decide_eq_true rfl⟩ cert365 cert382
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked364 : Certificate.checkMask projection candidates clauses 97193129671253079744047216267620224783596660822966634384761707844609117309136322145 22769774365177228064697170981261776121855415770238437130791806164178313578833592720 cert364 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97193129671253079744047216267620224783596660822966634384761707844609117309136322145 22769774365177228064697170981261776121855415770238437130791806164178313578833592720 97193129671253079744047216267620224783596660822966634384764125696248346567485734497 22769774365177228064697170981261776121855415770238437130794224015817542837183005072 ⟨81, of_decide_eq_true rfl⟩ cert365 cert382 (by decide +kernel) checked365 checked382
/-- The coverage subtree at node 383; `checked383` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert383 : Certificate 276 1228 1498 := (.split ⟨3, of_decide_eq_true rfl⟩
(.reject ⟨224, of_decide_eq_true rfl⟩)
(.split ⟨194, of_decide_eq_true rfl⟩
(.reject ⟨3, of_decide_eq_true rfl⟩)
(.split ⟨248, of_decide_eq_true rfl⟩
(.reject ⟨4, of_decide_eq_true rfl⟩)
(.split ⟨253, of_decide_eq_true rfl⟩
(.reject ⟨5, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨225, of_decide_eq_true rfl⟩)
(.split ⟨221, of_decide_eq_true rfl⟩
(.reject ⟨228, of_decide_eq_true rfl⟩)
(.split ⟨264, of_decide_eq_true rfl⟩
(.reject ⟨229, of_decide_eq_true rfl⟩)
(.split ⟨268, of_decide_eq_true rfl⟩
(.reject ⟨230, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨318, of_decide_eq_true rfl⟩)
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨809, of_decide_eq_true rfl⟩)
(.split ⟨247, of_decide_eq_true rfl⟩
(.reject ⟨338, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨970, of_decide_eq_true rfl⟩)
(.split ⟨259, of_decide_eq_true rfl⟩
(.reject ⟨976, of_decide_eq_true rfl⟩)
(.split ⟨269, of_decide_eq_true rfl⟩
(.reject ⟨977, of_decide_eq_true rfl⟩)
(.split ⟨204, of_decide_eq_true rfl⟩
(.reject ⟨1153, of_decide_eq_true rfl⟩)
(.split ⟨205, of_decide_eq_true rfl⟩
(.reject ⟨1156, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨81, of_decide_eq_true rfl⟩
(.split ⟨138, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨95, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1216, of_decide_eq_true rfl⟩)
(.accept ⟨1217, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨484, of_decide_eq_true rfl⟩)
(.accept ⟨1223, of_decide_eq_true rfl⟩)))
(.split ⟨58, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1218, of_decide_eq_true rfl⟩)
(.accept ⟨1219, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨484, of_decide_eq_true rfl⟩)
(.accept ⟨1224, of_decide_eq_true rfl⟩)))
(.reject ⟨439, of_decide_eq_true rfl⟩))
(.reject ⟨259, of_decide_eq_true rfl⟩)))
(.reject ⟨946, of_decide_eq_true rfl⟩))
(.reject ⟨160, of_decide_eq_true rfl⟩))
(.reject ⟨201, of_decide_eq_true rfl⟩))
(.reject ⟨414, of_decide_eq_true rfl⟩))
(.split ⟨97, of_decide_eq_true rfl⟩
(.reject ⟨308, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.reject ⟨319, of_decide_eq_true rfl⟩)
(.split ⟨58, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨484, of_decide_eq_true rfl⟩)
(.accept ⟨1226, of_decide_eq_true rfl⟩))
(.reject ⟨439, of_decide_eq_true rfl⟩))
(.reject ⟨259, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨843, of_decide_eq_true rfl⟩)))))))))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked383 : Certificate.checkMask projection candidates clauses 97193129671253079744047216267620224783596660822966634384761707844609680259089743457 22769774365177228064697170981261776121855415770238437130791806164177750628880171408 cert383 = true := by
  decide +kernel
/-- The coverage subtree at node 363; `checked363` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert363 : Certificate 276 1228 1498 := .split ⟨49, of_decide_eq_true rfl⟩ cert364 cert383
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked363 : Certificate.checkMask projection candidates clauses 97193129671253079744047216267620224783596660822966634384761707844609117309136322145 22769774365177228064697170981261776121855415770238437130791806164177750628880171408 cert363 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97193129671253079744047216267620224783596660822966634384761707844609117309136322145 22769774365177228064697170981261776121855415770238437130791806164177750628880171408 97193129671253079744047216267620224783596660822966634384761707844609680259089743457 22769774365177228064697170981261776121855415770238437130791806164178313578833592720 ⟨49, of_decide_eq_true rfl⟩ cert364 cert383 (by decide +kernel) checked364 checked383
/-- The coverage subtree at node 384; `checked384` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert384 : Certificate 276 1228 1498 := (.reject ⟨1140, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked384 : Certificate.checkMask projection candidates clauses 97196835018108673862300770539140502796647965462475934882810970487297370529284800097 22766069018321633946443616709741498108804111130729136632742543521489497408731693456 cert384 = true := by
  decide +kernel
/-- The coverage subtree at node 362; `checked362` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert362 : Certificate 276 1228 1498 := .split ⟨261, of_decide_eq_true rfl⟩ cert363 cert384
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked362 : Certificate.checkMask projection candidates clauses 97193129671253079744047216267620224783596660822966634384761707844609117309136322145 22766069018321633946443616709741498108804111130729136632742543521489497408731693456 cert362 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97193129671253079744047216267620224783596660822966634384761707844609117309136322145 22766069018321633946443616709741498108804111130729136632742543521489497408731693456 97196835018108673862300770539140502796647965462475934882810970487297370529284800097 22769774365177228064697170981261776121855415770238437130791806164177750628880171408 ⟨261, of_decide_eq_true rfl⟩ cert363 cert384 (by decide +kernel) checked363 checked384
/-- The coverage subtree at node 385; `checked385` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert385 : Certificate 276 1228 1498 := (.reject ⟨1000, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked385 : Certificate.checkMask projection candidates clauses 97193129671253942462340565088093654128079445451148190773383229142928512624664297057 22766069018320771228150267889268068764321326502547580244121022223170102093203718544 cert385 = true := by
  decide +kernel
/-- The coverage subtree at node 361; `checked361` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert361 : Certificate 276 1228 1498 := .split ⟨229, of_decide_eq_true rfl⟩ cert362 cert385
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked361 : Certificate.checkMask projection candidates clauses 97193129671253079744047216267620224783596660822966634384761707844609117309136322145 22766069018320771228150267889268068764321326502547580244121022223170102093203718544 cert361 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97193129671253079744047216267620224783596660822966634384761707844609117309136322145 22766069018320771228150267889268068764321326502547580244121022223170102093203718544 97193129671253942462340565088093654128079445451148190773383229142928512624664297057 22766069018321633946443616709741498108804111130729136632742543521489497408731693456 ⟨229, of_decide_eq_true rfl⟩ cert362 cert385 (by decide +kernel) checked362 checked385
/-- The coverage subtree at node 386; `checked386` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert386 : Certificate 276 1228 1498 := (.reject ⟨979, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked386 : Certificate.checkMask projection candidates clauses 97193129671259981490394006831407659539458937848419085493733878231164279833360121441 22766069018313869481803477325480634008459049477095129135148851836614939568979919248 cert386 = true := by
  decide +kernel
/-- The coverage subtree at node 360; `checked360` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert360 : Certificate 276 1228 1498 := .split ⟨232, of_decide_eq_true rfl⟩ cert361 cert386
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked360 : Certificate.checkMask projection candidates clauses 97193129671253079744047216267620224783596660822966634384761707844609117309136322145 22766069018313869481803477325480634008459049477095129135148851836614939568979919248 cert360 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97193129671253079744047216267620224783596660822966634384761707844609117309136322145 22766069018313869481803477325480634008459049477095129135148851836614939568979919248 97193129671259981490394006831407659539458937848419085493733878231164279833360121441 22766069018320771228150267889268068764321326502547580244121022223170102093203718544 ⟨232, of_decide_eq_true rfl⟩ cert361 cert386 (by decide +kernel) checked361 checked386
/-- The coverage subtree at node 387; `checked387` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert387 : Certificate 276 1228 1498 := (.reject ⟨776, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked387 : Certificate.checkMask projection candidates clauses 97193129671253079744047216267811786726204896930261427763155496492561459699409272417 22766069018313869481803477325289072065850813369800335756755063188662597178706968976 cert387 = true := by
  decide +kernel
/-- The coverage subtree at node 359; `checked359` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert359 : Certificate 276 1228 1498 := .split ⟨177, of_decide_eq_true rfl⟩ cert360 cert387
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked359 : Certificate.checkMask projection candidates clauses 97193129671253079744047216267620224783596660822966634384761707844609117309136322145 22766069018313869481803477325289072065850813369800335756755063188662597178706968976 cert359 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97193129671253079744047216267620224783596660822966634384761707844609117309136322145 22766069018313869481803477325289072065850813369800335756755063188662597178706968976 97193129671253079744047216267811786726204896930261427763155496492561459699409272417 22766069018313869481803477325480634008459049477095129135148851836614939568979919248 ⟨177, of_decide_eq_true rfl⟩ cert360 cert387 (by decide +kernel) checked360 checked387
/-- The coverage subtree at node 388; `checked388` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert388 : Certificate 276 1228 1498 := (.reject ⟨204, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked388 : Certificate.checkMask projection candidates clauses 97193129671253079744047216267620224783596660822966634384761707844627131707645804129 22766069018313869481803477325289072065850813369800335756755063188644582780197486992 cert388 = true := by
  decide +kernel
/-- The coverage subtree at node 358; `checked358` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert358 : Certificate 276 1228 1498 := .split ⟨54, of_decide_eq_true rfl⟩ cert359 cert388
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked358 : Certificate.checkMask projection candidates clauses 97193129671253079744047216267620224783596660822966634384761707844609117309136322145 22766069018313869481803477325289072065850813369800335756755063188644582780197486992 cert358 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97193129671253079744047216267620224783596660822966634384761707844609117309136322145 22766069018313869481803477325289072065850813369800335756755063188644582780197486992 97193129671253079744047216267620224783596660822966634384761707844627131707645804129 22766069018313869481803477325289072065850813369800335756755063188662597178706968976 ⟨54, of_decide_eq_true rfl⟩ cert359 cert388 (by decide +kernel) checked359 checked388
/-- The coverage subtree at node 389; `checked389` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert389 : Certificate 276 1228 1498 := (.reject ⟨9, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked389 : Certificate.checkMask projection candidates clauses 97193129671253079744047216267620224783596660822966634384761707844609117309136322161 22766069018313869481803477325289072065850813369800335756755063188644582780197486976 cert389 = true := by
  decide +kernel
/-- The coverage subtree at node 357; `checked357` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert357 : Certificate 276 1228 1498 := .split ⟨4, of_decide_eq_true rfl⟩ cert358 cert389
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked357 : Certificate.checkMask projection candidates clauses 97193129671253079744047216267620224783596660822966634384761707844609117309136322145 22766069018313869481803477325289072065850813369800335756755063188644582780197486976 cert357 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97193129671253079744047216267620224783596660822966634384761707844609117309136322145 22766069018313869481803477325289072065850813369800335756755063188644582780197486976 97193129671253079744047216267620224783596660822966634384761707844609117309136322161 22766069018313869481803477325289072065850813369800335756755063188644582780197486992 ⟨4, of_decide_eq_true rfl⟩ cert358 cert389 (by decide +kernel) checked358 checked389
/-- The coverage subtree at node 390; `checked390` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert390 : Certificate 276 1228 1498 := (.reject ⟨81, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked390 : Certificate.checkMask projection candidates clauses 97193129671253079744047216267620224783596660822966634384761707844609117309153099361 22766069018313869481803477325289072065850813369800335756755063188644582780180709760 cert390 = true := by
  decide +kernel
/-- The coverage subtree at node 356; `checked356` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert356 : Certificate 276 1228 1498 := .split ⟨24, of_decide_eq_true rfl⟩ cert357 cert390
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked356 : Certificate.checkMask projection candidates clauses 97193129671253079744047216267620224783596660822966634384761707844609117309136322145 22766069018313869481803477325289072065850813369800335756755063188644582780180709760 cert356 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97193129671253079744047216267620224783596660822966634384761707844609117309136322145 22766069018313869481803477325289072065850813369800335756755063188644582780180709760 97193129671253079744047216267620224783596660822966634384761707844609117309153099361 22766069018313869481803477325289072065850813369800335756755063188644582780197486976 ⟨24, of_decide_eq_true rfl⟩ cert357 cert390 (by decide +kernel) checked357 checked390
/-- The coverage subtree at node 397; `checked397` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert397 : Certificate 276 1228 1498 := (.reject ⟨332, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked397 : Certificate.checkMask projection candidates clauses 97193129671253079744047216267620224783596660824295862380546623717512924369416666721 22766069018320771228150267889076506821713438843067285910931322049821410208297075076 cert397 = true := by
  decide +kernel
/-- The coverage subtree at node 399; `checked399` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert399 : Certificate 276 1228 1498 := (.reject ⟨104, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked399 : Certificate.checkMask projection candidates clauses 97193129671259981490394006831407659539458937849748313489518794104068086893640466017 22766069018314732200096826145762501410333946445796391190580672961585642999601250692 cert399 = true := by
  decide +kernel
/-- The coverage subtree at node 402; `checked402` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert402 : Certificate 276 1228 1498 := (.reject ⟨144, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked402 : Certificate.checkMask projection candidates clauses 97193129671260844208687355651881088883941722477929869878140315402387482209168440929 22766069922939566648336254071937392446225441921286590002276058221528622745911378308 cert402 = true := by
  decide +kernel
/-- The coverage subtree at node 405; `checked405` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert405 : Certificate 276 1228 1498 := (.reject ⟨545, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked405 : Certificate.checkMask projection candidates clauses 97193129671260844208687355651881088883941722477929869878140315402387482209185218145 22766069922939566648336254071937392446225441921286590043128079517946171817565700484 cert405 = true := by
  decide +kernel
/-- The coverage subtree at node 407; `checked407` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert407 : Certificate 276 1228 1498 := (.reject ⟨546, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked407 : Certificate.checkMask projection candidates clauses 97193129671260844208687355651881088883941722477929869917754396659519651005957193313 22766069922939566648336254072128954388833678028581383381907786908766345411066675588 cert407 = true := by
  decide +kernel
/-- The coverage subtree at node 410; `checked410` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert410 : Certificate 276 1228 1498 := (.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨259, of_decide_eq_true rfl⟩
(.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.split ⟨194, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨4, of_decide_eq_true rfl⟩)
(.accept ⟨5, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨13, of_decide_eq_true rfl⟩)
(.accept ⟨14, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨22, of_decide_eq_true rfl⟩)
(.accept ⟨23, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨31, of_decide_eq_true rfl⟩)
(.accept ⟨32, of_decide_eq_true rfl⟩))))
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨40, of_decide_eq_true rfl⟩)
(.accept ⟨41, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨49, of_decide_eq_true rfl⟩)
(.accept ⟨50, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨58, of_decide_eq_true rfl⟩)
(.accept ⟨59, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨67, of_decide_eq_true rfl⟩)
(.accept ⟨68, of_decide_eq_true rfl⟩)))))
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨103, of_decide_eq_true rfl⟩)
(.accept ⟨104, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨112, of_decide_eq_true rfl⟩)
(.accept ⟨113, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨121, of_decide_eq_true rfl⟩)
(.accept ⟨122, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨130, of_decide_eq_true rfl⟩)
(.accept ⟨131, of_decide_eq_true rfl⟩))))
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨139, of_decide_eq_true rfl⟩)
(.accept ⟨140, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨148, of_decide_eq_true rfl⟩)
(.accept ⟨149, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨157, of_decide_eq_true rfl⟩)
(.accept ⟨158, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨166, of_decide_eq_true rfl⟩)
(.accept ⟨167, of_decide_eq_true rfl⟩))))))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨202, of_decide_eq_true rfl⟩)
(.accept ⟨203, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨211, of_decide_eq_true rfl⟩)
(.accept ⟨212, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨220, of_decide_eq_true rfl⟩)
(.accept ⟨221, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨229, of_decide_eq_true rfl⟩)
(.accept ⟨230, of_decide_eq_true rfl⟩))))
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨238, of_decide_eq_true rfl⟩)
(.accept ⟨239, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨247, of_decide_eq_true rfl⟩)
(.accept ⟨248, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨256, of_decide_eq_true rfl⟩)
(.accept ⟨257, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨265, of_decide_eq_true rfl⟩)
(.accept ⟨266, of_decide_eq_true rfl⟩)))))
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨301, of_decide_eq_true rfl⟩)
(.accept ⟨302, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨310, of_decide_eq_true rfl⟩)
(.accept ⟨311, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨319, of_decide_eq_true rfl⟩)
(.accept ⟨320, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨330, of_decide_eq_true rfl⟩)
(.accept ⟨331, of_decide_eq_true rfl⟩))))
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨339, of_decide_eq_true rfl⟩)
(.accept ⟨340, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨348, of_decide_eq_true rfl⟩)
(.accept ⟨349, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨357, of_decide_eq_true rfl⟩)
(.accept ⟨358, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨366, of_decide_eq_true rfl⟩)
(.accept ⟨367, of_decide_eq_true rfl⟩)))))))
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨484, of_decide_eq_true rfl⟩)
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨8, of_decide_eq_true rfl⟩)
(.accept ⟨17, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨26, of_decide_eq_true rfl⟩)
(.accept ⟨35, of_decide_eq_true rfl⟩)))
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨44, of_decide_eq_true rfl⟩)
(.accept ⟨53, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨62, of_decide_eq_true rfl⟩)
(.accept ⟨71, of_decide_eq_true rfl⟩))))
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨107, of_decide_eq_true rfl⟩)
(.accept ⟨116, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨125, of_decide_eq_true rfl⟩)
(.accept ⟨134, of_decide_eq_true rfl⟩)))
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨143, of_decide_eq_true rfl⟩)
(.accept ⟨152, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨161, of_decide_eq_true rfl⟩)
(.accept ⟨170, of_decide_eq_true rfl⟩)))))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨206, of_decide_eq_true rfl⟩)
(.accept ⟨215, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨224, of_decide_eq_true rfl⟩)
(.accept ⟨233, of_decide_eq_true rfl⟩)))
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨242, of_decide_eq_true rfl⟩)
(.accept ⟨251, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨260, of_decide_eq_true rfl⟩)
(.accept ⟨269, of_decide_eq_true rfl⟩))))
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨305, of_decide_eq_true rfl⟩)
(.accept ⟨314, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨325, of_decide_eq_true rfl⟩)
(.accept ⟨334, of_decide_eq_true rfl⟩)))
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨343, of_decide_eq_true rfl⟩)
(.accept ⟨352, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨361, of_decide_eq_true rfl⟩)
(.accept ⟨370, of_decide_eq_true rfl⟩))))))))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨76, of_decide_eq_true rfl⟩)
(.accept ⟨77, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨85, of_decide_eq_true rfl⟩)
(.accept ⟨86, of_decide_eq_true rfl⟩)))
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨175, of_decide_eq_true rfl⟩)
(.accept ⟨176, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨184, of_decide_eq_true rfl⟩)
(.accept ⟨185, of_decide_eq_true rfl⟩))))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨274, of_decide_eq_true rfl⟩)
(.accept ⟨275, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨283, of_decide_eq_true rfl⟩)
(.accept ⟨284, of_decide_eq_true rfl⟩)))
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨375, of_decide_eq_true rfl⟩)
(.accept ⟨376, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨384, of_decide_eq_true rfl⟩)
(.accept ⟨385, of_decide_eq_true rfl⟩)))))
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨484, of_decide_eq_true rfl⟩)
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨253, of_decide_eq_true rfl⟩
(.accept ⟨80, of_decide_eq_true rfl⟩)
(.accept ⟨89, of_decide_eq_true rfl⟩))
(.split ⟨253, of_decide_eq_true rfl⟩
(.accept ⟨179, of_decide_eq_true rfl⟩)
(.accept ⟨188, of_decide_eq_true rfl⟩)))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨253, of_decide_eq_true rfl⟩
(.accept ⟨278, of_decide_eq_true rfl⟩)
(.accept ⟨287, of_decide_eq_true rfl⟩))
(.split ⟨253, of_decide_eq_true rfl⟩
(.accept ⟨379, of_decide_eq_true rfl⟩)
(.accept ⟨388, of_decide_eq_true rfl⟩))))))
(.reject ⟨844, of_decide_eq_true rfl⟩))
(.reject ⟨843, of_decide_eq_true rfl⟩)))
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨194, of_decide_eq_true rfl⟩
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨402, of_decide_eq_true rfl⟩)
(.accept ⟨403, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨411, of_decide_eq_true rfl⟩)
(.accept ⟨412, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨483, of_decide_eq_true rfl⟩)
(.accept ⟨484, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨492, of_decide_eq_true rfl⟩)
(.accept ⟨493, of_decide_eq_true rfl⟩))))
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨484, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨406, of_decide_eq_true rfl⟩)
(.accept ⟨415, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨487, of_decide_eq_true rfl⟩)
(.accept ⟨496, of_decide_eq_true rfl⟩)))))
(.reject ⟨340, of_decide_eq_true rfl⟩))
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨420, of_decide_eq_true rfl⟩)
(.accept ⟨421, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨429, of_decide_eq_true rfl⟩)
(.accept ⟨430, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨438, of_decide_eq_true rfl⟩)
(.accept ⟨439, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨447, of_decide_eq_true rfl⟩)
(.accept ⟨448, of_decide_eq_true rfl⟩))))
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨501, of_decide_eq_true rfl⟩)
(.accept ⟨502, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨510, of_decide_eq_true rfl⟩)
(.accept ⟨511, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨519, of_decide_eq_true rfl⟩)
(.accept ⟨520, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨528, of_decide_eq_true rfl⟩)
(.accept ⟨529, of_decide_eq_true rfl⟩)))))
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨484, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨424, of_decide_eq_true rfl⟩)
(.accept ⟨433, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨442, of_decide_eq_true rfl⟩)
(.accept ⟨451, of_decide_eq_true rfl⟩)))
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨505, of_decide_eq_true rfl⟩)
(.accept ⟨514, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨523, of_decide_eq_true rfl⟩)
(.accept ⟨532, of_decide_eq_true rfl⟩)))))))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨456, of_decide_eq_true rfl⟩)
(.accept ⟨457, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨465, of_decide_eq_true rfl⟩)
(.accept ⟨466, of_decide_eq_true rfl⟩)))
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨537, of_decide_eq_true rfl⟩)
(.accept ⟨538, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨546, of_decide_eq_true rfl⟩)
(.accept ⟨547, of_decide_eq_true rfl⟩))))
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨484, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨253, of_decide_eq_true rfl⟩
(.accept ⟨460, of_decide_eq_true rfl⟩)
(.accept ⟨469, of_decide_eq_true rfl⟩))
(.split ⟨253, of_decide_eq_true rfl⟩
(.accept ⟨541, of_decide_eq_true rfl⟩)
(.accept ⟨550, of_decide_eq_true rfl⟩)))))
(.reject ⟨844, of_decide_eq_true rfl⟩))
(.reject ⟨843, of_decide_eq_true rfl⟩)))
(.reject ⟨341, of_decide_eq_true rfl⟩)))
(.reject ⟨809, of_decide_eq_true rfl⟩))
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.split ⟨194, of_decide_eq_true rfl⟩
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨564, of_decide_eq_true rfl⟩)
(.accept ⟨565, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨573, of_decide_eq_true rfl⟩)
(.accept ⟨574, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨591, of_decide_eq_true rfl⟩)
(.accept ⟨592, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨601, of_decide_eq_true rfl⟩)
(.accept ⟨602, of_decide_eq_true rfl⟩))))
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨621, of_decide_eq_true rfl⟩)
(.accept ⟨622, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨630, of_decide_eq_true rfl⟩)
(.accept ⟨631, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨648, of_decide_eq_true rfl⟩)
(.accept ⟨649, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨658, of_decide_eq_true rfl⟩)
(.accept ⟨659, of_decide_eq_true rfl⟩)))))
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨484, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨568, of_decide_eq_true rfl⟩)
(.accept ⟨577, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨596, of_decide_eq_true rfl⟩)
(.accept ⟨606, of_decide_eq_true rfl⟩)))
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨625, of_decide_eq_true rfl⟩)
(.accept ⟨634, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨653, of_decide_eq_true rfl⟩)
(.accept ⟨663, of_decide_eq_true rfl⟩))))))
(.reject ⟨338, of_decide_eq_true rfl⟩))
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨678, of_decide_eq_true rfl⟩)
(.accept ⟨679, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨687, of_decide_eq_true rfl⟩)
(.accept ⟨688, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨696, of_decide_eq_true rfl⟩)
(.accept ⟨697, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨705, of_decide_eq_true rfl⟩)
(.accept ⟨706, of_decide_eq_true rfl⟩))))
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨723, of_decide_eq_true rfl⟩)
(.accept ⟨724, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨733, of_decide_eq_true rfl⟩)
(.accept ⟨734, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨743, of_decide_eq_true rfl⟩)
(.accept ⟨744, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨753, of_decide_eq_true rfl⟩)
(.accept ⟨754, of_decide_eq_true rfl⟩)))))
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨773, of_decide_eq_true rfl⟩)
(.accept ⟨774, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨782, of_decide_eq_true rfl⟩)
(.accept ⟨783, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨791, of_decide_eq_true rfl⟩)
(.accept ⟨792, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨802, of_decide_eq_true rfl⟩)
(.accept ⟨803, of_decide_eq_true rfl⟩))))
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨822, of_decide_eq_true rfl⟩)
(.accept ⟨823, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨832, of_decide_eq_true rfl⟩)
(.accept ⟨833, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨842, of_decide_eq_true rfl⟩)
(.accept ⟨843, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨854, of_decide_eq_true rfl⟩)
(.accept ⟨855, of_decide_eq_true rfl⟩))))))
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨484, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨682, of_decide_eq_true rfl⟩)
(.accept ⟨691, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨700, of_decide_eq_true rfl⟩)
(.accept ⟨709, of_decide_eq_true rfl⟩)))
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨728, of_decide_eq_true rfl⟩)
(.accept ⟨738, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨748, of_decide_eq_true rfl⟩)
(.accept ⟨758, of_decide_eq_true rfl⟩))))
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨777, of_decide_eq_true rfl⟩)
(.accept ⟨786, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨797, of_decide_eq_true rfl⟩)
(.accept ⟨808, of_decide_eq_true rfl⟩)))
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨827, of_decide_eq_true rfl⟩)
(.accept ⟨837, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨849, of_decide_eq_true rfl⟩)
(.accept ⟨862, of_decide_eq_true rfl⟩))))))))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨582, of_decide_eq_true rfl⟩)
(.accept ⟨583, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨611, of_decide_eq_true rfl⟩)
(.accept ⟨612, of_decide_eq_true rfl⟩)))
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨639, of_decide_eq_true rfl⟩)
(.accept ⟨640, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨668, of_decide_eq_true rfl⟩)
(.accept ⟨669, of_decide_eq_true rfl⟩))))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨714, of_decide_eq_true rfl⟩)
(.accept ⟨715, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨763, of_decide_eq_true rfl⟩)
(.accept ⟨764, of_decide_eq_true rfl⟩)))
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨813, of_decide_eq_true rfl⟩)
(.accept ⟨814, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨867, of_decide_eq_true rfl⟩)
(.accept ⟨868, of_decide_eq_true rfl⟩)))))
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨484, of_decide_eq_true rfl⟩)
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.accept ⟨586, of_decide_eq_true rfl⟩)
(.accept ⟨616, of_decide_eq_true rfl⟩))
(.split ⟨104, of_decide_eq_true rfl⟩
(.accept ⟨643, of_decide_eq_true rfl⟩)
(.accept ⟨673, of_decide_eq_true rfl⟩)))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.accept ⟨718, of_decide_eq_true rfl⟩)
(.accept ⟨768, of_decide_eq_true rfl⟩))
(.split ⟨104, of_decide_eq_true rfl⟩
(.accept ⟨817, of_decide_eq_true rfl⟩)
(.accept ⟨872, of_decide_eq_true rfl⟩))))))
(.reject ⟨844, of_decide_eq_true rfl⟩))
(.reject ⟨843, of_decide_eq_true rfl⟩)))
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨194, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨877, of_decide_eq_true rfl⟩)
(.accept ⟨878, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨886, of_decide_eq_true rfl⟩)
(.accept ⟨887, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨904, of_decide_eq_true rfl⟩)
(.accept ⟨905, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨914, of_decide_eq_true rfl⟩)
(.accept ⟨915, of_decide_eq_true rfl⟩))))
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨934, of_decide_eq_true rfl⟩)
(.accept ⟨935, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨943, of_decide_eq_true rfl⟩)
(.accept ⟨944, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨961, of_decide_eq_true rfl⟩)
(.accept ⟨962, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨971, of_decide_eq_true rfl⟩)
(.accept ⟨972, of_decide_eq_true rfl⟩)))))
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨484, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨881, of_decide_eq_true rfl⟩)
(.accept ⟨890, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨909, of_decide_eq_true rfl⟩)
(.accept ⟨919, of_decide_eq_true rfl⟩)))
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨938, of_decide_eq_true rfl⟩)
(.accept ⟨947, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨966, of_decide_eq_true rfl⟩)
(.accept ⟨976, of_decide_eq_true rfl⟩))))))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨895, of_decide_eq_true rfl⟩)
(.accept ⟨896, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨924, of_decide_eq_true rfl⟩)
(.accept ⟨925, of_decide_eq_true rfl⟩)))
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨952, of_decide_eq_true rfl⟩)
(.accept ⟨953, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨981, of_decide_eq_true rfl⟩)
(.accept ⟨982, of_decide_eq_true rfl⟩))))
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨484, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.accept ⟨899, of_decide_eq_true rfl⟩)
(.accept ⟨929, of_decide_eq_true rfl⟩))
(.split ⟨104, of_decide_eq_true rfl⟩
(.accept ⟨956, of_decide_eq_true rfl⟩)
(.accept ⟨986, of_decide_eq_true rfl⟩)))))
(.reject ⟨843, of_decide_eq_true rfl⟩)))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨340, of_decide_eq_true rfl⟩)))
(.reject ⟨339, of_decide_eq_true rfl⟩)))
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨7, of_decide_eq_true rfl⟩)
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨809, of_decide_eq_true rfl⟩)
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.split ⟨194, of_decide_eq_true rfl⟩
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨593, of_decide_eq_true rfl⟩)
(.accept ⟨603, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨650, of_decide_eq_true rfl⟩)
(.accept ⟨660, of_decide_eq_true rfl⟩)))
(.reject ⟨338, of_decide_eq_true rfl⟩))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨725, of_decide_eq_true rfl⟩)
(.accept ⟨735, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨745, of_decide_eq_true rfl⟩)
(.accept ⟨755, of_decide_eq_true rfl⟩)))
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨824, of_decide_eq_true rfl⟩)
(.accept ⟨834, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨844, of_decide_eq_true rfl⟩)
(.accept ⟨856, of_decide_eq_true rfl⟩)))))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.accept ⟨613, of_decide_eq_true rfl⟩)
(.accept ⟨670, of_decide_eq_true rfl⟩))
(.split ⟨17, of_decide_eq_true rfl⟩
(.accept ⟨765, of_decide_eq_true rfl⟩)
(.accept ⟨869, of_decide_eq_true rfl⟩)))
(.reject ⟨844, of_decide_eq_true rfl⟩))
(.reject ⟨843, of_decide_eq_true rfl⟩)))
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨194, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨906, of_decide_eq_true rfl⟩)
(.accept ⟨916, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨963, of_decide_eq_true rfl⟩)
(.accept ⟨973, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.accept ⟨926, of_decide_eq_true rfl⟩)
(.accept ⟨983, of_decide_eq_true rfl⟩))
(.reject ⟨843, of_decide_eq_true rfl⟩)))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.reject ⟨340, of_decide_eq_true rfl⟩)))
(.reject ⟨339, of_decide_eq_true rfl⟩)))
(.reject ⟨8, of_decide_eq_true rfl⟩)))
(.reject ⟨6, of_decide_eq_true rfl⟩)))
(.split ⟨194, of_decide_eq_true rfl⟩
(.reject ⟨3, of_decide_eq_true rfl⟩)
(.split ⟨248, of_decide_eq_true rfl⟩
(.reject ⟨4, of_decide_eq_true rfl⟩)
(.split ⟨253, of_decide_eq_true rfl⟩
(.reject ⟨5, of_decide_eq_true rfl⟩)
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨94, of_decide_eq_true rfl⟩)
(.accept ⟨95, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨193, of_decide_eq_true rfl⟩)
(.accept ⟨194, of_decide_eq_true rfl⟩)))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨292, of_decide_eq_true rfl⟩)
(.accept ⟨293, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨393, of_decide_eq_true rfl⟩)
(.accept ⟨394, of_decide_eq_true rfl⟩))))
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨484, of_decide_eq_true rfl⟩)
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.accept ⟨98, of_decide_eq_true rfl⟩)
(.accept ⟨197, of_decide_eq_true rfl⟩))
(.split ⟨17, of_decide_eq_true rfl⟩
(.accept ⟨296, of_decide_eq_true rfl⟩)
(.accept ⟨397, of_decide_eq_true rfl⟩)))))
(.split ⟨247, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨474, of_decide_eq_true rfl⟩)
(.accept ⟨475, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨555, of_decide_eq_true rfl⟩)
(.accept ⟨556, of_decide_eq_true rfl⟩)))
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨484, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.accept ⟨478, of_decide_eq_true rfl⟩)
(.accept ⟨559, of_decide_eq_true rfl⟩))))
(.reject ⟨341, of_decide_eq_true rfl⟩)))
(.reject ⟨843, of_decide_eq_true rfl⟩))
(.reject ⟨7, of_decide_eq_true rfl⟩))
(.reject ⟨809, of_decide_eq_true rfl⟩))
(.reject ⟨339, of_decide_eq_true rfl⟩))))))
(.reject ⟨946, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.reject ⟨311, of_decide_eq_true rfl⟩)
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨309, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.reject ⟨312, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨7, of_decide_eq_true rfl⟩)
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨314, of_decide_eq_true rfl⟩)
(.split ⟨247, of_decide_eq_true rfl⟩
(.reject ⟨315, of_decide_eq_true rfl⟩)
(.split ⟨253, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.reject ⟨320, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.split ⟨194, of_decide_eq_true rfl⟩
(.accept ⟨859, of_decide_eq_true rfl⟩)
(.reject ⟨843, of_decide_eq_true rfl⟩))
(.reject ⟨340, of_decide_eq_true rfl⟩)))
(.reject ⟨5, of_decide_eq_true rfl⟩))
(.reject ⟨317, of_decide_eq_true rfl⟩))))
(.reject ⟨8, of_decide_eq_true rfl⟩)))
(.reject ⟨6, of_decide_eq_true rfl⟩))))))
(.reject ⟨743, of_decide_eq_true rfl⟩))
(.reject ⟨228, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked410 : Certificate.checkMask projection candidates clauses 97193129671260844208687355652072650826549958585224663296148185307471993396230143585 22769775269795164136583141737287644792653632438249724706206313721073816378893484420 cert410 = true := by
  decide +kernel
/-- The coverage subtree at node 411; `checked411` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert411 : Certificate 276 1228 1498 := (.split ⟨75, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨968, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨970, of_decide_eq_true rfl⟩)
(.split ⟨247, of_decide_eq_true rfl⟩
(.reject ⟨974, of_decide_eq_true rfl⟩)
(.split ⟨253, of_decide_eq_true rfl⟩
(.reject ⟨975, of_decide_eq_true rfl⟩)
(.split ⟨259, of_decide_eq_true rfl⟩
(.reject ⟨976, of_decide_eq_true rfl⟩)
(.split ⟨269, of_decide_eq_true rfl⟩
(.reject ⟨977, of_decide_eq_true rfl⟩)
(.split ⟨205, of_decide_eq_true rfl⟩
(.reject ⟨1156, of_decide_eq_true rfl⟩)
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨194, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨992, of_decide_eq_true rfl⟩)
(.accept ⟨993, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1001, of_decide_eq_true rfl⟩)
(.accept ⟨1002, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1010, of_decide_eq_true rfl⟩)
(.accept ⟨1011, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1019, of_decide_eq_true rfl⟩)
(.accept ⟨1020, of_decide_eq_true rfl⟩))))
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1046, of_decide_eq_true rfl⟩)
(.accept ⟨1047, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1056, of_decide_eq_true rfl⟩)
(.accept ⟨1057, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1066, of_decide_eq_true rfl⟩)
(.accept ⟨1067, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1076, of_decide_eq_true rfl⟩)
(.accept ⟨1077, of_decide_eq_true rfl⟩)))))
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1106, of_decide_eq_true rfl⟩)
(.accept ⟨1107, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1115, of_decide_eq_true rfl⟩)
(.accept ⟨1116, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1124, of_decide_eq_true rfl⟩)
(.accept ⟨1125, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1133, of_decide_eq_true rfl⟩)
(.accept ⟨1134, of_decide_eq_true rfl⟩))))
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1160, of_decide_eq_true rfl⟩)
(.accept ⟨1161, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1170, of_decide_eq_true rfl⟩)
(.accept ⟨1171, of_decide_eq_true rfl⟩)))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1180, of_decide_eq_true rfl⟩)
(.accept ⟨1181, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1190, of_decide_eq_true rfl⟩)
(.accept ⟨1191, of_decide_eq_true rfl⟩))))))
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨484, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨996, of_decide_eq_true rfl⟩)
(.accept ⟨1005, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨1014, of_decide_eq_true rfl⟩)
(.accept ⟨1023, of_decide_eq_true rfl⟩)))
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨1051, of_decide_eq_true rfl⟩)
(.accept ⟨1061, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨1071, of_decide_eq_true rfl⟩)
(.accept ⟨1081, of_decide_eq_true rfl⟩))))
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨1110, of_decide_eq_true rfl⟩)
(.accept ⟨1119, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨1128, of_decide_eq_true rfl⟩)
(.accept ⟨1137, of_decide_eq_true rfl⟩)))
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨1165, of_decide_eq_true rfl⟩)
(.accept ⟨1175, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨1185, of_decide_eq_true rfl⟩)
(.accept ⟨1195, of_decide_eq_true rfl⟩)))))))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1028, of_decide_eq_true rfl⟩)
(.accept ⟨1029, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1086, of_decide_eq_true rfl⟩)
(.accept ⟨1087, of_decide_eq_true rfl⟩)))
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1142, of_decide_eq_true rfl⟩)
(.accept ⟨1143, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1200, of_decide_eq_true rfl⟩)
(.accept ⟨1201, of_decide_eq_true rfl⟩))))
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨484, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.accept ⟨1032, of_decide_eq_true rfl⟩)
(.accept ⟨1091, of_decide_eq_true rfl⟩))
(.split ⟨104, of_decide_eq_true rfl⟩
(.accept ⟨1146, of_decide_eq_true rfl⟩)
(.accept ⟨1205, of_decide_eq_true rfl⟩)))))
(.reject ⟨844, of_decide_eq_true rfl⟩))
(.reject ⟨843, of_decide_eq_true rfl⟩)))
(.split ⟨194, of_decide_eq_true rfl⟩
(.reject ⟨3, of_decide_eq_true rfl⟩)
(.split ⟨248, of_decide_eq_true rfl⟩
(.reject ⟨4, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1037, of_decide_eq_true rfl⟩)
(.accept ⟨1038, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1096, of_decide_eq_true rfl⟩)
(.accept ⟨1097, of_decide_eq_true rfl⟩)))
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1151, of_decide_eq_true rfl⟩)
(.accept ⟨1152, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1210, of_decide_eq_true rfl⟩)
(.accept ⟨1211, of_decide_eq_true rfl⟩))))
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨484, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.accept ⟨1041, of_decide_eq_true rfl⟩)
(.accept ⟨1101, of_decide_eq_true rfl⟩))
(.split ⟨104, of_decide_eq_true rfl⟩
(.accept ⟨1155, of_decide_eq_true rfl⟩)
(.accept ⟨1215, of_decide_eq_true rfl⟩)))))
(.reject ⟨843, of_decide_eq_true rfl⟩)))))
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨7, of_decide_eq_true rfl⟩)
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨194, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨1048, of_decide_eq_true rfl⟩)
(.accept ⟨1058, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨1068, of_decide_eq_true rfl⟩)
(.accept ⟨1078, of_decide_eq_true rfl⟩)))
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨1162, of_decide_eq_true rfl⟩)
(.accept ⟨1172, of_decide_eq_true rfl⟩))
(.split ⟨84, of_decide_eq_true rfl⟩
(.accept ⟨1182, of_decide_eq_true rfl⟩)
(.accept ⟨1192, of_decide_eq_true rfl⟩))))
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨248, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.accept ⟨1088, of_decide_eq_true rfl⟩)
(.accept ⟨1202, of_decide_eq_true rfl⟩))
(.reject ⟨844, of_decide_eq_true rfl⟩))
(.reject ⟨843, of_decide_eq_true rfl⟩)))
(.split ⟨194, of_decide_eq_true rfl⟩
(.reject ⟨3, of_decide_eq_true rfl⟩)
(.split ⟨248, of_decide_eq_true rfl⟩
(.reject ⟨4, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.accept ⟨1098, of_decide_eq_true rfl⟩)
(.accept ⟨1212, of_decide_eq_true rfl⟩))
(.reject ⟨843, of_decide_eq_true rfl⟩)))))
(.reject ⟨8, of_decide_eq_true rfl⟩)))
(.reject ⟨6, of_decide_eq_true rfl⟩)))
(.split ⟨3, of_decide_eq_true rfl⟩
(.reject ⟨224, of_decide_eq_true rfl⟩)
(.split ⟨194, of_decide_eq_true rfl⟩
(.reject ⟨3, of_decide_eq_true rfl⟩)
(.split ⟨248, of_decide_eq_true rfl⟩
(.reject ⟨4, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨225, of_decide_eq_true rfl⟩)
(.split ⟨264, of_decide_eq_true rfl⟩
(.reject ⟨229, of_decide_eq_true rfl⟩)
(.split ⟨268, of_decide_eq_true rfl⟩
(.reject ⟨230, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨318, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨204, of_decide_eq_true rfl⟩
(.reject ⟨1153, of_decide_eq_true rfl⟩)
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1220, of_decide_eq_true rfl⟩)
(.accept ⟨1221, of_decide_eq_true rfl⟩))
(.split ⟨119, of_decide_eq_true rfl⟩
(.accept ⟨1222, of_decide_eq_true rfl⟩)
(.reject ⟨6, of_decide_eq_true rfl⟩)))
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨484, of_decide_eq_true rfl⟩)
(.accept ⟨1225, of_decide_eq_true rfl⟩))
(.reject ⟨8, of_decide_eq_true rfl⟩))))
(.reject ⟨843, of_decide_eq_true rfl⟩)))))))))))))))))
(.reject ⟨946, of_decide_eq_true rfl⟩))
(.reject ⟨313, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked411 : Certificate.checkMask projection candidates clauses 97193129671260847578680689045902625159926844462678497500791238125043553534181424737 22769775269795160766589808343457670459276746560795890501563260903502256240942203268 cert411 = true := by
  decide +kernel
/-- The coverage subtree at node 409; `checked409` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert409 : Certificate 276 1228 1498 := .split ⟨221, of_decide_eq_true rfl⟩ cert410 cert411
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked409 : Certificate.checkMask projection candidates clauses 97193129671260844208687355652072650826549958585224663296148185307471993396230143585 22769775269795160766589808343457670459276746560795890501563260903502256240942203268 cert409 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97193129671260844208687355652072650826549958585224663296148185307471993396230143585 22769775269795160766589808343457670459276746560795890501563260903502256240942203268 97193129671260847578680689045902625159926844462678497500791238125043553534181424737 22769775269795164136583141737287644792653632438249724706206313721073816378893484420 ⟨221, of_decide_eq_true rfl⟩ cert410 cert411 (by decide +kernel) checked410 checked411
/-- The coverage subtree at node 412; `checked412` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert412 : Certificate 276 1228 1498 := (.reject ⟨981, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked412 : Certificate.checkMask projection candidates clauses 97196835018116438326940909923592928839601263224733963794197447950160246616378621537 22766069922939566648336254071937392446225441921286590003513998260814003020793725316 cert412 = true := by
  decide +kernel
/-- The coverage subtree at node 408; `checked408` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert408 : Certificate 276 1228 1498 := .split ⟨261, of_decide_eq_true rfl⟩ cert409 cert412
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked408 : Certificate.checkMask projection candidates clauses 97193129671260844208687355652072650826549958585224663296148185307471993396230143585 22766069922939566648336254071937392446225441921286590003513998260814003020793725316 cert408 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97193129671260844208687355652072650826549958585224663296148185307471993396230143585 22766069922939566648336254071937392446225441921286590003513998260814003020793725316 97196835018116438326940909923592928839601263224733963794197447950160246616378621537 22769775269795160766589808343457670459276746560795890501563260903502256240942203268 ⟨261, of_decide_eq_true rfl⟩ cert409 cert412 (by decide +kernel) checked409 checked412
/-- The coverage subtree at node 406; `checked406` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert406 : Certificate 276 1228 1498 := .split ⟨177, of_decide_eq_true rfl⟩ cert407 cert408
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked406 : Certificate.checkMask projection candidates clauses 97193129671260844208687355651881088883941722477929869917754396659519651005957193313 22766069922939566648336254071937392446225441921286590003513998260814003020793725316 cert406 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97193129671260844208687355651881088883941722477929869917754396659519651005957193313 22766069922939566648336254071937392446225441921286590003513998260814003020793725316 97193129671260844208687355652072650826549958585224663296148185307471993396230143585 22766069922939566648336254072128954388833678028581383381907786908766345411066675588 ⟨177, of_decide_eq_true rfl⟩ cert407 cert408 (by decide +kernel) checked407 checked408
/-- The coverage subtree at node 404; `checked404` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert404 : Certificate 276 1228 1498 := .split ⟨95, of_decide_eq_true rfl⟩ cert405 cert406
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked404 : Certificate.checkMask projection candidates clauses 97193129671260844208687355651881088883941722477929869878140315402387482209185218145 22766069922939566648336254071937392446225441921286590003513998260814003020793725316 cert404 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97193129671260844208687355651881088883941722477929869878140315402387482209185218145 22766069922939566648336254071937392446225441921286590003513998260814003020793725316 97193129671260844208687355651881088883941722477929869917754396659519651005957193313 22766069922939566648336254071937392446225441921286590043128079517946171817565700484 ⟨95, of_decide_eq_true rfl⟩ cert405 cert406 (by decide +kernel) checked405 checked406
/-- The coverage subtree at node 413; `checked413` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert413 : Certificate 276 1228 1498 := (.reject ⟨440, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked413 : Certificate.checkMask projection candidates clauses 97193129671260844208687355651881088883941722477929869879378255441672862484084342369 22766069922939566648336254071937392446225441921286590002276058221528622745894601092 cert413 = true := by
  decide +kernel
/-- The coverage subtree at node 403; `checked403` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert403 : Certificate 276 1228 1498 := .split ⟨90, of_decide_eq_true rfl⟩ cert404 cert413
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked403 : Certificate.checkMask projection candidates clauses 97193129671260844208687355651881088883941722477929869878140315402387482209185218145 22766069922939566648336254071937392446225441921286590002276058221528622745894601092 cert403 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97193129671260844208687355651881088883941722477929869878140315402387482209185218145 22766069922939566648336254071937392446225441921286590002276058221528622745894601092 97193129671260844208687355651881088883941722477929869879378255441672862484084342369 22766069922939566648336254071937392446225441921286590003513998260814003020793725316 ⟨90, of_decide_eq_true rfl⟩ cert404 cert413 (by decide +kernel) checked404 checked413
/-- The coverage subtree at node 401; `checked401` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert401 : Certificate 276 1228 1498 := .split ⟨24, of_decide_eq_true rfl⟩ cert402 cert403
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked401 : Certificate.checkMask projection candidates clauses 97193129671260844208687355651881088883941722477929869878140315402387482209168440929 22766069922939566648336254071937392446225441921286590002276058221528622745894601092 cert401 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97193129671260844208687355651881088883941722477929869878140315402387482209168440929 22766069922939566648336254071937392446225441921286590002276058221528622745894601092 97193129671260844208687355651881088883941722477929869878140315402387482209185218145 22766069922939566648336254071937392446225441921286590002276058221528622745911378308 ⟨24, of_decide_eq_true rfl⟩ cert402 cert403 (by decide +kernel) checked402 checked403
/-- The coverage subtree at node 414; `checked414` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert414 : Certificate 276 1228 1498 := (.reject ⟨126, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked414 : Certificate.checkMask projection candidates clauses 97193130575886541375220132398529409264316002581601625078457221960649857270989766241 22766069018313869481803477325289072065851161817614834801959151663266247684073275780 cert414 = true := by
  decide +kernel
/-- The coverage subtree at node 400; `checked400` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert400 : Certificate 276 1228 1498 := .split ⟨249, of_decide_eq_true rfl⟩ cert401 cert414
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked400 : Certificate.checkMask projection candidates clauses 97193129671260844208687355651881088883941722477929869878140315402387482209168440929 22766069018313869481803477325289072065851161817614834801959151663266247684073275780 cert400 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97193129671260844208687355651881088883941722477929869878140315402387482209168440929 22766069018313869481803477325289072065851161817614834801959151663266247684073275780 97193130575886541375220132398529409264316002581601625078457221960649857270989766241 22766069922939566648336254071937392446225441921286590002276058221528622745894601092 ⟨249, of_decide_eq_true rfl⟩ cert401 cert414 (by decide +kernel) checked401 checked414
/-- The coverage subtree at node 398; `checked398` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert398 : Certificate 276 1228 1498 := .split ⟨229, of_decide_eq_true rfl⟩ cert399 cert400
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked398 : Certificate.checkMask projection candidates clauses 97193129671259981490394006831407659539458937849748313489518794104068086893640466017 22766069018313869481803477325289072065851161817614834801959151663266247684073275780 cert398 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97193129671259981490394006831407659539458937849748313489518794104068086893640466017 22766069018313869481803477325289072065851161817614834801959151663266247684073275780 97193129671260844208687355651881088883941722477929869878140315402387482209168440929 22766069018314732200096826145762501410333946445796391190580672961585642999601250692 ⟨229, of_decide_eq_true rfl⟩ cert399 cert400 (by decide +kernel) checked399 checked400
/-- The coverage subtree at node 396; `checked396` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert396 : Certificate 276 1228 1498 := .split ⟨232, of_decide_eq_true rfl⟩ cert397 cert398
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked396 : Certificate.checkMask projection candidates clauses 97193129671253079744047216267620224783596660824295862380546623717512924369416666721 22766069018313869481803477325289072065851161817614834801959151663266247684073275780 cert396 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97193129671253079744047216267620224783596660824295862380546623717512924369416666721 22766069018313869481803477325289072065851161817614834801959151663266247684073275780 97193129671259981490394006831407659539458937849748313489518794104068086893640466017 22766069018320771228150267889076506821713438843067285910931322049821410208297075076 ⟨232, of_decide_eq_true rfl⟩ cert397 cert398 (by decide +kernel) checked397 checked398
/-- The coverage subtree at node 415; `checked415` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert415 : Certificate 276 1228 1498 := (.reject ⟨160, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked415 : Certificate.checkMask projection candidates clauses 97193129671253079744047216267620224783596660824295862380546623717512926568439922273 22766069018313869481803477325289072065851161817614834801959151663266245485050020228 cert415 = true := by
  decide +kernel
/-- The coverage subtree at node 395; `checked395` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert395 : Certificate 276 1228 1498 := .split ⟨41, of_decide_eq_true rfl⟩ cert396 cert415
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked395 : Certificate.checkMask projection candidates clauses 97193129671253079744047216267620224783596660824295862380546623717512924369416666721 22766069018313869481803477325289072065851161817614834801959151663266245485050020228 cert395 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97193129671253079744047216267620224783596660824295862380546623717512924369416666721 22766069018313869481803477325289072065851161817614834801959151663266245485050020228 97193129671253079744047216267620224783596660824295862380546623717512926568439922273 22766069018313869481803477325289072065851161817614834801959151663266247684073275780 ⟨41, of_decide_eq_true rfl⟩ cert396 cert415 (by decide +kernel) checked396 checked415
/-- The coverage subtree at node 416; `checked416` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert416 : Certificate 276 1228 1498 := (.reject ⟨201, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked416 : Certificate.checkMask projection candidates clauses 97193129671253079744047216267620224783597009273439589421533210213110934500065197665 22766069018313869481803477325289072065850813368471107760972565167668235354401489284 cert416 = true := by
  decide +kernel
/-- The coverage subtree at node 394; `checked394` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert394 : Certificate 276 1228 1498 := .split ⟨138, of_decide_eq_true rfl⟩ cert395 cert416
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked394 : Certificate.checkMask projection candidates clauses 97193129671253079744047216267620224783596660824295862380546623717512924369416666721 22766069018313869481803477325289072065850813368471107760972565167668235354401489284 cert394 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97193129671253079744047216267620224783596660824295862380546623717512924369416666721 22766069018313869481803477325289072065850813368471107760972565167668235354401489284 97193129671253079744047216267620224783597009273439589421533210213110934500065197665 22766069018313869481803477325289072065851161817614834801959151663266245485050020228 ⟨138, of_decide_eq_true rfl⟩ cert395 cert416 (by decide +kernel) checked395 checked416
/-- The coverage subtree at node 417; `checked417` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert417 : Certificate 276 1228 1498 := (.reject ⟨188, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked417 : Certificate.checkMask projection candidates clauses 97193129671253079744047216267620224783596660824295862380549041569152153627766079073 22766069018313869481803477325289072065850813368471107760970147316029006096052076932 cert417 = true := by
  decide +kernel
/-- The coverage subtree at node 393; `checked393` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert393 : Certificate 276 1228 1498 := .split ⟨81, of_decide_eq_true rfl⟩ cert394 cert417
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked393 : Certificate.checkMask projection candidates clauses 97193129671253079744047216267620224783596660824295862380546623717512924369416666721 22766069018313869481803477325289072065850813368471107760970147316029006096052076932 cert393 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97193129671253079744047216267620224783596660824295862380546623717512924369416666721 22766069018313869481803477325289072065850813368471107760970147316029006096052076932 97193129671253079744047216267620224783596660824295862380549041569152153627766079073 22766069018313869481803477325289072065850813368471107760972565167668235354401489284 ⟨81, of_decide_eq_true rfl⟩ cert394 cert417 (by decide +kernel) checked394 checked417
/-- The coverage subtree at node 418; `checked418` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert418 : Certificate 276 1228 1498 := (.reject ⟨143, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked418 : Certificate.checkMask projection candidates clauses 97193129671253079744047216267620224783596660824295862380546623717801154745568378465 22766069018313869481803477325289072065850813368471107760970147315740775719900365188 cert418 = true := by
  decide +kernel
/-- The coverage subtree at node 392; `checked392` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert392 : Certificate 276 1228 1498 := .split ⟨58, of_decide_eq_true rfl⟩ cert393 cert418
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked392 : Certificate.checkMask projection candidates clauses 97193129671253079744047216267620224783596660824295862380546623717512924369416666721 22766069018313869481803477325289072065850813368471107760970147315740775719900365188 cert392 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97193129671253079744047216267620224783596660824295862380546623717512924369416666721 22766069018313869481803477325289072065850813368471107760970147315740775719900365188 97193129671253079744047216267620224783596660824295862380546623717801154745568378465 22766069018313869481803477325289072065850813368471107760970147316029006096052076932 ⟨58, of_decide_eq_true rfl⟩ cert393 cert418 (by decide +kernel) checked393 checked418
/-- The coverage subtree at node 419; `checked419` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert419 : Certificate 276 1228 1498 := (.reject ⟨142, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked419 : Certificate.checkMask projection candidates clauses 97193129671253079744047216267620224783596660824295862380546623717512924369416666725 22766069018313869481803477325289072065850813368471107760970147315740775719900365184 cert419 = true := by
  decide +kernel
/-- The coverage subtree at node 391; `checked391` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert391 : Certificate 276 1228 1498 := .split ⟨2, of_decide_eq_true rfl⟩ cert392 cert419
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked391 : Certificate.checkMask projection candidates clauses 97193129671253079744047216267620224783596660824295862380546623717512924369416666721 22766069018313869481803477325289072065850813368471107760970147315740775719900365184 cert391 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97193129671253079744047216267620224783596660824295862380546623717512924369416666721 22766069018313869481803477325289072065850813368471107760970147315740775719900365184 97193129671253079744047216267620224783596660824295862380546623717512924369416666725 22766069018313869481803477325289072065850813368471107760970147315740775719900365188 ⟨2, of_decide_eq_true rfl⟩ cert392 cert419 (by decide +kernel) checked392 checked419
/-- The coverage subtree at node 355; `checked355` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert355 : Certificate 276 1228 1498 := .split ⟨120, of_decide_eq_true rfl⟩ cert356 cert391
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked355 : Certificate.checkMask projection candidates clauses 97193129671253079744047216267620224783596660822966634384761707844609117309136322145 22766069018313869481803477325289072065850813368471107760970147315740775719900365184 cert355 = true := by
  exact Certificate.checkMask_split projection candidates clauses 97193129671253079744047216267620224783596660822966634384761707844609117309136322145 22766069018313869481803477325289072065850813368471107760970147315740775719900365184 97193129671253079744047216267620224783596660824295862380546623717512924369416666721 22766069018313869481803477325289072065850813369800335756755063188644582780180709760 ⟨120, of_decide_eq_true rfl⟩ cert356 cert391 (by decide +kernel) checked356 checked391
/-- The coverage subtree at node 353; `checked353` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert353 : Certificate 276 1228 1498 := .split ⟨275, of_decide_eq_true rfl⟩ cert354 cert355
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked353 : Certificate.checkMask projection candidates clauses 36484726789199046277814031679385258951021447102587274345642570040268358396473556577 22766069018313869481803477325289072065850813368471107760970147315740775719900365184 cert353 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36484726789199046277814031679385258951021447102587274345642570040268358396473556577 22766069018313869481803477325289072065850813368471107760970147315740775719900365184 97193129671253079744047216267620224783596660822966634384761707844609117309136322145 83474471900367902948036661913524037898426027088850467800089285120081534632563130752 ⟨275, of_decide_eq_true rfl⟩ cert354 cert355 (by decide +kernel) checked354 checked355
/-- The coverage subtree at node 351; `checked351` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert351 : Certificate 276 1228 1498 := .split ⟨105, of_decide_eq_true rfl⟩ cert352 cert353
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked351 : Certificate.checkMask projection candidates clauses 36484726789199046277814031679385258951021447102587233780823362736927510501970984545 22766069018313869481803477325289072065850813368471107760970147315740775719900365184 cert351 = true := by
  exact Certificate.checkMask_split projection candidates clauses 36484726789199046277814031679385258951021447102587233780823362736927510501970984545 22766069018313869481803477325289072065850813368471107760970147315740775719900365184 36484726789199046277814031679385258951021447102587274345642570040268358396473556577 22766069018313869481803477325289072065850813368471148325789354619081623614402937216 ⟨105, of_decide_eq_true rfl⟩ cert352 cert353 (by decide +kernel) checked352 checked353
/-- The coverage subtree at node 349; `checked349` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert349 : Certificate 276 1228 1498 := .split ⟨274, of_decide_eq_true rfl⟩ cert350 cert351
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked349 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045639601761 22766069018313869481803477325289072065850813368471107760970147315740775719900365184 cert349 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045639601761 22766069018313869481803477325289072065850813368471107760970147315740775719900365184 36484726789199046277814031679385258951021447102587233780823362736927510501970984545 53120270459340886214920069619406554982138420228660787780529716217911155176231747968 ⟨274, of_decide_eq_true rfl⟩ cert350 cert351 (by decide +kernel) checked350 checked351
/-- The coverage subtree at node 420; `checked420` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert420 : Certificate 276 1228 1498 := (.reject ⟨64, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked420 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045643796065 22766069018313869481803477325289072065850813368471107760970147315740775719896170880 cert420 = true := by
  decide +kernel
/-- The coverage subtree at node 348; `checked348` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert348 : Certificate 276 1228 1498 := .split ⟨22, of_decide_eq_true rfl⟩ cert349 cert420
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked348 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045639601761 22766069018313869481803477325289072065850813368471107760970147315740775719896170880 cert348 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045639601761 22766069018313869481803477325289072065850813368471107760970147315740775719896170880 6130525348172029544697439385267776034733840242397553761263793834757131045643796065 22766069018313869481803477325289072065850813368471107760970147315740775719900365184 ⟨22, of_decide_eq_true rfl⟩ cert349 cert420 (by decide +kernel) checked349 checked420
/-- The coverage subtree at node 421; `checked421` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert421 : Certificate 276 1228 1498 := (.reject ⟨1171, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked421 : Certificate.checkMask projection candidates clauses 21307626068685537911255735532326517492877643672492393771043578285842320773805293153 7588968297800361115245181178230330607707009938376267751190362864655585991730479488 cert421 = true := by
  decide +kernel
/-- The coverage subtree at node 347; `checked347` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert347 : Certificate 276 1228 1498 := .split ⟨273, of_decide_eq_true rfl⟩ cert348 cert421
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked347 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045639601761 7588968297800361115245181178230330607707009938376267751190362864655585991730479488 cert347 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045639601761 7588968297800361115245181178230330607707009938376267751190362864655585991730479488 21307626068685537911255735532326517492877643672492393771043578285842320773805293153 22766069018313869481803477325289072065850813368471107760970147315740775719896170880 ⟨273, of_decide_eq_true rfl⟩ cert348 cert421 (by decide +kernel) checked348 checked421
/-- The coverage subtree at node 422; `checked422` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert422 : Certificate 276 1228 1498 := (.reject ⟨1131, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked422 : Certificate.checkMask projection candidates clauses 6130641140261266860892862956252784722641693512382219401827833292341138958769241697 7588852505711123799049757607245321919799156668391602110626323407071578078600839552 cert422 = true := by
  decide +kernel
/-- The coverage subtree at node 346; `checked346` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert346 : Certificate 276 1228 1498 := .split ⟨256, of_decide_eq_true rfl⟩ cert347 cert422
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked346 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045639601761 7588852505711123799049757607245321919799156668391602110626323407071578078600839552 cert346 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045639601761 7588852505711123799049757607245321919799156668391602110626323407071578078600839552 6130641140261266860892862956252784722641693512382219401827833292341138958769241697 7588968297800361115245181178230330607707009938376267751190362864655585991730479488 ⟨256, of_decide_eq_true rfl⟩ cert347 cert422 (by decide +kernel) checked347 checked422
/-- The coverage subtree at node 423; `checked423` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert423 : Certificate 276 1228 1498 := (.reject ⟨1133, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked423 : Certificate.checkMask projection candidates clauses 6130756932350504177088286527237793410549546782366885042391872749925146871898881633 7588620921532649166658910465275304543983450128422270829498244491903562252341559680 cert423 = true := by
  decide +kernel
/-- The coverage subtree at node 345; `checked345` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert345 : Certificate 276 1228 1498 := .split ⟨257, of_decide_eq_true rfl⟩ cert346 cert423
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked345 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045639601761 7588620921532649166658910465275304543983450128422270829498244491903562252341559680 cert345 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045639601761 7588620921532649166658910465275304543983450128422270829498244491903562252341559680 6130756932350504177088286527237793410549546782366885042391872749925146871898881633 7588852505711123799049757607245321919799156668391602110626323407071578078600839552 ⟨257, of_decide_eq_true rfl⟩ cert346 cert423 (by decide +kernel) checked346 checked423
/-- The coverage subtree at node 424; `checked424` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert424 : Certificate 276 1228 1498 := (.reject ⟨507, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked424 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242398851835478427541664263669721906785 7588620921532649166658910465275304543983450128420972755283610784996429628259254656 cert424 = true := by
  decide +kernel
/-- The coverage subtree at node 344; `checked344` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert344 : Certificate 276 1228 1498 := .split ⟨110, of_decide_eq_true rfl⟩ cert345 cert424
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked344 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045639601761 7588620921532649166658910465275304543983450128420972755283610784996429628259254656 cert344 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045639601761 7588620921532649166658910465275304543983450128420972755283610784996429628259254656 6130525348172029544697439385267776034733840242398851835478427541664263669721906785 7588620921532649166658910465275304543983450128422270829498244491903562252341559680 ⟨110, of_decide_eq_true rfl⟩ cert345 cert424 (by decide +kernel) checked345 checked424
/-- The coverage subtree at node 425; `checked425` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert425 : Certificate 276 1228 1498 := (.reject ⟨1126, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked425 : Certificate.checkMask projection candidates clauses 6130583244216648202795151170760280378687766877389886581545813563549135002204421729 7588563025488030508561198679782800200029523493428639935001591056204425671694434688 cert425 = true := by
  decide +kernel
/-- The coverage subtree at node 343; `checked343` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert343 : Certificate 276 1228 1498 := .split ⟨255, of_decide_eq_true rfl⟩ cert344 cert425
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked343 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045639601761 7588563025488030508561198679782800200029523493428639935001591056204425671694434688 cert343 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045639601761 7588563025488030508561198679782800200029523493428639935001591056204425671694434688 6130583244216648202795151170760280378687766877389886581545813563549135002204421729 7588620921532649166658910465275304543983450128420972755283610784996429628259254656 ⟨255, of_decide_eq_true rfl⟩ cert344 cert425 (by decide +kernel) checked344 checked425
/-- The coverage subtree at node 426; `checked426` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert426 : Certificate 276 1228 1498 := (.reject ⟨1112, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked426 : Certificate.checkMask projection candidates clauses 6130532585177606876959653358454339077728081071771595363799046300856131540210204257 7588555788482453176298984706596237157035282664054598332466338590105425177123832192 cert426 = true := by
  decide +kernel
/-- The coverage subtree at node 342; `checked342` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert342 : Certificate 276 1228 1498 := .split ⟨252, of_decide_eq_true rfl⟩ cert343 cert426
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked342 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045639601761 7588555788482453176298984706596237157035282664054598332466338590105425177123832192 cert342 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045639601761 7588555788482453176298984706596237157035282664054598332466338590105425177123832192 6130532585177606876959653358454339077728081071771595363799046300856131540210204257 7588563025488030508561198679782800200029523493428639935001591056204425671694434688 ⟨252, of_decide_eq_true rfl⟩ cert343 cert426 (by decide +kernel) checked343 checked426
/-- The coverage subtree at node 427; `checked427` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert427 : Certificate 276 1228 1498 := (.reject ⟨1054, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked427 : Certificate.checkMask projection candidates clauses 6130525348172029544700653261356294015284924166582236086468838240744696631310204513 7588555788482453176295770830507719176484198739869916007261294184117859591453229440 cert427 = true := by
  decide +kernel
/-- The coverage subtree at node 341; `checked341` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert341 : Certificate 276 1228 1498 := .split ⟨201, of_decide_eq_true rfl⟩ cert342 cert427
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked341 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045639601761 7588555788482453176295770830507719176484198739869916007261294184117859591453229440 cert341 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045639601761 7588555788482453176295770830507719176484198739869916007261294184117859591453229440 6130525348172029544700653261356294015284924166582236086468838240744696631310204513 7588555788482453176298984706596237157035282664054598332466338590105425177123832192 ⟨201, of_decide_eq_true rfl⟩ cert342 cert427 (by decide +kernel) checked342 checked427
/-- The coverage subtree at node 428; `checked428` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert428 : Certificate 276 1228 1498 := (.reject ⟨1052, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked428 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045673156193 7588555788482453176295770830507719176484198739869916007261294184117859591419675008 cert428 = true := by
  decide +kernel
/-- The coverage subtree at node 340; `checked340` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert340 : Certificate 276 1228 1498 := .split ⟨25, of_decide_eq_true rfl⟩ cert341 cert428
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked340 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045639601761 7588555788482453176295770830507719176484198739869916007261294184117859591419675008 cert340 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045639601761 7588555788482453176295770830507719176484198739869916007261294184117859591419675008 6130525348172029544697439385267776034733840242397553761263793834757131045673156193 7588555788482453176295770830507719176484198739869916007261294184117859591453229440 ⟨25, of_decide_eq_true rfl⟩ cert341 cert428 (by decide +kernel) checked341 checked428
/-- The coverage subtree at node 429; `checked429` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert429 : Certificate 276 1228 1498 := (.reject ⟨701, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked429 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267781880740389566009226576003124699889209669369773665 7588555788482453176295770830507713330477649416258243192521963318985780967689503104 cert429 = true := by
  decide +kernel
/-- The coverage subtree at node 339; `checked339` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert339 : Certificate 276 1228 1498 := .split ⟨162, of_decide_eq_true rfl⟩ cert340 cert429
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked339 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045639601761 7588555788482453176295770830507713330477649416258243192521963318985780967689503104 cert339 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045639601761 7588555788482453176295770830507713330477649416258243192521963318985780967689503104 6130525348172029544697439385267781880740389566009226576003124699889209669369773665 7588555788482453176295770830507719176484198739869916007261294184117859591419675008 ⟨162, of_decide_eq_true rfl⟩ cert340 cert429 (by decide +kernel) checked340 checked429
/-- The coverage subtree at node 430; `checked430` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert430 : Certificate 276 1228 1498 := (.reject ⟨997, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked430 : Certificate.checkMask projection candidates clauses 6130525348172460903844113795504490706975232556488331955574554483916828703403589217 7588555788482021817149096420270998658236257102167464998211202669826083309925515648 cert430 = true := by
  decide +kernel
/-- The coverage subtree at node 338; `checked338` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert338 : Certificate 276 1228 1498 := .split ⟨228, of_decide_eq_true rfl⟩ cert339 cert430
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked338 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045639601761 7588555788482021817149096420270998658236257102167464998211202669826083309925515648 cert338 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045639601761 7588555788482021817149096420270998658236257102167464998211202669826083309925515648 6130525348172460903844113795504490706975232556488331955574554483916828703403589217 7588555788482453176295770830507713330477649416258243192521963318985780967689503104 ⟨228, of_decide_eq_true rfl⟩ cert339 cert430 (by decide +kernel) checked339 checked430
/-- The coverage subtree at node 431; `checked431` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert431 : Certificate 276 1228 1498 := (.reject ⟨210, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked431 : Certificate.checkMask projection candidates clauses 6130525348172029544698242854289905529871611223443724342565054936254022442057252449 7588555788482021817148292951248869163098486121121294416909941568329191913507864960 cert431 = true := by
  decide +kernel
/-- The coverage subtree at node 337; `checked337` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert337 : Certificate 276 1228 1498 := .split ⟨199, of_decide_eq_true rfl⟩ cert338 cert431
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked337 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045639601761 7588555788482021817148292951248869163098486121121294416909941568329191913507864960 cert337 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045639601761 7588555788482021817148292951248869163098486121121294416909941568329191913507864960 6130525348172029544698242854289905529871611223443724342565054936254022442057252449 7588555788482021817149096420270998658236257102167464998211202669826083309925515648 ⟨199, of_decide_eq_true rfl⟩ cert338 cert431 (by decide +kernel) checked338 checked431
/-- The coverage subtree at node 432; `checked432` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert432 : Certificate 276 1228 1498 := (.reject ⟨1004, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked432 : Certificate.checkMask projection candidates clauses 6130525348173754981284137026214634723699409498760666538506836431395921676695551585 7588555788480296380561595310302010474132916864758181639666898971690401282451915136 cert432 = true := by
  decide +kernel
/-- The coverage subtree at node 336; `checked336` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert336 : Certificate 276 1228 1498 := .split ⟨230, of_decide_eq_true rfl⟩ cert337 cert432
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked336 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045639601761 7588555788480296380561595310302010474132916864758181639666898971690401282451915136 cert336 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045639601761 7588555788480296380561595310302010474132916864758181639666898971690401282451915136 6130525348173754981284137026214634723699409498760666538506836431395921676695551585 7588555788482021817148292951248869163098486121121294416909941568329191913507864960 ⟨230, of_decide_eq_true rfl⟩ cert337 cert432 (by decide +kernel) checked337 checked432
/-- The coverage subtree at node 433; `checked433` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert433 : Certificate 276 1228 1498 := (.reject ⟨991, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked433 : Certificate.checkMask projection candidates clauses 6130525348172056504644106535907570701748927262028227398408216375329612149249850977 7588555788480269420614928159662215807117829845127508002522476431117920178841665920 cert433 = true := by
  decide +kernel
/-- The coverage subtree at node 335; `checked335` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert335 : Certificate 276 1228 1498 := .split ⟨224, of_decide_eq_true rfl⟩ cert336 cert433
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked335 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045639601761 7588555788480269420614928159662215807117829845127508002522476431117920178841665920 cert335 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045639601761 7588555788480269420614928159662215807117829845127508002522476431117920178841665920 6130525348172056504644106535907570701748927262028227398408216375329612149249850977 7588555788480296380561595310302010474132916864758181639666898971690401282451915136 ⟨224, of_decide_eq_true rfl⟩ cert336 cert433 (by decide +kernel) checked336 checked433
/-- The coverage subtree at node 434; `checked434` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert434 : Certificate 276 1228 1498 := (.reject ⟨989, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked434 : Certificate.checkMask projection candidates clauses 6130525348172043024670772960587673368241383752212890579836005105043371597444726369 7588555788480255940641594584342318473610286335312171183950265160831679627036541312 cert434 = true := by
  decide +kernel
/-- The coverage subtree at node 334; `checked334` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert334 : Certificate 276 1228 1498 := .split ⟨223, of_decide_eq_true rfl⟩ cert335 cert434
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked334 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045639601761 7588555788480255940641594584342318473610286335312171183950265160831679627036541312 cert334 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045639601761 7588555788480255940641594584342318473610286335312171183950265160831679627036541312 6130525348172043024670772960587673368241383752212890579836005105043371597444726369 7588555788480269420614928159662215807117829845127508002522476431117920178841665920 ⟨223, of_decide_eq_true rfl⟩ cert335 cert434 (by decide +kernel) checked335 checked434
/-- The coverage subtree at node 435; `checked435` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert435 : Certificate 276 1228 1498 := (.reject ⟨954, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked435 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385270769190087093931574034907801196782381386395487616609 7588555788480255940641594584339325318257032646135690037412862213207424277188526464 cert435 = true := by
  decide +kernel
/-- The coverage subtree at node 333; `checked333` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert333 : Certificate 276 1228 1498 := .split ⟨171, of_decide_eq_true rfl⟩ cert334 cert435
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked333 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045639601761 7588555788480255940641594584339325318257032646135690037412862213207424277188526464 cert333 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045639601761 7588555788480255940641594584339325318257032646135690037412862213207424277188526464 6130525348172029544697439385270769190087093931574034907801196782381386395487616609 7588555788480255940641594584342318473610286335312171183950265160831679627036541312 ⟨171, of_decide_eq_true rfl⟩ cert334 cert435 (by decide +kernel) checked334 checked435
/-- The coverage subtree at node 436; `checked436` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert436 : Certificate 276 1228 1498 := (.reject ⟨935, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked436 : Certificate.checkMask projection candidates clauses 6130525348172029551279457614552600203353716972626955781194737297291450499034037857 7588555788480255934059576355054501149637155915906288017481918750673104823794090368 cert436 = true := by
  decide +kernel
/-- The coverage subtree at node 332; `checked332` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert332 : Certificate 276 1228 1498 := .split ⟨212, of_decide_eq_true rfl⟩ cert333 cert436
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked332 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045639601761 7588555788480255934059576355054501149637155915906288017481918750673104823794090368 cert332 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045639601761 7588555788480255934059576355054501149637155915906288017481918750673104823794090368 6130525348172029551279457614552600203353716972626955781194737297291450499034037857 7588555788480255940641594584339325318257032646135690037412862213207424277188526464 ⟨212, of_decide_eq_true rfl⟩ cert333 cert436 (by decide +kernel) checked333 checked436
/-- The coverage subtree at node 437; `checked437` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert437 : Certificate 276 1228 1498 := (.reject ⟨806, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked437 : Certificate.checkMask projection candidates clauses 6130525348172029544697439391397758198197395675830941869865030569232087534374010465 7588555788480255934059576348924518986173600482472899908880682016198148335059681664 cert437 = true := by
  decide +kernel
/-- The coverage subtree at node 331; `checked331` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert331 : Certificate 276 1228 1498 := .split ⟨182, of_decide_eq_true rfl⟩ cert332 cert437
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked331 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045639601761 7588555788480255934059576348924518986173600482472899908880682016198148335059681664 cert331 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045639601761 7588555788480255934059576348924518986173600482472899908880682016198148335059681664 6130525348172029544697439391397758198197395675830941869865030569232087534374010465 7588555788480255934059576355054501149637155915906288017481918750673104823794090368 ⟨182, of_decide_eq_true rfl⟩ cert332 cert437 (by decide +kernel) checked332 checked437
/-- The coverage subtree at node 438; `checked438` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert438 : Certificate 276 1228 1498 := (.reject ⟨784, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked438 : Certificate.checkMask projection candidates clauses 6130525348172029544697439386034023805166784671576727274838948426566500606731402849 7588555788480255934059576348158271215740656053293726395305527424388778773967880576 cert438 = true := by
  decide +kernel
/-- The coverage subtree at node 330; `checked330` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert330 : Certificate 276 1228 1498 := .split ⟨179, of_decide_eq_true rfl⟩ cert331 cert438
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked330 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045639601761 7588555788480255934059576348158271215740656053293726395305527424388778773967880576 cert330 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045639601761 7588555788480255934059576348158271215740656053293726395305527424388778773967880576 6130525348172029544697439386034023805166784671576727274838948426566500606731402849 7588555788480255934059576348924518986173600482472899908880682016198148335059681664 ⟨179, of_decide_eq_true rfl⟩ cert331 cert438 (by decide +kernel) checked331 checked438
/-- The coverage subtree at node 439; `checked439` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert439 : Certificate 276 1228 1498 := (.reject ⟨729, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked439 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385268150179152996953544613904580969203210162964370603617 7588555788480255934059576348157897071321499342146666251988352055935746855236878720 cert439 = true := by
  decide +kernel
/-- The coverage subtree at node 329; `checked329` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert329 : Certificate 276 1228 1498 := .split ⟨168, of_decide_eq_true rfl⟩ cert330 cert439
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked329 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045639601761 7588555788480255934059576348157897071321499342146666251988352055935746855236878720 cert329 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045639601761 7588555788480255934059576348157897071321499342146666251988352055935746855236878720 6130525348172029544697439385268150179152996953544613904580969203210162964370603617 7588555788480255934059576348158271215740656053293726395305527424388778773967880576 ⟨168, of_decide_eq_true rfl⟩ cert330 cert439 (by decide +kernel) checked330 checked439
/-- The coverage subtree at node 440; `checked440` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert440 : Certificate 276 1228 1498 := (.reject ⟨672, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked440 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034912246203985798746396079580938317937687445089 7588555788480255934059576348157897071143093380558421266856066309754559963189035392 cert440 = true := by
  decide +kernel
/-- The coverage subtree at node 328; `checked328` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert328 : Certificate 276 1228 1498 := .split ⟨147, of_decide_eq_true rfl⟩ cert329 cert440
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked328 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045639601761 7588555788480255934059576348157897071143093380558421266856066309754559963189035392 cert328 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045639601761 7588555788480255934059576348157897071143093380558421266856066309754559963189035392 6130525348172029544697439385267776034912246203985798746396079580938317937687445089 7588555788480255934059576348157897071321499342146666251988352055935746855236878720 ⟨147, of_decide_eq_true rfl⟩ cert329 cert440 (by decide +kernel) checked329 checked440
/-- The coverage subtree at node 441; `checked441` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert441 : Certificate 276 1228 1498 := (.reject ⟨665, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked441 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034744990614996819072834561693893455226392591969 7588555788480255934059576348157897071131943007959155955285298450618235782436045184 cert441 = true := by
  decide +kernel
/-- The coverage subtree at node 327; `checked327` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert327 : Certificate 276 1228 1498 := .split ⟨143, of_decide_eq_true rfl⟩ cert328 cert441
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked327 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045639601761 7588555788480255934059576348157897071131943007959155955285298450618235782436045184 cert327 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045639601761 7588555788480255934059576348157897071131943007959155955285298450618235782436045184 6130525348172029544697439385267776034744990614996819072834561693893455226392591969 7588555788480255934059576348157897071143093380558421266856066309754559963189035392 ⟨143, of_decide_eq_true rfl⟩ cert328 cert441 (by decide +kernel) checked328 checked441
/-- The coverage subtree at node 442; `checked442` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert442 : Certificate 276 1228 1498 := (.reject ⟨652, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked442 : Certificate.checkMask projection candidates clauses 6130528966674818210828546371861057556230960657084574562531420067806631292924903009 7588552169977467267928469361564615549634822593272135154017672217568735535150743936 cert442 = true := by
  decide +kernel
/-- The coverage subtree at node 326; `checked326` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert326 : Certificate 276 1228 1498 := .split ⟨251, of_decide_eq_true rfl⟩ cert327 cert442
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked326 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045639601761 7588552169977467267928469361564615549634822593272135154017672217568735535150743936 cert326 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045639601761 7588552169977467267928469361564615549634822593272135154017672217568735535150743936 6130528966674818210828546371861057556230960657084574562531420067806631292924903009 7588555788480255934059576348157897071131943007959155955285298450618235782436045184 ⟨251, of_decide_eq_true rfl⟩ cert327 cert442 (by decide +kernel) checked327 checked442
/-- The coverage subtree at node 443; `checked443` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert443 : Certificate 276 1228 1498 := (.reject ⟨58, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked443 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045640650337 7588552169977467267928469361564615549634822593272135154017672217568735535149695360 cert443 = true := by
  decide +kernel
/-- The coverage subtree at node 325; `checked325` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert325 : Certificate 276 1228 1498 := .split ⟨20, of_decide_eq_true rfl⟩ cert326 cert443
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked325 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045639601761 7588552169977467267928469361564615549634822593272135154017672217568735535149695360 cert325 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045639601761 7588552169977467267928469361564615549634822593272135154017672217568735535149695360 6130525348172029544697439385267776034733840242397553761263793834757131045640650337 7588552169977467267928469361564615549634822593272135154017672217568735535150743936 ⟨20, of_decide_eq_true rfl⟩ cert326 cert443 (by decide +kernel) checked326 checked443
/-- The coverage subtree at node 444; `checked444` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert444 : Certificate 276 1228 1498 := (.reject ⟨609, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked444 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131320517508705 7588552169977467267928469361564615549634822593272135154017672217568735260271788416 cert444 = true := by
  decide +kernel
/-- The coverage subtree at node 324; `checked324` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert324 : Certificate 276 1228 1498 := .split ⟨38, of_decide_eq_true rfl⟩ cert325 cert444
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked324 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045639601761 7588552169977467267928469361564615549634822593272135154017672217568735260271788416 cert324 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045639601761 7588552169977467267928469361564615549634822593272135154017672217568735260271788416 6130525348172029544697439385267776034733840242397553761263793834757131320517508705 7588552169977467267928469361564615549634822593272135154017672217568735535149695360 ⟨38, of_decide_eq_true rfl⟩ cert325 cert444 (by decide +kernel) checked325 checked444
/-- The coverage subtree at node 322; `checked322` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert322 : Certificate 276 1228 1498 := .split ⟨19, of_decide_eq_true rfl⟩ cert323 cert324
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked322 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045639077473 7588552169977467267928469361564615549634822593272135154017672217568735260271788416 cert322 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045639077473 7588552169977467267928469361564615549634822593272135154017672217568735260271788416 6130525348172029544697439385267776034733840242397553761263793834757131045639601761 7588552169977467267928469361564615549634822593272135154017672217568735260272312704 ⟨19, of_decide_eq_true rfl⟩ cert323 cert324 (by decide +kernel) checked323 checked324
/-- The coverage subtree at node 320; `checked320` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert320 : Certificate 276 1228 1498 := .split ⟨18, of_decide_eq_true rfl⟩ cert321 cert322
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked320 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045638815329 7588552169977467267928469361564615549634822593272135154017672217568735260271788416 cert320 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045638815329 7588552169977467267928469361564615549634822593272135154017672217568735260271788416 6130525348172029544697439385267776034733840242397553761263793834757131045639077473 7588552169977467267928469361564615549634822593272135154017672217568735260272050560 ⟨18, of_decide_eq_true rfl⟩ cert321 cert322 (by decide +kernel) checked321 checked322
/-- The coverage subtree at node 445; `checked445` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert445 : Certificate 276 1228 1498 := (.reject ⟨176, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked445 : Certificate.checkMask projection candidates clauses 6130525348199636530084601640417515058182948344207358197152475380977781142534012513 7588552169949860282541307106414876526185714491462330718128990671348085163376591232 cert445 = true := by
  decide +kernel
/-- The coverage subtree at node 319; `checked319` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert319 : Certificate 276 1228 1498 := .split ⟨234, of_decide_eq_true rfl⟩ cert320 cert445
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked319 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045638815329 7588552169949860282541307106414876526185714491462330718128990671348085163376591232 cert319 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045638815329 7588552169949860282541307106414876526185714491462330718128990671348085163376591232 6130525348199636530084601640417515058182948344207358197152475380977781142534012513 7588552169977467267928469361564615549634822593272135154017672217568735260271788416 ⟨234, of_decide_eq_true rfl⟩ cert320 cert445 (by decide +kernel) checked320 checked445
/-- The coverage subtree at node 446; `checked446` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert446 : Certificate 276 1228 1498 := (.reject ⟨216, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked446 : Certificate.checkMask projection candidates clauses 13719075708428783727976587458797146763805741957444973766153686060299725909721661025 1809693106099262159032885505797113812776414910713239098445805490299293745536 cert446 = true := by
  decide +kernel
/-- The coverage subtree at node 318; `checked318` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert318 : Certificate 276 1228 1498 := .split ⟨272, of_decide_eq_true rfl⟩ cert319 cert446
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked318 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045638815329 1809693106099262159032885505797113812776414910713239098445805490299293745536 cert318 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045638815329 1809693106099262159032885505797113812776414910713239098445805490299293745536 13719075708428783727976587458797146763805741957444973766153686060299725909721661025 7588552169949860282541307106414876526185714491462330718128990671348085163376591232 ⟨272, of_decide_eq_true rfl⟩ cert319 cert446 (by decide +kernel) checked319 checked446
/-- The coverage subtree at node 447; `checked447` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert447 : Certificate 276 1228 1498 := (.reject ⟨569, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked447 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840247714465744403457326372359286760193633 1809693106099262159032885505797113812771097998730099434954190262058172367232 cert447 = true := by
  decide +kernel
/-- The coverage subtree at node 317; `checked317` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert317 : Certificate 276 1228 1498 := .split ⟨122, of_decide_eq_true rfl⟩ cert318 cert447
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked317 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045638815329 1809693106099262159032885505797113812771097998730099434954190262058172367232 cert317 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045638815329 1809693106099262159032885505797113812771097998730099434954190262058172367232 6130525348172029544697439385267776034733840247714465744403457326372359286760193633 1809693106099262159032885505797113812776414910713239098445805490299293745536 ⟨122, of_decide_eq_true rfl⟩ cert318 cert447 (by decide +kernel) checked318 checked447
/-- The coverage subtree at node 448; `checked448` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert448 : Certificate 276 1228 1498 := (.reject ⟨522, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked448 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242439092136132072455785375016272576097 1809693106099262159032885505797113812771056460355231156333162018087538606464 cert448 = true := by
  decide +kernel
/-- The coverage subtree at node 316; `checked316` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert316 : Certificate 276 1228 1498 := .split ⟨115, of_decide_eq_true rfl⟩ cert317 cert448
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked316 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045638815329 1809693106099262159032885505797113812771056460355231156333162018087538606464 cert316 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045638815329 1809693106099262159032885505797113812771056460355231156333162018087538606464 6130525348172029544697439385267776034733840242439092136132072455785375016272576097 1809693106099262159032885505797113812771097998730099434954190262058172367232 ⟨115, of_decide_eq_true rfl⟩ cert317 cert448 (by decide +kernel) checked317 checked448
/-- The coverage subtree at node 449; `checked449` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert449 : Certificate 276 1228 1498 := (.reject ⟨510, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked449 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242400149909693061248571396293803425377 1809693106099262159032885505797113812771053864206801888919347752839373996416 cert449 = true := by
  decide +kernel
/-- The coverage subtree at node 315; `checked315` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert315 : Certificate 276 1228 1498 := .split ⟨111, of_decide_eq_true rfl⟩ cert316 cert449
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked315 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045638815329 1809693106099262159032885505797113812771053864206801888919347752839373996416 cert315 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045638815329 1809693106099262159032885505797113812771053864206801888919347752839373996416 6130525348172029544697439385267776034733840242400149909693061248571396293803425377 1809693106099262159032885505797113812771056460355231156333162018087538606464 ⟨111, of_decide_eq_true rfl⟩ cert316 cert449 (by decide +kernel) checked316 checked449
/-- The coverage subtree at node 450; `checked450` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert450 : Certificate 276 1228 1498 := (.reject ⟨500, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked450 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242397634890902208441438826834643959393 1809693106099262159032885505797113812771053783077163474312666057050368852352 cert450 = true := by
  decide +kernel
/-- The coverage subtree at node 314; `checked314` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert314 : Certificate 276 1228 1498 := .split ⟨106, of_decide_eq_true rfl⟩ cert315 cert450
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked314 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045638815329 1809693106099262159032885505797113812771053783077163474312666057050368852352 cert314 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045638815329 1809693106099262159032885505797113812771053783077163474312666057050368852352 6130525348172029544697439385267776034733840242397634890902208441438826834643959393 1809693106099262159032885505797113812771053864206801888919347752839373996416 ⟨106, of_decide_eq_true rfl⟩ cert315 cert450 (by decide +kernel) checked315 checked450
/-- The coverage subtree at node 451; `checked451` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert451 : Certificate 276 1228 1498 := (.reject ⟨468, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked451 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242397553781070834463323215444024802913 1809693106099262159032885505797113812771053783057356433684099972651982864768 cert451 = true := by
  decide +kernel
/-- The coverage subtree at node 313; `checked313` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert313 : Certificate 276 1228 1498 := .split ⟨94, of_decide_eq_true rfl⟩ cert314 cert451
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked313 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045638815329 1809693106099262159032885505797113812771053783057356433684099972651982864768 cert313 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544697439385267776034733840242397553761263793834757131045638815329 1809693106099262159032885505797113812771053783057356433684099972651982864768 6130525348172029544697439385267776034733840242397553781070834463323215444024802913 1809693106099262159032885505797113812771053783077163474312666057050368852352 ⟨94, of_decide_eq_true rfl⟩ cert314 cert451 (by decide +kernel) checked314 checked451
/-- The coverage subtree at node 311; `checked311` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert311 : Certificate 276 1228 1498 := .split ⟨113, of_decide_eq_true rfl⟩ cert312 cert313
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked311 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242387169167546724179500070052980375137 1809693106099262159032885505797113812771053783057356433684099972651982864768 cert311 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544697439385267776034733840242387169167546724179500070052980375137 1809693106099262159032885505797113812771053783057356433684099972651982864768 6130525348172029544697439385267776034733840242397553761263793834757131045638815329 1809693106099262159032885505797113812771064167651073503339357033644641304960 ⟨113, of_decide_eq_true rfl⟩ cert312 cert313 (by decide +kernel) checked312 checked313
/-- The coverage subtree at node 452; `checked452` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert452 : Certificate 276 1228 1498 := (.reject ⟨444, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked452 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242387169170022604258070830602778623585 1809693106099262159032885505797113812771053783054880553605529212102184616320 cert452 = true := by
  decide +kernel
/-- The coverage subtree at node 310; `checked310` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert310 : Certificate 276 1228 1498 := .split ⟨91, of_decide_eq_true rfl⟩ cert311 cert452
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked310 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242387169167546724179500070052980375137 1809693106099262159032885505797113812771053783054880553605529212102184616320 cert310 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544697439385267776034733840242387169167546724179500070052980375137 1809693106099262159032885505797113812771053783054880553605529212102184616320 6130525348172029544697439385267776034733840242387169170022604258070830602778623585 1809693106099262159032885505797113812771053783057356433684099972651982864768 ⟨91, of_decide_eq_true rfl⟩ cert311 cert452 (by decide +kernel) checked311 checked452
/-- The coverage subtree at node 453; `checked453` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert453 : Certificate 276 1228 1498 := (.reject ⟨436, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked453 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242387169167701466684410742587342765665 1809693106099262159032885505797113812771053783054725811100618539567822225792 cert453 = true := by
  decide +kernel
/-- The coverage subtree at node 309; `checked309` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert309 : Certificate 276 1228 1498 := .split ⟨87, of_decide_eq_true rfl⟩ cert310 cert453
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked309 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242387169167546724179500070052980375137 1809693106099262159032885505797113812771053783054725811100618539567822225792 cert309 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544697439385267776034733840242387169167546724179500070052980375137 1809693106099262159032885505797113812771053783054725811100618539567822225792 6130525348172029544697439385267776034733840242387169167701466684410742587342765665 1809693106099262159032885505797113812771053783054880553605529212102184616320 ⟨87, of_decide_eq_true rfl⟩ cert310 cert453 (by decide +kernel) checked310 checked453
/-- The coverage subtree at node 454; `checked454` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert454 : Certificate 276 1228 1498 := (.reject ⟨173, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked454 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242387169167624095431955406320161570401 1809693106099262159032885505797113812771053783054648439848163203300641030528 cert454 = true := by
  decide +kernel
/-- The coverage subtree at node 308; `checked308` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert308 : Certificate 276 1228 1498 := .split ⟨86, of_decide_eq_true rfl⟩ cert309 cert454
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked308 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242387169167546724179500070052980375137 1809693106099262159032885505797113812771053783054648439848163203300641030528 cert308 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544697439385267776034733840242387169167546724179500070052980375137 1809693106099262159032885505797113812771053783054648439848163203300641030528 6130525348172029544697439385267776034733840242387169167624095431955406320161570401 1809693106099262159032885505797113812771053783054725811100618539567822225792 ⟨86, of_decide_eq_true rfl⟩ cert309 cert454 (by decide +kernel) checked309 checked454
/-- The coverage subtree at node 455; `checked455` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert455 : Certificate 276 1228 1498 := (.reject ⟨427, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked455 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242387169167585409805727738186570972769 1809693106099262159032885505797113812771053783054609754221935535167050432896 cert455 = true := by
  decide +kernel
/-- The coverage subtree at node 307; `checked307` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert307 : Certificate 276 1228 1498 := .split ⟨85, of_decide_eq_true rfl⟩ cert308 cert455
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked307 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242387169167546724179500070052980375137 1809693106099262159032885505797113812771053783054609754221935535167050432896 cert307 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544697439385267776034733840242387169167546724179500070052980375137 1809693106099262159032885505797113812771053783054609754221935535167050432896 6130525348172029544697439385267776034733840242387169167585409805727738186570972769 1809693106099262159032885505797113812771053783054648439848163203300641030528 ⟨85, of_decide_eq_true rfl⟩ cert308 cert455 (by decide +kernel) checked308 checked455
/-- The coverage subtree at node 456; `checked456` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert456 : Certificate 276 1228 1498 := (.reject ⟨425, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked456 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242387169167556395586056987086378024545 1809693106099262159032885505797113812771053783054600082815378618133652783488 cert456 = true := by
  decide +kernel
/-- The coverage subtree at node 306; `checked306` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert306 : Certificate 276 1228 1498 := .split ⟨83, of_decide_eq_true rfl⟩ cert307 cert456
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked306 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242387169167546724179500070052980375137 1809693106099262159032885505797113812771053783054600082815378618133652783488 cert306 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544697439385267776034733840242387169167546724179500070052980375137 1809693106099262159032885505797113812771053783054600082815378618133652783488 6130525348172029544697439385267776034733840242387169167556395586056987086378024545 1809693106099262159032885505797113812771053783054609754221935535167050432896 ⟨83, of_decide_eq_true rfl⟩ cert307 cert456 (by decide +kernel) checked307 checked456
/-- The coverage subtree at node 457; `checked457` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert457 : Certificate 276 1228 1498 := (.reject ⟨391, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked457 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242387169167546875295227521881627213409 1809693106099262159032885505797113812771053783054599931699651166305005945216 cert457 = true := by
  decide +kernel
/-- The coverage subtree at node 305; `checked305` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert305 : Certificate 276 1228 1498 := .split ⟨77, of_decide_eq_true rfl⟩ cert306 cert457
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked305 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242387169167546724179500070052980375137 1809693106099262159032885505797113812771053783054599931699651166305005945216 cert305 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544697439385267776034733840242387169167546724179500070052980375137 1809693106099262159032885505797113812771053783054599931699651166305005945216 6130525348172029544697439385267776034733840242387169167546875295227521881627213409 1809693106099262159032885505797113812771053783054600082815378618133652783488 ⟨77, of_decide_eq_true rfl⟩ cert306 cert457 (by decide +kernel) checked306 checked457
/-- The coverage subtree at node 458; `checked458` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert458 : Certificate 276 1228 1498 := (.reject ⟨383, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked458 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242387818204654041032953636365021527649 1809693106099262159032885505797113812771053134017492614846197599992964792704 cert458 = true := by
  decide +kernel
/-- The coverage subtree at node 304; `checked304` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert304 : Certificate 276 1228 1498 := .split ⟨109, of_decide_eq_true rfl⟩ cert305 cert458
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked304 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242387169167546724179500070052980375137 1809693106099262159032885505797113812771053134017492614846197599992964792704 cert304 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544697439385267776034733840242387169167546724179500070052980375137 1809693106099262159032885505797113812771053134017492614846197599992964792704 6130525348172029544697439385267776034733840242387818204654041032953636365021527649 1809693106099262159032885505797113812771053783054599931699651166305005945216 ⟨109, of_decide_eq_true rfl⟩ cert305 cert458 (by decide +kernel) checked305 checked458
/-- The coverage subtree at node 459; `checked459` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert459 : Certificate 276 1228 1498 := (.reject ⟨327, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked459 : Certificate.checkMask projection candidates clauses 6130525348172029544697841119778840782302725732910254458197354730248515751189200481 1809693106099261757298374441049544927280530048726841984295449154294755967360 cert459 = true := by
  decide +kernel
/-- The coverage subtree at node 303; `checked303` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert303 : Certificate 276 1228 1498 := .split ⟨198, of_decide_eq_true rfl⟩ cert304 cert459
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked303 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242387169167546724179500070052980375137 1809693106099261757298374441049544927280530048726841984295449154294755967360 cert303 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544697439385267776034733840242387169167546724179500070052980375137 1809693106099261757298374441049544927280530048726841984295449154294755967360 6130525348172029544697841119778840782302725732910254458197354730248515751189200481 1809693106099262159032885505797113812771053134017492614846197599992964792704 ⟨198, of_decide_eq_true rfl⟩ cert304 cert459 (by decide +kernel) checked304 checked459
/-- The coverage subtree at node 460; `checked460` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert460 : Certificate 276 1228 1498 := (.reject ⟨303, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked460 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242387169167546724253287046347818581601 1809693106099261757298374441049544927280530048726841984221662177999917760896 cert460 = true := by
  decide +kernel
/-- The coverage subtree at node 302; `checked302` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert302 : Certificate 276 1228 1498 := .split ⟨66, of_decide_eq_true rfl⟩ cert303 cert460
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked302 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242387169167546724179500070052980375137 1809693106099261757298374441049544927280530048726841984221662177999917760896 cert302 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544697439385267776034733840242387169167546724179500070052980375137 1809693106099261757298374441049544927280530048726841984221662177999917760896 6130525348172029544697439385267776034733840242387169167546724253287046347818581601 1809693106099261757298374441049544927280530048726841984295449154294755967360 ⟨66, of_decide_eq_true rfl⟩ cert303 cert460 (by decide +kernel) checked303 checked460
/-- The coverage subtree at node 461; `checked461` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert461 : Certificate 276 1228 1498 := (.reject ⟨254, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked461 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242387169167546724179572127647018303073 1809693106099261757298374441049544927280530048726841984221590120405879832960 cert461 = true := by
  decide +kernel
/-- The coverage subtree at node 301; `checked301` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert301 : Certificate 276 1228 1498 := .split ⟨56, of_decide_eq_true rfl⟩ cert302 cert461
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked301 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242387169167546724179500070052980375137 1809693106099261757298374441049544927280530048726841984221590120405879832960 cert301 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544697439385267776034733840242387169167546724179500070052980375137 1809693106099261757298374441049544927280530048726841984221590120405879832960 6130525348172029544697439385267776034733840242387169167546724179572127647018303073 1809693106099261757298374441049544927280530048726841984221662177999917760896 ⟨56, of_decide_eq_true rfl⟩ cert302 cert461 (by decide +kernel) checked302 checked461
/-- The coverage subtree at node 462; `checked462` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert462 : Certificate 276 1228 1498 := (.reject ⟨21, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked462 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242387169167546724179500070052980375265 1809693106099261757298374441049544927280530048726841984221590120405879832832 cert462 = true := by
  decide +kernel
/-- The coverage subtree at node 300; `checked300` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert300 : Certificate 276 1228 1498 := .split ⟨7, of_decide_eq_true rfl⟩ cert301 cert462
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked300 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242387169167546724179500070052980375137 1809693106099261757298374441049544927280530048726841984221590120405879832832 cert300 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544697439385267776034733840242387169167546724179500070052980375137 1809693106099261757298374441049544927280530048726841984221590120405879832832 6130525348172029544697439385267776034733840242387169167546724179500070052980375265 1809693106099261757298374441049544927280530048726841984221590120405879832960 ⟨7, of_decide_eq_true rfl⟩ cert301 cert462 (by decide +kernel) checked301 checked462
/-- The coverage subtree at node 463; `checked463` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert463 : Certificate 276 1228 1498 := (.reject ⟨244, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked463 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242387169167546799737363795967303794273 1809693106099261757298374441049544927280530048726841908663726394491556413696 cert463 = true := by
  decide +kernel
/-- The coverage subtree at node 299; `checked299` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert299 : Certificate 276 1228 1498 := .split ⟨76, of_decide_eq_true rfl⟩ cert300 cert463
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked299 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242387169167546724179500070052980375137 1809693106099261757298374441049544927280530048726841908663726394491556413696 cert299 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544697439385267776034733840242387169167546724179500070052980375137 1809693106099261757298374441049544927280530048726841908663726394491556413696 6130525348172029544697439385267776034733840242387169167546799737363795967303794273 1809693106099261757298374441049544927280530048726841984221590120405879832832 ⟨76, of_decide_eq_true rfl⟩ cert300 cert463 (by decide +kernel) checked300 checked463
/-- The coverage subtree at node 464; `checked464` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert464 : Certificate 276 1228 1498 := (.reject ⟨129, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked464 : Certificate.checkMask projection candidates clauses 6130525348172029544697440169905492958068935721860847068505026192294500610984689249 1809693106099261756513736724126209831801056370825883606650931963933552099584 cert464 = true := by
  decide +kernel
/-- The coverage subtree at node 298; `checked298` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert298 : Certificate 276 1228 1498 := .split ⟨189, of_decide_eq_true rfl⟩ cert299 cert464
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked298 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242387169167546724179500070052980375137 1809693106099261756513736724126209831801056370825883606650931963933552099584 cert298 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544697439385267776034733840242387169167546724179500070052980375137 1809693106099261756513736724126209831801056370825883606650931963933552099584 6130525348172029544697440169905492958068935721860847068505026192294500610984689249 1809693106099261757298374441049544927280530048726841908663726394491556413696 ⟨189, of_decide_eq_true rfl⟩ cert299 cert464 (by decide +kernel) checked299 checked464
/-- The coverage subtree at node 465; `checked465` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert465 : Certificate 276 1228 1498 := (.reject ⟨215, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked465 : Certificate.checkMask projection candidates clauses 6130527157423423877762992878564416795482400449730679568180537296024820176623025761 441711766196203020440083365461271593712860425249793534407213809909448960 cert465 = true := by
  decide +kernel
/-- The coverage subtree at node 297; `checked297` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert297 : Certificate 276 1228 1498 := .split ⟨250, of_decide_eq_true rfl⟩ cert298 cert465
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked297 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242387169167546724179500070052980375137 441711766196203020440083365461271593712860425249793534407213809909448960 cert297 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544697439385267776034733840242387169167546724179500070052980375137 441711766196203020440083365461271593712860425249793534407213809909448960 6130527157423423877762992878564416795482400449730679568180537296024820176623025761 1809693106099261756513736724126209831801056370825883606650931963933552099584 ⟨250, of_decide_eq_true rfl⟩ cert298 cert465 (by decide +kernel) checked298 checked465
/-- The coverage subtree at node 466; `checked466` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert466 : Certificate 276 1228 1498 := (.reject ⟨212, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked466 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242392361464405259007128600549309595233 441711766196203020440083365461271593707668128391258706778683313580228864 cert466 = true := by
  decide +kernel
/-- The coverage subtree at node 296; `checked296` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert296 : Certificate 276 1228 1498 := .split ⟨112, of_decide_eq_true rfl⟩ cert297 cert466
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked296 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242387169167546724179500070052980375137 441711766196203020440083365461271593707668128391258706778683313580228864 cert296 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544697439385267776034733840242387169167546724179500070052980375137 441711766196203020440083365461271593707668128391258706778683313580228864 6130525348172029544697439385267776034733840242392361464405259007128600549309595233 441711766196203020440083365461271593712860425249793534407213809909448960 ⟨112, of_decide_eq_true rfl⟩ cert297 cert466 (by decide +kernel) checked297 checked466
/-- The coverage subtree at node 467; `checked467` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert467 : Certificate 276 1228 1498 := (.reject ⟨38, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked467 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242387169167546724179500070052980391521 441711766196203020440083365461271593707668128391258706778683313580212480 cert467 = true := by
  decide +kernel
/-- The coverage subtree at node 295; `checked295` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert295 : Certificate 276 1228 1498 := .split ⟨14, of_decide_eq_true rfl⟩ cert296 cert467
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked295 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242387169167546724179500070052980375137 441711766196203020440083365461271593707668128391258706778683313580212480 cert295 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544697439385267776034733840242387169167546724179500070052980375137 441711766196203020440083365461271593707668128391258706778683313580212480 6130525348172029544697439385267776034733840242387169167546724179500070052980391521 441711766196203020440083365461271593707668128391258706778683313580228864 ⟨14, of_decide_eq_true rfl⟩ cert296 cert467 (by decide +kernel) checked296 checked467
/-- The coverage subtree at node 468; `checked468` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert468 : Certificate 276 1228 1498 := (.reject ⟨136, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked468 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242387169167546724197946814126689926753 441711766196203020440083365461271593707668128391258688331939239870660864 cert468 = true := by
  decide +kernel
/-- The coverage subtree at node 294; `checked294` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert294 : Certificate 276 1228 1498 := .split ⟨64, of_decide_eq_true rfl⟩ cert295 cert468
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked294 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242387169167546724179500070052980375137 441711766196203020440083365461271593707668128391258688331939239870660864 cert294 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544697439385267776034733840242387169167546724179500070052980375137 441711766196203020440083365461271593707668128391258688331939239870660864 6130525348172029544697439385267776034733840242387169167546724197946814126689926753 441711766196203020440083365461271593707668128391258706778683313580212480 ⟨64, of_decide_eq_true rfl⟩ cert295 cert468 (by decide +kernel) checked295 checked468
/-- The coverage subtree at node 292; `checked292` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert292 : Certificate 276 1228 1498 := .split ⟨30, of_decide_eq_true rfl⟩ cert293 cert294
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked292 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242387169167546724179500070051906633313 441711766196203020440083365461271593707668128391258688331939239870660864 cert292 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544697439385267776034733840242387169167546724179500070051906633313 441711766196203020440083365461271593707668128391258688331939239870660864 6130525348172029544697439385267776034733840242387169167546724179500070052980375137 441711766196203020440083365461271593707668128391258688331939240944402688 ⟨30, of_decide_eq_true rfl⟩ cert293 cert294 (by decide +kernel) checked293 checked294
/-- The coverage subtree at node 469; `checked469` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert469 : Certificate 276 1228 1498 := (.reject ⟨65, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked469 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242387169167546724179500070051915021921 441711766196203020440083365461271593707668128391258688331939239862272256 cert469 = true := by
  decide +kernel
/-- The coverage subtree at node 291; `checked291` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert291 : Certificate 276 1228 1498 := .split ⟨23, of_decide_eq_true rfl⟩ cert292 cert469
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked291 : Certificate.checkMask projection candidates clauses 6130525348172029544697439385267776034733840242387169167546724179500070051906633313 441711766196203020440083365461271593707668128391258688331939239862272256 cert291 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544697439385267776034733840242387169167546724179500070051906633313 441711766196203020440083365461271593707668128391258688331939239862272256 6130525348172029544697439385267776034733840242387169167546724179500070051915021921 441711766196203020440083365461271593707668128391258688331939239870660864 ⟨23, of_decide_eq_true rfl⟩ cert292 cert469 (by decide +kernel) checked292 checked469
/-- The coverage subtree at node 289; `checked289` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert289 : Certificate 276 1228 1498 := .split ⟨202, of_decide_eq_true rfl⟩ cert290 cert291
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked289 : Certificate.checkMask projection candidates clauses 6130525348172029544691011633090740073631672394017804517136635367524938880565427809 441711766196203020440083365461271593707668128391258688331939239862272256 cert289 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544691011633090740073631672394017804517136635367524938880565427809 441711766196203020440083365461271593707668128391258688331939239862272256 6130525348172029544697439385267776034733840242387169167546724179500070051906633313 441711766202630772617119326563439442077032778801347500307070411203477760 ⟨202, of_decide_eq_true rfl⟩ cert290 cert291 (by decide +kernel) checked290 checked291
/-- The coverage subtree at node 470; `checked470` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert470 : Certificate 276 1228 1498 := (.reject ⟨59, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked470 : Certificate.checkMask projection candidates clauses 6130525348172029544691011633090740073631672396676260508706467113332553001126116961 441711766196203020440083365461271591049212136821426942524325119301583104 cert470 = true := by
  decide +kernel
/-- The coverage subtree at node 288; `checked288` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert288 : Certificate 276 1228 1498 := .split ⟨121, of_decide_eq_true rfl⟩ cert289 cert470
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked288 : Certificate.checkMask projection candidates clauses 6130525348172029544691011633090740073631672394017804517136635367524938880565427809 441711766196203020440083365461271591049212136821426942524325119301583104 cert288 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544691011633090740073631672394017804517136635367524938880565427809 441711766196203020440083365461271591049212136821426942524325119301583104 6130525348172029544691011633090740073631672396676260508706467113332553001126116961 441711766196203020440083365461271593707668128391258688331939239862272256 ⟨121, of_decide_eq_true rfl⟩ cert289 cert470 (by decide +kernel) checked289 checked470
/-- The coverage subtree at node 471; `checked471` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert471 : Certificate 276 1228 1498 := (.reject ⟨52, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked471 : Certificate.checkMask projection candidates clauses 6130525348172029544691011633090740073631672394017804517136635367524938880565493345 441711766196203020440083365461271591049212136821426942524325119301517568 cert471 = true := by
  decide +kernel
/-- The coverage subtree at node 287; `checked287` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert287 : Certificate 276 1228 1498 := .split ⟨16, of_decide_eq_true rfl⟩ cert288 cert471
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked287 : Certificate.checkMask projection candidates clauses 6130525348172029544691011633090740073631672394017804517136635367524938880565427809 441711766196203020440083365461271591049212136821426942524325119301517568 cert287 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544691011633090740073631672394017804517136635367524938880565427809 441711766196203020440083365461271591049212136821426942524325119301517568 6130525348172029544691011633090740073631672394017804517136635367524938880565493345 441711766196203020440083365461271591049212136821426942524325119301583104 ⟨16, of_decide_eq_true rfl⟩ cert288 cert471 (by decide +kernel) checked288 checked471
/-- The coverage subtree at node 472; `checked472` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert472 : Certificate 276 1228 1498 := (.reject ⟨28, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked472 : Certificate.checkMask projection candidates clauses 6130525348172029544691011633090740073631672394017804517136635367524938880565428065 441711766196203020440083365461271591049212136821426942524325119301517312 cert472 = true := by
  decide +kernel
/-- The coverage subtree at node 286; `checked286` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert286 : Certificate 276 1228 1498 := .split ⟨8, of_decide_eq_true rfl⟩ cert287 cert472
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked286 : Certificate.checkMask projection candidates clauses 6130525348172029544691011633090740073631672394017804517136635367524938880565427809 441711766196203020440083365461271591049212136821426942524325119301517312 cert286 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544691011633090740073631672394017804517136635367524938880565427809 441711766196203020440083365461271591049212136821426942524325119301517312 6130525348172029544691011633090740073631672394017804517136635367524938880565428065 441711766196203020440083365461271591049212136821426942524325119301517568 ⟨8, of_decide_eq_true rfl⟩ cert287 cert472 (by decide +kernel) checked287 checked472
/-- The coverage subtree at node 473; `checked473` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert473 : Certificate 276 1228 1498 := (.reject ⟨45, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked473 : Certificate.checkMask projection candidates clauses 6130525348172029544692618571134999063907214356110145679739157570518721673400729185 441711766194596082395824375185729628956870974218904739530542326466215936 cert473 = true := by
  decide +kernel
/-- The coverage subtree at node 285; `checked285` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert285 : Certificate 276 1228 1498 := .split ⟨200, of_decide_eq_true rfl⟩ cert286 cert473
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked285 : Certificate.checkMask projection candidates clauses 6130525348172029544691011633090740073631672394017804517136635367524938880565427809 441711766194596082395824375185729628956870974218904739530542326466215936 cert285 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544691011633090740073631672394017804517136635367524938880565427809 441711766194596082395824375185729628956870974218904739530542326466215936 6130525348172029544692618571134999063907214356110145679739157570518721673400729185 441711766196203020440083365461271591049212136821426942524325119301517312 ⟨200, of_decide_eq_true rfl⟩ cert286 cert473 (by decide +kernel) checked286 checked473
/-- The coverage subtree at node 474; `checked474` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert474 : Certificate 276 1228 1498 := (.reject ⟨44, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked474 : Certificate.checkMask projection candidates clauses 6130525348172029544691011633090740073631672394017804517136635367524938884860395105 441711766194596082395824375185729628956870974218904739530542322171248640 cert474 = true := by
  decide +kernel
/-- The coverage subtree at node 284; `checked284` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert284 : Certificate 276 1228 1498 := .split ⟨32, of_decide_eq_true rfl⟩ cert285 cert474
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked284 : Certificate.checkMask projection candidates clauses 6130525348172029544691011633090740073631672394017804517136635367524938880565427809 441711766194596082395824375185729628956870974218904739530542322171248640 cert284 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544691011633090740073631672394017804517136635367524938880565427809 441711766194596082395824375185729628956870974218904739530542322171248640 6130525348172029544691011633090740073631672394017804517136635367524938884860395105 441711766194596082395824375185729628956870974218904739530542326466215936 ⟨32, of_decide_eq_true rfl⟩ cert285 cert474 (by decide +kernel) checked285 checked474
/-- The coverage subtree at node 475; `checked475` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert475 : Certificate 276 1228 1498 := (.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨18, of_decide_eq_true rfl⟩
(.split ⟨108, of_decide_eq_true rfl⟩
(.split ⟨70, of_decide_eq_true rfl⟩
(.split ⟨91, of_decide_eq_true rfl⟩
(.reject ⟨587, of_decide_eq_true rfl⟩)
(.split ⟨66, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.reject ⟨444, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨14, of_decide_eq_true rfl⟩)
(.split ⟨179, of_decide_eq_true rfl⟩
(.reject ⟨18, of_decide_eq_true rfl⟩)
(.split ⟨182, of_decide_eq_true rfl⟩
(.reject ⟨19, of_decide_eq_true rfl⟩)
(.split ⟨76, of_decide_eq_true rfl⟩
(.reject ⟨21, of_decide_eq_true rfl⟩)
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨57, of_decide_eq_true rfl⟩)
(.split ⟨38, of_decide_eq_true rfl⟩
(.reject ⟨58, of_decide_eq_true rfl⟩)
(.split ⟨201, of_decide_eq_true rfl⟩
(.reject ⟨83, of_decide_eq_true rfl⟩)
(.split ⟨64, of_decide_eq_true rfl⟩
(.reject ⟨244, of_decide_eq_true rfl⟩)
(.split ⟨27, of_decide_eq_true rfl⟩
(.split ⟨200, of_decide_eq_true rfl⟩
(.reject ⟨136, of_decide_eq_true rfl⟩)
(.split ⟨230, of_decide_eq_true rfl⟩
(.reject ⟨103, of_decide_eq_true rfl⟩)
(.split ⟨272, of_decide_eq_true rfl⟩
(.reject ⟨248, of_decide_eq_true rfl⟩)
(.split ⟨138, of_decide_eq_true rfl⟩
(.reject ⟨147, of_decide_eq_true rfl⟩)
(.split ⟨81, of_decide_eq_true rfl⟩
(.reject ⟨201, of_decide_eq_true rfl⟩)
(.split ⟨122, of_decide_eq_true rfl⟩
(.reject ⟨216, of_decide_eq_true rfl⟩)
(.split ⟨32, of_decide_eq_true rfl⟩
(.reject ⟨260, of_decide_eq_true rfl⟩)
(.split ⟨30, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.reject ⟨262, of_decide_eq_true rfl⟩)
(.split ⟨143, of_decide_eq_true rfl⟩
(.reject ⟨267, of_decide_eq_true rfl⟩)
(.split ⟨162, of_decide_eq_true rfl⟩
(.reject ⟨268, of_decide_eq_true rfl⟩)
(.split ⟨251, of_decide_eq_true rfl⟩
(.reject ⟨286, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨354, of_decide_eq_true rfl⟩)
(.split ⟨54, of_decide_eq_true rfl⟩
(.reject ⟨358, of_decide_eq_true rfl⟩)
(.split ⟨250, of_decide_eq_true rfl⟩
(.reject ⟨106, of_decide_eq_true rfl⟩)
(.split ⟨223, of_decide_eq_true rfl⟩
(.reject ⟨185, of_decide_eq_true rfl⟩)
(.split ⟨24, of_decide_eq_true rfl⟩
(.reject ⟨204, of_decide_eq_true rfl⟩)
(.split ⟨120, of_decide_eq_true rfl⟩
(.reject ⟨81, of_decide_eq_true rfl⟩)
(.split ⟨232, of_decide_eq_true rfl⟩
(.reject ⟨332, of_decide_eq_true rfl⟩)
(.split ⟨229, of_decide_eq_true rfl⟩
(.reject ⟨104, of_decide_eq_true rfl⟩)
(.split ⟨77, of_decide_eq_true rfl⟩
(.reject ⟨359, of_decide_eq_true rfl⟩)
(.split ⟨85, of_decide_eq_true rfl⟩
(.reject ⟨360, of_decide_eq_true rfl⟩)
(.split ⟨224, of_decide_eq_true rfl⟩
(.reject ⟨186, of_decide_eq_true rfl⟩)
(.split ⟨87, of_decide_eq_true rfl⟩
(.reject ⟨361, of_decide_eq_true rfl⟩)
(.split ⟨147, of_decide_eq_true rfl⟩
(.reject ⟨366, of_decide_eq_true rfl⟩)
(.split ⟨246, of_decide_eq_true rfl⟩
(.reject ⟨374, of_decide_eq_true rfl⟩)
(.split ⟨256, of_decide_eq_true rfl⟩
(.reject ⟨375, of_decide_eq_true rfl⟩)
(.split ⟨75, of_decide_eq_true rfl⟩
(.reject ⟨414, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨314, of_decide_eq_true rfl⟩)
(.split ⟨247, of_decide_eq_true rfl⟩
(.reject ⟨315, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.reject ⟨319, of_decide_eq_true rfl⟩)
(.split ⟨248, of_decide_eq_true rfl⟩
(.reject ⟨320, of_decide_eq_true rfl⟩)
(.split ⟨80, of_decide_eq_true rfl⟩
(.reject ⟨415, of_decide_eq_true rfl⟩)
(.split ⟨121, of_decide_eq_true rfl⟩
(.reject ⟨427, of_decide_eq_true rfl⟩)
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
(.split ⟨168, of_decide_eq_true rfl⟩
(.reject ⟨455, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨468, of_decide_eq_true rfl⟩)
(.split ⟨177, of_decide_eq_true rfl⟩
(.reject ⟨546, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨552, of_decide_eq_true rfl⟩)
(.split ⟨255, of_decide_eq_true rfl⟩
(.reject ⟨525, of_decide_eq_true rfl⟩)
(.split ⟨154, of_decide_eq_true rfl⟩
(.reject ⟨638, of_decide_eq_true rfl⟩)
(.split ⟨228, of_decide_eq_true rfl⟩
(.reject ⟨701, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨793, of_decide_eq_true rfl⟩)
(.split ⟨189, of_decide_eq_true rfl⟩
(.reject ⟨824, of_decide_eq_true rfl⟩)
(.split ⟨199, of_decide_eq_true rfl⟩
(.reject ⟨997, of_decide_eq_true rfl⟩)
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1026, of_decide_eq_true rfl⟩)
(.split ⟨2, of_decide_eq_true rfl⟩
(.reject ⟨1027, of_decide_eq_true rfl⟩)
(.split ⟨261, of_decide_eq_true rfl⟩
(.reject ⟨538, of_decide_eq_true rfl⟩)
(.split ⟨23, of_decide_eq_true rfl⟩
(.reject ⟨1030, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨1034, of_decide_eq_true rfl⟩)
(.split ⟨253, of_decide_eq_true rfl⟩
(.reject ⟨1046, of_decide_eq_true rfl⟩)
(.split ⟨61, of_decide_eq_true rfl⟩
(.reject ⟨1074, of_decide_eq_true rfl⟩)
(.split ⟨205, of_decide_eq_true rfl⟩
(.reject ⟨1103, of_decide_eq_true rfl⟩)
(.split ⟨257, of_decide_eq_true rfl⟩
(.reject ⟨1131, of_decide_eq_true rfl⟩)
(.split ⟨234, of_decide_eq_true rfl⟩
(.reject ⟨1133, of_decide_eq_true rfl⟩)
(.split ⟨258, of_decide_eq_true rfl⟩
(.reject ⟨1166, of_decide_eq_true rfl⟩)
(.split ⟨237, of_decide_eq_true rfl⟩
(.reject ⟨1135, of_decide_eq_true rfl⟩)
(.split ⟨198, of_decide_eq_true rfl⟩
(.reject ⟨1335, of_decide_eq_true rfl⟩)
(.split ⟨259, of_decide_eq_true rfl⟩
(.reject ⟨1388, of_decide_eq_true rfl⟩)
(.split ⟨49, of_decide_eq_true rfl⟩
(.split ⟨112, of_decide_eq_true rfl⟩
(.split ⟨274, of_decide_eq_true rfl⟩
(.split ⟨202, of_decide_eq_true rfl⟩
(.split ⟨110, of_decide_eq_true rfl⟩
(.split ⟨111, of_decide_eq_true rfl⟩
(.split ⟨109, of_decide_eq_true rfl⟩
(.split ⟨97, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨171, of_decide_eq_true rfl⟩
(.reject ⟨891, of_decide_eq_true rfl⟩)
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨194, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨41, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.reject ⟨1048, of_decide_eq_true rfl⟩)
(.split ⟨221, of_decide_eq_true rfl⟩
(.accept ⟨987, of_decide_eq_true rfl⟩)
(.reject ⟨310, of_decide_eq_true rfl⟩)))
(.reject ⟨1024, of_decide_eq_true rfl⟩))
(.reject ⟨159, of_decide_eq_true rfl⟩))
(.reject ⟨1023, of_decide_eq_true rfl⟩))
(.reject ⟨844, of_decide_eq_true rfl⟩))
(.reject ⟨1021, of_decide_eq_true rfl⟩)))
(.reject ⟨890, of_decide_eq_true rfl⟩))
(.reject ⟨889, of_decide_eq_true rfl⟩))
(.reject ⟨888, of_decide_eq_true rfl⟩))
(.reject ⟨509, of_decide_eq_true rfl⟩))
(.reject ⟨506, of_decide_eq_true rfl⟩))
(.reject ⟨289, of_decide_eq_true rfl⟩))
(.reject ⟨60, of_decide_eq_true rfl⟩))
(.reject ⟨191, of_decide_eq_true rfl⟩))
(.split ⟨3, of_decide_eq_true rfl⟩
(.reject ⟨224, of_decide_eq_true rfl⟩)
(.split ⟨194, of_decide_eq_true rfl⟩
(.reject ⟨3, of_decide_eq_true rfl⟩)
(.split ⟨221, of_decide_eq_true rfl⟩
(.reject ⟨228, of_decide_eq_true rfl⟩)
(.split ⟨264, of_decide_eq_true rfl⟩
(.reject ⟨229, of_decide_eq_true rfl⟩)
(.split ⟨268, of_decide_eq_true rfl⟩
(.reject ⟨230, of_decide_eq_true rfl⟩)
(.split ⟨97, of_decide_eq_true rfl⟩
(.reject ⟨308, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨318, of_decide_eq_true rfl⟩)
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨484, of_decide_eq_true rfl⟩)
(.split ⟨112, of_decide_eq_true rfl⟩
(.reject ⟨887, of_decide_eq_true rfl⟩)
(.split ⟨109, of_decide_eq_true rfl⟩
(.reject ⟨192, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.reject ⟨194, of_decide_eq_true rfl⟩)
(.accept ⟨1227, of_decide_eq_true rfl⟩))))))
(.reject ⟨310, of_decide_eq_true rfl⟩))))))))))))))))))))))))))))))))))))))
(.reject ⟨434, of_decide_eq_true rfl⟩)))))))))))))))))))))))))))))))))
(.reject ⟨92, of_decide_eq_true rfl⟩)))))))))
(.reject ⟨87, of_decide_eq_true rfl⟩))))))
(.reject ⟨26, of_decide_eq_true rfl⟩)))))))
(.reject ⟨304, of_decide_eq_true rfl⟩)))
(.reject ⟨307, of_decide_eq_true rfl⟩))
(.reject ⟨501, of_decide_eq_true rfl⟩))
(.reject ⟨54, of_decide_eq_true rfl⟩))
(.reject ⟨55, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked475 : Certificate.checkMask projection candidates clauses 6130525348613741310885607715486564448817402022974675491355540107055340430888582753 140771848093696 cert475 = true := by
  decide +kernel
/-- The coverage subtree at node 283; `checked283` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert283 : Certificate 276 1228 1498 := .split ⟨238, of_decide_eq_true rfl⟩ cert284 cert475
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked283 : Certificate.checkMask projection candidates clauses 6130525348172029544691011633090740073631672394017804517136635367524938880565427809 140771848093696 cert283 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544691011633090740073631672394017804517136635367524938880565427809 140771848093696 6130525348613741310885607715486564448817402022974675491355540107055340430888582753 441711766194596082395824375185729628956870974218904739530542322171248640 ⟨238, of_decide_eq_true rfl⟩ cert284 cert475 (by decide +kernel) checked284 checked475
/-- The coverage subtree at node 281; `checked281` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert281 : Certificate 276 1228 1498 := .split ⟨208, of_decide_eq_true rfl⟩ cert282 cert283
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked281 : Certificate.checkMask projection candidates clauses 6130525348172029544279635493760438563092930098378466890890951401116543914728275553 140771848093696 cert281 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544279635493760438563092930098378466890890951401116543914728275553 140771848093696 6130525348172029544691011633090740073631672394017804517136635367524938880565427809 411376139330301510538742295639337626245683966408535737685245952 ⟨208, of_decide_eq_true rfl⟩ cert282 cert283 (by decide +kernel) checked282 checked283
/-- The coverage subtree at node 279; `checked279` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert279 : Certificate 276 1228 1498 := .split ⟨102, of_decide_eq_true rfl⟩ cert280 cert281
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked279 : Certificate.checkMask projection candidates clauses 6130525348172029544279635493760438563092930098378461820288550488198937927915454049 140771848093696 cert279 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544279635493760438563092930098378461820288550488198937927915454049 140771848093696 6130525348172029544279635493760438563092930098378466890890951401116543914728275553 5070602400912917746758660915200 ⟨102, of_decide_eq_true rfl⟩ cert280 cert281 (by decide +kernel) checked280 checked281
/-- The coverage subtree at node 277; `checked277` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert277 : Certificate 276 1228 1498 := .split ⟨163, of_decide_eq_true rfl⟩ cert278 cert279
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked277 : Certificate.checkMask projection candidates clauses 6130525348172029544279635493760426871079831451155116190809888757934780680455110241 140771848093696 cert277 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348172029544279635493760426871079831451155116190809888757934780680455110241 140771848093696 6130525348172029544279635493760438563092930098378461820288550488198937927915454049 11692013098647223345629478661730264298019308437504 ⟨163, of_decide_eq_true rfl⟩ cert278 cert279 (by decide +kernel) checked278 checked279
/-- The coverage subtree at node 275; `checked275` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert275 : Certificate 276 1228 1498 := .split ⟨227, of_decide_eq_true rfl⟩ cert276 cert277
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked275 : Certificate.checkMask projection candidates clauses 6130525348171813864706298288642069534959135294109727093654508433354931851573116513 140771848093696 cert275 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348171813864706298288642069534959135294109727093654508433354931851573116513 140771848093696 6130525348172029544279635493760426871079831451155116190809888757934780680455110241 215679573337205118357336120696157045389097155380324579989600730087424 ⟨227, of_decide_eq_true rfl⟩ cert276 cert277 (by decide +kernel) checked276 checked277
/-- The coverage subtree at node 273; `checked273` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert273 : Certificate 276 1228 1498 := .split ⟨0, of_decide_eq_true rfl⟩ cert274 cert275
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked273 : Certificate.checkMask projection candidates clauses 6130525348171813864706298288642069534959135294109727093654508433354931851573116512 140771848093696 cert273 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348171813864706298288642069534959135294109727093654508433354931851573116512 140771848093696 6130525348171813864706298288642069534959135294109727093654508433354931851573116513 140771848093697 ⟨0, of_decide_eq_true rfl⟩ cert274 cert275 (by decide +kernel) checked274 checked275
/-- The coverage subtree at node 271; `checked271` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert271 : Certificate 276 1228 1498 := .split ⟨161, of_decide_eq_true rfl⟩ cert272 cert273
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked271 : Certificate.checkMask projection candidates clauses 6130525348171813864706298288642066611955860632303890686284843000788892539708030560 140771848093696 cert271 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348171813864706298288642066611955860632303890686284843000788892539708030560 140771848093696 6130525348171813864706298288642069534959135294109727093654508433354931851573116512 2923003274661805836407369665432566180083713179648 ⟨161, of_decide_eq_true rfl⟩ cert272 cert273 (by decide +kernel) checked272 checked273
/-- The coverage subtree at node 269; `checked269` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert269 : Certificate 276 1228 1498 := .split ⟨215, of_decide_eq_true rfl⟩ cert270 cert271
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked269 : Certificate.checkMask projection candidates clauses 6130525348171813812050152454363473262996846790468674526837295300514336912552541792 140771848093696 cert269 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348171813812050152454363473262996846790468674526837295300514336912552541792 140771848093696 6130525348171813864706298288642066611955860632303890686284843000788892539708030560 52656145834278593348959013841835216159447547700274696399003582464 ⟨215, of_decide_eq_true rfl⟩ cert270 cert271 (by decide +kernel) checked270 checked271
/-- The coverage subtree at node 267; `checked267` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert267 : Certificate 276 1228 1498 := .split ⟨219, of_decide_eq_true rfl⟩ cert268 cert269
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked267 : Certificate.checkMask projection candidates clauses 6130525348171812969551819105905979679652625321105215975676532096121446878064721504 140771848093696 cert267 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525348171812969551819105905979679652625321105215975676532096121446878064721504 140771848093696 6130525348171813812050152454363473262996846790468674526837295300514336912552541792 842498333348457493583344221469363458551160763204393030806335913984 ⟨219, of_decide_eq_true rfl⟩ cert268 cert269 (by decide +kernel) checked268 checked269
/-- The coverage subtree at node 265; `checked265` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert265 : Certificate 276 1228 1498 := .split ⟨239, of_decide_eq_true rfl⟩ cert266 cert267
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked265 : Certificate.checkMask projection candidates clauses 6130525347288389437162626941114330929281166063191474027238722617060643777418411616 140771848093696 cert265 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525347288389437162626941114330929281166063191474027238722617060643777418411616 140771848093696 6130525348171812969551819105905979679652625321105215975676532096121446878064721504 883423532389192164791648750371459257913741948437809479060943872494403584 ⟨239, of_decide_eq_true rfl⟩ cert266 cert267 (by decide +kernel) checked266 checked267
/-- The coverage subtree at node 263; `checked263` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert263 : Certificate 276 1228 1498 := .split ⟨220, of_decide_eq_true rfl⟩ cert264 cert265
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked263 : Certificate.checkMask projection candidates clauses 6130525347288387752165960244199343762592723124464556924917196208274863708442771040 140771848093696 cert263 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525347288387752165960244199343762592723124464556924917196208274863708442771040 140771848093696 6130525347288389437162626941114330929281166063191474027238722617060643777418411616 1684996666696914987166688442938726917102321526408785920840823734272 ⟨220, of_decide_eq_true rfl⟩ cert264 cert265 (by decide +kernel) checked264 checked265
/-- The coverage subtree at node 261; `checked261` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert261 : Certificate 276 1228 1498 := .split ⟨5, of_decide_eq_true rfl⟩ cert262 cert263
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked261 : Certificate.checkMask projection candidates clauses 6130525347288387752165960244199343762592723124464556924917196208274863708442771008 140771848093696 cert261 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525347288387752165960244199343762592723124464556924917196208274863708442771008 140771848093696 6130525347288387752165960244199343762592723124464556924917196208274863708442771040 140771848093728 ⟨5, of_decide_eq_true rfl⟩ cert262 cert263 (by decide +kernel) checked262 checked263
/-- The coverage subtree at node 259; `checked259` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert259 : Certificate 276 1228 1498 := .split ⟨52, of_decide_eq_true rfl⟩ cert260 cert261
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked259 : Certificate.checkMask projection candidates clauses 6130525347288387752165960244199343762592723124464556924917196208270360108815400512 140771848093696 cert259 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525347288387752165960244199343762592723124464556924917196208270360108815400512 140771848093696 6130525347288387752165960244199343762592723124464556924917196208274863708442771008 4644371475464192 ⟨52, of_decide_eq_true rfl⟩ cert260 cert261 (by decide +kernel) checked260 checked261
/-- The coverage subtree at node 257; `checked257` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert257 : Certificate 276 1228 1498 := .split ⟨6, of_decide_eq_true rfl⟩ cert258 cert259
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked257 : Certificate.checkMask projection candidates clauses 6130525347288387752165960244199343762592723124464556924917196208270360108815400448 140771848093696 cert257 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525347288387752165960244199343762592723124464556924917196208270360108815400448 140771848093696 6130525347288387752165960244199343762592723124464556924917196208270360108815400512 140771848093760 ⟨6, of_decide_eq_true rfl⟩ cert258 cert259 (by decide +kernel) checked258 checked259
/-- The coverage subtree at node 255; `checked255` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert255 : Certificate 276 1228 1498 := .split ⟨63, of_decide_eq_true rfl⟩ cert256 cert257
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked255 : Certificate.checkMask projection candidates clauses 6130525347288387752165960244199343762592723124464556924917196199046988071960624640 140771848093696 cert255 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525347288387752165960244199343762592723124464556924917196199046988071960624640 140771848093696 6130525347288387752165960244199343762592723124464556924917196208270360108815400448 9223512808702869504 ⟨63, of_decide_eq_true rfl⟩ cert256 cert257 (by decide +kernel) checked256 checked257
/-- The coverage subtree at node 253; `checked253` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert253 : Certificate 276 1228 1498 := .split ⟨218, of_decide_eq_true rfl⟩ cert254 cert255
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked253 : Certificate.checkMask projection candidates clauses 6130525347288387330916793569970596970920612389782827649336814596850543054716714496 140771848093696 cert253 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525347288387330916793569970596970920612389782827649336814596850543054716714496 140771848093696 6130525347288387752165960244199343762592723124464556924917196199046988071960624640 421249166674228746791672110734681729275580381602196585789092003840 ⟨218, of_decide_eq_true rfl⟩ cert254 cert255 (by decide +kernel) checked254 checked255
/-- The coverage subtree at node 251; `checked251` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert251 : Certificate 276 1228 1498 := .split ⟨118, of_decide_eq_true rfl⟩ cert252 cert253
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked251 : Certificate.checkMask projection candidates clauses 6130525347288387330916793569970596970920612389450520650390585628624591289646628352 140771848093696 cert251 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525347288387330916793569970596970920612389450520650390585628624591289646628352 140771848093696 6130525347288387330916793569970596970920612389782827649336814596850543054716714496 332306998946228968226092536918179840 ⟨118, of_decide_eq_true rfl⟩ cert252 cert253 (by decide +kernel) checked252 checked253
/-- The coverage subtree at node 249; `checked249` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert249 : Certificate 276 1228 1498 := .split ⟨217, of_decide_eq_true rfl⟩ cert250 cert251
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked249 : Certificate.checkMask projection candidates clauses 6130525347288387120292210232856223575084557022109656012600394827526368781024673280 140771848093696 cert249 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525347288387120292210232856223575084557022109656012600394827526368781024673280 140771848093696 6130525347288387330916793569970596970920612389450520650390585628624591289646628352 210624583337114373395836055367340864637790190801098363280470048768 ⟨217, of_decide_eq_true rfl⟩ cert250 cert251 (by decide +kernel) checked250 checked251
/-- The coverage subtree at node 247; `checked247` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert247 : Certificate 276 1228 1498 := .split ⟨60, of_decide_eq_true rfl⟩ cert248 cert249
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked247 : Certificate.checkMask projection candidates clauses 6130525347288387120292210232856223575084557022109656012600394826373447276417826304 140771848093696 cert247 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525347288387120292210232856223575084557022109656012600394826373447276417826304 140771848093696 6130525347288387120292210232856223575084557022109656012600394827526368781024673280 1153062276454940672 ⟨60, of_decide_eq_true rfl⟩ cert248 cert249 (by decide +kernel) checked248 checked249
/-- The coverage subtree at node 245; `checked245` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert245 : Certificate 276 1228 1498 := .split ⟨59, of_decide_eq_true rfl⟩ cert246 cert247
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked245 : Certificate.checkMask projection candidates clauses 6130525347288387120292210232856223575084557022109656012600394825796986524114402816 140771848093696 cert245 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525347288387120292210232856223575084557022109656012600394825796986524114402816 140771848093696 6130525347288387120292210232856223575084557022109656012600394826373447276417826304 576601524151517184 ⟨59, of_decide_eq_true rfl⟩ cert246 cert247 (by decide +kernel) checked246 checked247
/-- The coverage subtree at node 243; `checked243` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert243 : Certificate 276 1228 1498 := .split ⟨207, of_decide_eq_true rfl⟩ cert244 cert245
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked243 : Certificate.checkMask projection candidates clauses 6130525347288387120086522163191072819815185874289987199477552842592789041195826688 140771848093696 cert243 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525347288387120086522163191072819815185874289987199477552842592789041195826688 140771848093696 6130525347288387120292210232856223575084557022109656012600394825796986524114402816 205688069665150755269371147819668813122841983204338254766669824 ⟨207, of_decide_eq_true rfl⟩ cert244 cert245 (by decide +kernel) checked244 checked245
/-- The coverage subtree at node 241; `checked241` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert241 : Certificate 276 1228 1498 := .split ⟨167, of_decide_eq_true rfl⟩ cert242 cert243
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked241 : Certificate.checkMask projection candidates clauses 6130525347288387120086522163190885747605607518716457127818965158366273081830325760 140771848093696 cert241 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525347288387120086522163190885747605607518716457127818965158366273081830325760 140771848093696 6130525347288387120086522163191072819815185874289987199477552842592789041195826688 187072209578355573530071658587684226656731213594624 ⟨167, of_decide_eq_true rfl⟩ cert242 cert243 (by decide +kernel) checked242 checked243
/-- The coverage subtree at node 239; `checked239` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert239 : Certificate 276 1228 1498 := .split ⟨211, of_decide_eq_true rfl⟩ cert240 cert241
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked239 : Certificate.checkMask projection candidates clauses 6130525347288387116795513048548473663295669153601756117853493427099113355133107712 140771848093696 cert239 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525347288387116795513048548473663295669153601756117853493427099113355133107712 140771848093696 6130525347288387120086522163190885747605607518716457127818965158366273081830325760 3291009114642412084309938365114701009965471731267300498545311744 ⟨211, of_decide_eq_true rfl⟩ cert240 cert241 (by decide +kernel) checked240 checked241
/-- The coverage subtree at node 237; `checked237` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert237 : Certificate 276 1228 1498 := .split ⟨233, of_decide_eq_true rfl⟩ cert238 cert239
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked237 : Certificate.checkMask projection candidates clauses 6130525347274583624101931920973604151571115102696853899909152653988788306685509120 140771848093696 cert237 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525347274583624101931920973604151571115102696853899909152653988788306685509120 140771848093696 6130525347288387116795513048548473663295669153601756117853493427099113355133107712 13803492693581127574869511724554050904902217944340773110465820295692288 ⟨233, of_decide_eq_true rfl⟩ cert238 cert239 (by decide +kernel) checked238 checked239
/-- The coverage subtree at node 235; `checked235` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert235 : Certificate 276 1228 1498 := .split ⟨235, of_decide_eq_true rfl⟩ cert236 cert237
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked235 : Certificate.checkMask projection candidates clauses 6130525347219369653327607410674126104672898899077245028131789561547488112895114752 140771848093696 cert235 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525347219369653327607410674126104672898899077245028131789561547488112895114752 140771848093696 6130525347274583624101931920973604151571115102696853899909152653988788306685509120 55213970774324510299478046898216203619608871777363092441440965638488064 ⟨235, of_decide_eq_true rfl⟩ cert236 cert237 (by decide +kernel) checked236 checked237
/-- The coverage subtree at node 233; `checked233` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert233 : Certificate 276 1228 1498 := .split ⟨164, of_decide_eq_true rfl⟩ cert234 cert235
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked233 : Certificate.checkMask projection candidates clauses 6130525347219369653327607410674102720646701604630553769174466101019173617974427136 140771848093696 cert233 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525347219369653327607410674102720646701604630553769174466101019173617974427136 140771848093696 6130525347219369653327607410674126104672898899077245028131789561547488112895114752 23384026197294446691258957323460528455266768781312 ⟨164, of_decide_eq_true rfl⟩ cert234 cert235 (by decide +kernel) checked234 checked235
/-- The coverage subtree at node 231; `checked231` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert231 : Certificate 276 1228 1498 := .split ⟨231, of_decide_eq_true rfl⟩ cert232 cert233
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked231 : Certificate.checkMask projection candidates clauses 6130525347215918780154212128780385342715563091904328214688380907741592355862527488 140771848093696 cert231 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525347215918780154212128780385342715563091904328214688380907741592355862527488 140771848093696 6130525347219369653327607410674102720646701604630553769174466101019173617974427136 3450873173395281893717377931138512726225554486085193277722033959993344 ⟨231, of_decide_eq_true rfl⟩ cert232 cert233 (by decide +kernel) checked232 checked233
/-- The coverage subtree at node 229; `checked229` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert229 : Certificate 276 1228 1498 := .split ⟨62, of_decide_eq_true rfl⟩ cert230 cert231
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked229 : Certificate.checkMask projection candidates clauses 6130525347215918780154212128780385342715563091904328214688380903129906337435139584 140771848093696 cert229 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525347215918780154212128780385342715563091904328214688380903129906337435139584 140771848093696 6130525347215918780154212128780385342715563091904328214688380907741592355862527488 4611826790275481600 ⟨62, of_decide_eq_true rfl⟩ cert230 cert231 (by decide +kernel) checked230 checked231
/-- The coverage subtree at node 227; `checked227` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert227 : Certificate 276 1228 1498 := .split ⟨116, of_decide_eq_true rfl⟩ cert228 cert229
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked227 : Certificate.checkMask projection candidates clauses 6130525347215918780154212128780385342715563091821251464951823661073418396167618048 140771848093696 cert227 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525347215918780154212128780385342715563091821251464951823661073418396167618048 140771848093696 6130525347215918780154212128780385342715563091904328214688380903129906337435139584 83076749736557242056628713115615232 ⟨116, of_decide_eq_true rfl⟩ cert228 cert229 (by decide +kernel) checked228 checked229
/-- The coverage subtree at node 225; `checked225` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert225 : Certificate 276 1228 1498 := .split ⟨180, of_decide_eq_true rfl⟩ cert226 cert227
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked225 : Certificate.checkMask projection candidates clauses 6130525347215918780154212127247889801849674233462904437801514477454679273984015872 140771848093696 cert225 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525347215918780154212127247889801849674233462904437801514477454679273984015872 140771848093696 6130525347215918780154212128780385342715563091821251464951823661073418396167618048 1532495540865888858358347027150309183618879894031695872 ⟨180, of_decide_eq_true rfl⟩ cert226 cert227 (by decide +kernel) checked226 checked227
/-- The coverage subtree at node 223; `checked223` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert223 : Certificate 276 1228 1498 := .split ⟨165, of_decide_eq_true rfl⟩ cert224 cert225
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked223 : Certificate.checkMask projection candidates clauses 6130525347215918780154212127247843033797279644569521919886867556398050284142640640 140771848093696 cert223 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525347215918780154212127247843033797279644569521919886867556398050284142640640 140771848093696 6130525347215918780154212127247889801849674233462904437801514477454679273984015872 46768052394588893382517914646921056769761689468928 ⟨165, of_decide_eq_true rfl⟩ cert224 cert225 (by decide +kernel) checked224 checked225
/-- The coverage subtree at node 221; `checked221` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert221 : Certificate 276 1228 1498 := .split ⟨137, of_decide_eq_true rfl⟩ cert222 cert223
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked221 : Certificate.checkMask projection candidates clauses 6130525347215918780154212127247843033797105419997658399393574308599045218818375168 140771848093696 cert221 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525347215918780154212127247843033797105419997658399393574308599045218818375168 140771848093696 6130525347215918780154212127247843033797279644569521919886867556398050284142640640 174224571863520493293247799145837172359168 ⟨137, of_decide_eq_true rfl⟩ cert222 cert223 (by decide +kernel) checked222 checked223
/-- The coverage subtree at node 219; `checked219` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert219 : Certificate 276 1228 1498 := .split ⟨213, of_decide_eq_true rfl⟩ cert220 cert221
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked219 : Certificate.checkMask projection candidates clauses 6130525347215918766990175668678194696557351959538854359531687383530406312029502976 140771848093696 cert219 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525347215918766990175668678194696557351959538854359531687383530406312029502976 140771848093696 6130525347215918780154212127247843033797105419997658399393574308599045218818375168 13164036458569648337239753460458804039861886925068779678636965888 ⟨213, of_decide_eq_true rfl⟩ cert220 cert221 (by decide +kernel) checked220 checked221
/-- The coverage subtree at node 217; `checked217` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert217 : Certificate 276 1228 1498 := .split ⟨99, of_decide_eq_true rfl⟩ cert218 cert219
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked217 : Certificate.checkMask projection candidates clauses 6130525347215918766990175668678194696557351959538853725706387269415705563677900288 140771848093696 cert217 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525347215918766990175668678194696557351959538853725706387269415705563677900288 140771848093696 6130525347215918766990175668678194696557351959538854359531687383530406312029502976 633825300114114841520199696384 ⟨99, of_decide_eq_true rfl⟩ cert218 cert219 (by decide +kernel) checked218 checked219
/-- The coverage subtree at node 215; `checked215` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert215 : Certificate 276 1228 1498 := .split ⟨100, of_decide_eq_true rfl⟩ cert216 cert217
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked215 : Certificate.checkMask projection candidates clauses 6130525347215918766990175668678194696557351959538852458055787041186304066974694912 140771848093696 cert215 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525347215918766990175668678194696557351959538852458055787041186304066974694912 140771848093696 6130525347215918766990175668678194696557351959538853725706387269415705563677900288 1267650600228229542268551299072 ⟨100, of_decide_eq_true rfl⟩ cert216 cert217 (by decide +kernel) checked216 checked217
/-- The coverage subtree at node 213; `checked213` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert213 : Certificate 276 1228 1498 := .split ⟨236, of_decide_eq_true rfl⟩ cert214 cert215
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked213 : Certificate.checkMask projection candidates clauses 6130525347105490825441526648079238602760919552299634714501060856303703679393906176 140771848093696 cert213 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6130525347105490825441526648079238602760919552299634714501060856303703679393906176 140771848093696 6130525347215918766990175668678194696557351959538852458055787041186304066974694912 110427941548649020598956093796432407239217743554726184882741159428882432 ⟨236, of_decide_eq_true rfl⟩ cert214 cert215 (by decide +kernel) checked214 checked215
/-- The coverage subtree at node 211; `checked211` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert211 : Certificate 276 1228 1498 := .split ⟨265, of_decide_eq_true rfl⟩ cert212 cert213
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked211 : Certificate.checkMask projection candidates clauses 6071239797415984933384658303754790393940045320150826745712858573291652157018258944 140771848093696 cert211 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6071239797415984933384658303754790393940045320150826745712858573291652157018258944 140771848093696 6130525347105490825441526648079238602760919552299634714501060856303703679393906176 59285549689505892056868344324448208820874232148807968788202283012192294223740928 ⟨265, of_decide_eq_true rfl⟩ cert212 cert213 (by decide +kernel) checked212 checked213
/-- The coverage subtree at node 209; `checked209` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert209 : Certificate 276 1228 1498 := .split ⟨55, of_decide_eq_true rfl⟩ cert210 cert211
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked209 : Certificate.checkMask projection candidates clauses 6071239797415984933384658303754790393940045320150826745712858573255623359999294976 140771848093696 cert209 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6071239797415984933384658303754790393940045320150826745712858573255623359999294976 140771848093696 6071239797415984933384658303754790393940045320150826745712858573291652157018258944 36169568867057664 ⟨55, of_decide_eq_true rfl⟩ cert210 cert211 (by decide +kernel) checked210 checked211
/-- The coverage subtree at node 207; `checked207` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert207 : Certificate 276 1228 1498 := .split ⟨203, of_decide_eq_true rfl⟩ cert208 cert209
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked207 : Certificate.checkMask projection candidates clauses 6071239797415984933371802799400718471735709623412097444892680949305361017316883968 140771848093696 cert207 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6071239797415984933371802799400718471735709623412097444892680949305361017316883968 140771848093696 6071239797415984933384658303754790393940045320150826745712858573255623359999294976 12855504354071922204335696738729300820177623950403114530504704 ⟨203, of_decide_eq_true rfl⟩ cert208 cert209 (by decide +kernel) checked208 checked209
/-- The coverage subtree at node 205; `checked205` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert205 : Certificate 276 1228 1498 := .split ⟨216, of_decide_eq_true rfl⟩ cert206 cert207
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked205 : Certificate.checkMask projection candidates clauses 6071239797415984828059511130843531773817681939741665125997585548756249763005906432 140771848093696 cert205 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6071239797415984828059511130843531773817681939741665125997585548756249763005906432 140771848093696 6071239797415984933371802799400718471735709623412097444892680949305361017316883968 105312291668557186697918027683670432318895095400549252026159071232 ⟨216, of_decide_eq_true rfl⟩ cert206 cert207 (by decide +kernel) checked206 checked207
/-- The coverage subtree at node 203; `checked203` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert203 : Certificate 276 1228 1498 := .split ⟨188, of_decide_eq_true rfl⟩ cert204 cert205
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked203 : Certificate.checkMask projection candidates clauses 6071239797415984828059510738524673312150134200004826175518434542359034484003749376 140771848093696 cert203 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6071239797415984828059510738524673312150134200004826175518434542359034484003749376 140771848093696 6071239797415984828059511130843531773817681939741665125997585548756249763005906432 392318858461667547739736838950479151006397356050850250752 ⟨188, of_decide_eq_true rfl⟩ cert204 cert205 (by decide +kernel) checked204 checked205
/-- The coverage subtree at node 201; `checked201` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert201 : Certificate 276 1228 1498 := .split ⟨156, of_decide_eq_true rfl⟩ cert202 cert203
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked201 : Certificate.checkMask projection candidates clauses 6071239797415984828059510738524673220806281866823393787788132497591345755507965440 140771848093696 cert201 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6071239797415984828059510738524673220806281866823393787788132497591345755507965440 140771848093696 6071239797415984828059510738524673312150134200004826175518434542359034484003749376 91343852333181432387730302044767829500343877632 ⟨156, of_decide_eq_true rfl⟩ cert202 cert203 (by decide +kernel) checked202 checked203
/-- The coverage subtree at node 199; `checked199` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert199 : Certificate 276 1228 1498 := .split ⟨150, of_decide_eq_true rfl⟩ cert200 cert201
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked199 : Certificate.checkMask projection candidates clauses 6071239797415984828059510738524673219379034174117433906729846528141850619125218816 140771848093696 cert199 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6071239797415984828059510738524673219379034174117433906729846528141850619125218816 140771848093696 6071239797415984828059510738524673220806281866823393787788132497591345755507965440 1427247692705959881058285969449635908230840320 ⟨150, of_decide_eq_true rfl⟩ cert200 cert201 (by decide +kernel) checked200 checked201
/-- The coverage subtree at node 197; `checked197` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert197 : Certificate 276 1228 1498 := .split ⟨43, of_decide_eq_true rfl⟩ cert198 cert199
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked197 : Certificate.checkMask projection candidates clauses 6071239797415984828059510738524673219379034174117433906729846528141841823032196608 140771848093696 cert197 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6071239797415984828059510738524673219379034174117433906729846528141841823032196608 140771848093696 6071239797415984828059510738524673219379034174117433906729846528141850619125218816 149567941115904 ⟨43, of_decide_eq_true rfl⟩ cert198 cert199 (by decide +kernel) checked198 checked199
/-- The coverage subtree at node 195; `checked195` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert195 : Certificate 276 1228 1498 := .split ⟨44, of_decide_eq_true rfl⟩ cert196 cert197
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked195 : Certificate.checkMask projection candidates clauses 6071239797415984828059510738524673219379034174117433906729846528141824230846152192 140771848093696 cert195 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6071239797415984828059510738524673219379034174117433906729846528141824230846152192 140771848093696 6071239797415984828059510738524673219379034174117433906729846528141841823032196608 158364034138112 ⟨44, of_decide_eq_true rfl⟩ cert196 cert197 (by decide +kernel) checked196 checked197
/-- The coverage subtree at node 193; `checked193` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert193 : Certificate 276 1228 1498 := .split ⟨184, of_decide_eq_true rfl⟩ cert194 cert195
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked193 : Certificate.checkMask projection candidates clauses 6071239797415984828059510714004744565524812440383881472324899590241998275908517376 140771848093696 cert193 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6071239797415984828059510714004744565524812440383881472324899590241998275908517376 140771848093696 6071239797415984828059510738524673219379034174117433906729846528141824230846152192 24519928653854221733733552434404946937899966726785728512 ⟨184, of_decide_eq_true rfl⟩ cert194 cert195 (by decide +kernel) checked194 checked195
/-- The coverage subtree at node 191; `checked191` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert191 : Certificate 276 1228 1498 := .split ⟨185, of_decide_eq_true rfl⟩ cert192 cert193
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked191 : Certificate.checkMask projection candidates clauses 6071239797415984828059510664964887257816368972916776603515005714442346366033247744 140771848093696 cert191 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6071239797415984828059510664964887257816368972916776603515005714442346366033247744 140771848093696 6071239797415984828059510714004744565524812440383881472324899590241998275908517376 49039857307708443467467104868809893875799792681723363328 ⟨185, of_decide_eq_true rfl⟩ cert192 cert193 (by decide +kernel) checked192 checked193
/-- The coverage subtree at node 189; `checked189` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert189 : Certificate 276 1228 1498 := .split ⟨117, of_decide_eq_true rfl⟩ cert190 cert191
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked189 : Certificate.checkMask projection candidates clauses 6071239797415984828059510664964887257816368972750623104041891230329370483498204672 140771848093696 cert189 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6071239797415984828059510664964887257816368972750623104041891230329370483498204672 140771848093696 6071239797415984828059510664964887257816368972916776603515005714442346366033247744 166153499473114484113116654383136768 ⟨117, of_decide_eq_true rfl⟩ cert190 cert191 (by decide +kernel) checked190 checked191
/-- The coverage subtree at node 187; `checked187` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert187 : Certificate 276 1228 1498 := .split ⟨103, of_decide_eq_true rfl⟩ cert188 cert189
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked187 : Certificate.checkMask projection candidates clauses 6071239797415984828059510664964887257816368972750612962837089404494158509872561664 140771848093696 cert187 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6071239797415984828059510664964887257816368972750612962837089404494158509872561664 140771848093696 6071239797415984828059510664964887257816368972750623104041891230329370483498204672 10141204801825835352745473736704 ⟨103, of_decide_eq_true rfl⟩ cert188 cert189 (by decide +kernel) checked188 checked189
/-- The coverage subtree at node 185; `checked185` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert185 : Certificate 276 1228 1498 := .split ⟨13, of_decide_eq_true rfl⟩ cert186 cert187
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked185 : Certificate.checkMask projection candidates clauses 6071239797415984828059510664964887257816368972750612962837089404494158509872553472 140771848093696 cert185 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6071239797415984828059510664964887257816368972750612962837089404494158509872553472 140771848093696 6071239797415984828059510664964887257816368972750612962837089404494158509872561664 140771848101888 ⟨13, of_decide_eq_true rfl⟩ cert186 cert187 (by decide +kernel) checked186 checked187
/-- The coverage subtree at node 183; `checked183` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert183 : Certificate 276 1228 1498 := .split ⟨12, of_decide_eq_true rfl⟩ cert184 cert185
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked183 : Certificate.checkMask projection candidates clauses 6071239797415984828059510664964887257816368972750612962837089404494158509872549376 140771848093696 cert183 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6071239797415984828059510664964887257816368972750612962837089404494158509872549376 140771848093696 6071239797415984828059510664964887257816368972750612962837089404494158509872553472 140771848097792 ⟨12, of_decide_eq_true rfl⟩ cert184 cert185 (by decide +kernel) checked184 checked185
/-- The coverage subtree at node 181; `checked181` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert181 : Certificate 276 1228 1498 := .split ⟨11, of_decide_eq_true rfl⟩ cert182 cert183
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked181 : Certificate.checkMask projection candidates clauses 6071239797415984828059510664964887257816368972750612962837089404494158509872547328 140771848093696 cert181 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6071239797415984828059510664964887257816368972750612962837089404494158509872547328 140771848093696 6071239797415984828059510664964887257816368972750612962837089404494158509872549376 140771848095744 ⟨11, of_decide_eq_true rfl⟩ cert182 cert183 (by decide +kernel) checked182 checked183
/-- The coverage subtree at node 179; `checked179` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert179 : Certificate 276 1228 1498 := .split ⟨9, of_decide_eq_true rfl⟩ cert180 cert181
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked179 : Certificate.checkMask projection candidates clauses 6071239797415984828059510664964887257816368972750612962837089404494158509872546816 140771848093696 cert179 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6071239797415984828059510664964887257816368972750612962837089404494158509872546816 140771848093696 6071239797415984828059510664964887257816368972750612962837089404494158509872547328 140771848094208 ⟨9, of_decide_eq_true rfl⟩ cert180 cert181 (by decide +kernel) checked180 checked181
/-- The coverage subtree at node 177; `checked177` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert177 : Certificate 276 1228 1498 := .split ⟨10, of_decide_eq_true rfl⟩ cert178 cert179
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked177 : Certificate.checkMask projection candidates clauses 6071239797415984828059510664964887257816368972750612962837089404494158509872545792 140771848093696 cert177 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6071239797415984828059510664964887257816368972750612962837089404494158509872545792 140771848093696 6071239797415984828059510664964887257816368972750612962837089404494158509872546816 140771848094720 ⟨10, of_decide_eq_true rfl⟩ cert178 cert179 (by decide +kernel) checked178 checked179
/-- The coverage subtree at node 175; `checked175` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert175 : Certificate 276 1228 1498 := .split ⟨206, of_decide_eq_true rfl⟩ cert176 cert177
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked175 : Certificate.checkMask projection candidates clauses 6071239797415984827956666630132311880181683398840778556275668412892059768413257728 140771848093696 cert175 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6071239797415984827956666630132311880181683398840778556275668412892059768413257728 140771848093696 6071239797415984828059510664964887257816368972750612962837089404494158509872545792 102844034832575377634685573909834406561420991602239513307381760 ⟨206, of_decide_eq_true rfl⟩ cert176 cert177 (by decide +kernel) checked176 checked177
/-- The coverage subtree at node 173; `checked173` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert173 : Certificate 276 1228 1498 := .split ⟨96, of_decide_eq_true rfl⟩ cert174 cert175
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked173 : Certificate.checkMask projection candidates clauses 6071239797415984827956666630132311880181683398840778477047505898627722174869307392 140771848093696 cert173 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6071239797415984827956666630132311880181683398840778477047505898627722174869307392 140771848093696 6071239797415984827956666630132311880181683398840778556275668412892059768413257728 79228162514264478365392044032 ⟨96, of_decide_eq_true rfl⟩ cert174 cert175 (by decide +kernel) checked174 checked175
/-- The coverage subtree at node 171; `checked171` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert171 : Certificate 276 1228 1498 := .split ⟨73, of_decide_eq_true rfl⟩ cert172 cert173
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked171 : Certificate.checkMask projection candidates clauses 6071239797415984827956666630132311880181683398840778477047496453894756435578880000 140771848093696 cert171 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6071239797415984827956666630132311880181683398840778477047496453894756435578880000 140771848093696 6071239797415984827956666630132311880181683398840778477047505898627722174869307392 9444733106511138521088 ⟨73, of_decide_eq_true rfl⟩ cert172 cert173 (by decide +kernel) checked172 checked173
/-- The coverage subtree at node 169; `checked169` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert169 : Certificate 276 1228 1498 := .split ⟨50, of_decide_eq_true rfl⟩ cert170 cert171
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked169 : Certificate.checkMask projection candidates clauses 6071239797415984827956666630132311880181683398840778477047496453893630535672037376 140771848093696 cert169 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6071239797415984827956666630132311880181683398840778477047496453893630535672037376 140771848093696 6071239797415984827956666630132311880181683398840778477047496453894756435578880000 1266671754936320 ⟨50, of_decide_eq_true rfl⟩ cert170 cert171 (by decide +kernel) checked170 checked171
/-- The coverage subtree at node 167; `checked167` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert167 : Certificate 276 1228 1498 := .split ⟨57, of_decide_eq_true rfl⟩ cert168 cert169
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked167 : Certificate.checkMask projection candidates clauses 6071239797415984827956666630132311880181683398840778477047496453749515347596181504 140771848093696 cert167 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6071239797415984827956666630132311880181683398840778477047496453749515347596181504 140771848093696 6071239797415984827956666630132311880181683398840778477047496453893630535672037376 144255959923949568 ⟨57, of_decide_eq_true rfl⟩ cert168 cert169 (by decide +kernel) checked168 checked169
/-- The coverage subtree at node 165; `checked165` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert165 : Certificate 276 1228 1498 := .split ⟨34, of_decide_eq_true rfl⟩ cert166 cert167
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked165 : Certificate.checkMask projection candidates clauses 6071239797415984827956666630132311880181683398840778477047496453749515330416312320 140771848093696 cert165 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6071239797415984827956666630132311880181683398840778477047496453749515330416312320 140771848093696 6071239797415984827956666630132311880181683398840778477047496453749515347596181504 140789027962880 ⟨34, of_decide_eq_true rfl⟩ cert166 cert167 (by decide +kernel) checked166 checked167
/-- The coverage subtree at node 163; `checked163` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert163 : Certificate 276 1228 1498 := .split ⟨131, of_decide_eq_true rfl⟩ cert164 cert165
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked163 : Certificate.checkMask projection candidates clauses 6071239797415984827956666630132311880181680676581843109539788746752655876270620672 140771848093696 cert163 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6071239797415984827956666630132311880181680676581843109539788746752655876270620672 140771848093696 6071239797415984827956666630132311880181683398840778477047496453749515330416312320 2722258935367507707706997000225993785344 ⟨131, of_decide_eq_true rfl⟩ cert164 cert165 (by decide +kernel) checked164 checked165
/-- The coverage subtree at node 161; `checked161` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert161 : Certificate 276 1228 1498 := .split ⟨132, of_decide_eq_true rfl⟩ cert162 cert163
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked161 : Certificate.checkMask projection candidates clauses 6071239797415984827956666630132311880181675232063972374524373332758936967979237376 140771848093696 cert161 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6071239797415984827956666630132311880181675232063972374524373332758936967979237376 140771848093696 6071239797415984827956666630132311880181680676581843109539788746752655876270620672 5444517870735015415413993859680139476992 ⟨132, of_decide_eq_true rfl⟩ cert162 cert163 (by decide +kernel) checked162 checked163
/-- The coverage subtree at node 159; `checked159` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert159 : Certificate 276 1228 1498 := .split ⟨114, of_decide_eq_true rfl⟩ cert160 cert161
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked159 : Certificate.checkMask projection candidates clauses 6071239797415984827956666630132311880181675232043203187090234022244814982662356992 140771848093696 cert159 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6071239797415984827956666630132311880181675232043203187090234022244814982662356992 140771848093696 6071239797415984827956666630132311880181675232063972374524373332758936967979237376 20769187434139310514262757164974080 ⟨114, of_decide_eq_true rfl⟩ cert160 cert161 (by decide +kernel) checked160 checked161
/-- The coverage subtree at node 157; `checked157` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert157 : Certificate 276 1228 1498 := .split ⟨126, of_decide_eq_true rfl⟩ cert158 cert159
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked157 : Certificate.checkMask projection candidates clauses 6071239797415984827956666630132311880181675146972611456855618156401163124720304128 140771848093696 cert157 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6071239797415984827956666630132311880181675146972611456855618156401163124720304128 140771848093696 6071239797415984827956666630132311880181675232043203187090234022244814982662356992 85070591730234615865843792629790146560 ⟨126, of_decide_eq_true rfl⟩ cert158 cert159 (by decide +kernel) checked158 checked159
/-- The coverage subtree at node 155; `checked155` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert155 : Certificate 276 1228 1498 := .split ⟨129, of_decide_eq_true rfl⟩ cert156 cert157
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked155 : Certificate.checkMask projection candidates clauses 6071239797415984827956666630132311880181674466407877614978691229651948261183881216 140771848093696 cert155 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6071239797415984827956666630132311880181674466407877614978691229651948261183881216 140771848093696 6071239797415984827956666630132311880181675146972611456855618156401163124720304128 680564733841876926926749355635384516608 ⟨129, of_decide_eq_true rfl⟩ cert156 cert157 (by decide +kernel) checked156 checked157
/-- The coverage subtree at node 476; `checked476` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert476 : Certificate 276 1228 1498 := (.reject ⟨589, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked476 : Certificate.checkMask projection candidates clauses 6071239797415984827956666630132311880181674466407877614978691229651948295543619584 140737488355328 cert476 = true := by
  decide +kernel
/-- The coverage subtree at node 154; `checked154` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert154 : Certificate 276 1228 1498 := .split ⟨35, of_decide_eq_true rfl⟩ cert155 cert476
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked154 : Certificate.checkMask projection candidates clauses 6071239797415984827956666630132311880181674466407877614978691229651948261183881216 140737488355328 cert154 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6071239797415984827956666630132311880181674466407877614978691229651948261183881216 140737488355328 6071239797415984827956666630132311880181674466407877614978691229651948295543619584 140771848093696 ⟨35, of_decide_eq_true rfl⟩ cert155 cert476 (by decide +kernel) checked155 checked476
/-- The coverage subtree at node 152; `checked152` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert152 : Certificate 276 1228 1498 := .split ⟨262, of_decide_eq_true rfl⟩ cert153 cert154
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked152 : Certificate.checkMask projection candidates clauses 6063829103704796591449558087091755854079065187389276618880165944275441820886925312 140737488355328 cert152 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6063829103704796591449558087091755854079065187389276618880165944275441820886925312 140737488355328 6071239797415984827956666630132311880181674466407877614978691229651948261183881216 7410693711188236507108543040556026102609279018600996098525285376647177785311232 ⟨262, of_decide_eq_true rfl⟩ cert153 cert154 (by decide +kernel) checked153 checked154
/-- The coverage subtree at node 150; `checked150` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert150 : Certificate 276 1228 1498 := .split ⟨210, of_decide_eq_true rfl⟩ cert151 cert152
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked150 : Certificate.checkMask projection candidates clauses 6063829103704796589804053529770549811924096004831926113897430078641861957538316288 140737488355328 cert150 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6063829103704796589804053529770549811924096004831926113897430078641861957538316288 140737488355328 6063829103704796591449558087091755854079065187389276618880165944275441820886925312 1645504557321206042154969182557350504982735865633720600836964352 ⟨210, of_decide_eq_true rfl⟩ cert151 cert152 (by decide +kernel) checked151 checked152
/-- The coverage subtree at node 148; `checked148` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert148 : Certificate 276 1228 1498 := .split ⟨193, of_decide_eq_true rfl⟩ cert149 cert150
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked148 : Certificate.checkMask projection candidates clauses 6063829103704796589804040975567079038562568333253079698564597873930973029469290496 140737488355328 cert148 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6063829103704796589804040975567079038562568333253079698564597873930973029469290496 140737488355328 6063829103704796589804053529770549811924096004831926113897430078641861957538316288 12554203470773361527671578846415332832204711029665557381120 ⟨193, of_decide_eq_true rfl⟩ cert149 cert150 (by decide +kernel) checked149 checked150
/-- The coverage subtree at node 477; `checked477` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert477 : Certificate 276 1228 1498 := (.reject ⟨217, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked477 : Certificate.checkMask projection candidates clauses 6063829103704796589804040975567079038562568333253079698564597873931113766957645824 0 cert477 = true := by
  decide +kernel
/-- The coverage subtree at node 147; `checked147` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert147 : Certificate 276 1228 1498 := .split ⟨47, of_decide_eq_true rfl⟩ cert148 cert477
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked147 : Certificate.checkMask projection candidates clauses 6063829103704796589804040975567079038562568333253079698564597873930973029469290496 0 cert147 = true := by
  exact Certificate.checkMask_split projection candidates clauses 6063829103704796589804040975567079038562568333253079698564597873930973029469290496 0 6063829103704796589804040975567079038562568333253079698564597873931113766957645824 140737488355328 ⟨47, of_decide_eq_true rfl⟩ cert148 cert477 (by decide +kernel) checked148 checked477
/-- The coverage subtree at node 145; `checked145` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert145 : Certificate 276 1228 1498 := .split ⟨270, of_decide_eq_true rfl⟩ cert146 cert147
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked145 : Certificate.checkMask projection candidates clauses 4166691513640608043984253957184736356294592904491224697342124817545324313448579072 0 cert145 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4166691513640608043984253957184736356294592904491224697342124817545324313448579072 0 6063829103704796589804040975567079038562568333253079698564597873930973029469290496 1897137590064188545819787018382342682267975428761855001222473056385648716020711424 ⟨270, of_decide_eq_true rfl⟩ cert146 cert147 (by decide +kernel) checked146 checked147
/-- The coverage subtree at node 143; `checked143` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert143 : Certificate 276 1228 1498 := .split ⟨28, of_decide_eq_true rfl⟩ cert144 cert145
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked143 : Certificate.checkMask projection candidates clauses 4166691513640608043984253957184736356294592904491224697342124817545324313180143616 0 cert143 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4166691513640608043984253957184736356294592904491224697342124817545324313180143616 0 4166691513640608043984253957184736356294592904491224697342124817545324313448579072 268435456 ⟨28, of_decide_eq_true rfl⟩ cert144 cert145 (by decide +kernel) checked144 checked145
/-- The coverage subtree at node 141; `checked141` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert141 : Certificate 276 1228 1498 := .split ⟨31, of_decide_eq_true rfl⟩ cert142 cert143
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked141 : Certificate.checkMask projection candidates clauses 4166691513640608043984253957184736356294592904491224697342124817545324311032659968 0 cert141 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4166691513640608043984253957184736356294592904491224697342124817545324311032659968 0 4166691513640608043984253957184736356294592904491224697342124817545324313180143616 2147483648 ⟨31, of_decide_eq_true rfl⟩ cert142 cert143 (by decide +kernel) checked142 checked143
/-- The coverage subtree at node 139; `checked139` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert139 : Certificate 276 1228 1498 := .split ⟨29, of_decide_eq_true rfl⟩ cert140 cert141
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked139 : Certificate.checkMask projection candidates clauses 4166691513640608043984253957184736356294592904491224697342124817545324310495789056 0 cert139 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4166691513640608043984253957184736356294592904491224697342124817545324310495789056 0 4166691513640608043984253957184736356294592904491224697342124817545324311032659968 536870912 ⟨29, of_decide_eq_true rfl⟩ cert140 cert141 (by decide +kernel) checked140 checked141
/-- The coverage subtree at node 137; `checked137` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert137 : Certificate 276 1228 1498 := .split ⟨98, of_decide_eq_true rfl⟩ cert138 cert139
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked137 : Certificate.checkMask projection candidates clauses 4166691513640608043984253957184736356294592904491224380429474760487973936319987712 0 cert137 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4166691513640608043984253957184736356294592904491224380429474760487973936319987712 0 4166691513640608043984253957184736356294592904491224697342124817545324310495789056 316912650057057350374175801344 ⟨98, of_decide_eq_true rfl⟩ cert138 cert139 (by decide +kernel) checked138 checked139
/-- The coverage subtree at node 135; `checked135` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert135 : Certificate 276 1228 1498 := .split ⟨51, of_decide_eq_true rfl⟩ cert136 cert137
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked135 : Certificate.checkMask projection candidates clauses 4166691513640608043984253957184736356294592904491224380429474760485722136506302464 0 cert135 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4166691513640608043984253957184736356294592904491224380429474760485722136506302464 0 4166691513640608043984253957184736356294592904491224380429474760487973936319987712 2251799813685248 ⟨51, of_decide_eq_true rfl⟩ cert136 cert137 (by decide +kernel) checked136 checked137
/-- The coverage subtree at node 133; `checked133` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert133 : Certificate 276 1228 1498 := .split ⟨266, of_decide_eq_true rfl⟩ cert134 cert135
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked133 : Certificate.checkMask projection candidates clauses 4048120414261596259870517268535839938652844440193608442853070194461619091755008000 0 cert133 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4048120414261596259870517268535839938652844440193608442853070194461619091755008000 0 4166691513640608043984253957184736356294592904491224380429474760485722136506302464 118571099379011784113736688648896417641748464297615937576404566024103044751294464 ⟨266, of_decide_eq_true rfl⟩ cert134 cert135 (by decide +kernel) checked134 checked135
/-- The coverage subtree at node 131; `checked131` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert131 : Certificate 276 1228 1498 := .split ⟨69, of_decide_eq_true rfl⟩ cert132 cert133
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked131 : Certificate.checkMask projection candidates clauses 4048120414261596259870517268535839938652844440193608442853069604165808733049356288 0 cert131 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4048120414261596259870517268535839938652844440193608442853069604165808733049356288 0 4048120414261596259870517268535839938652844440193608442853070194461619091755008000 590295810358705651712 ⟨69, of_decide_eq_true rfl⟩ cert132 cert133 (by decide +kernel) checked132 checked133
/-- The coverage subtree at node 129; `checked129` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert129 : Certificate 276 1228 1498 := .split ⟨53, of_decide_eq_true rfl⟩ cert130 cert131
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked129 : Certificate.checkMask projection candidates clauses 4048120414261596259870517268535839938652844440193608442853069604156801533794615296 0 cert129 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4048120414261596259870517268535839938652844440193608442853069604156801533794615296 0 4048120414261596259870517268535839938652844440193608442853069604165808733049356288 9007199254740992 ⟨53, of_decide_eq_true rfl⟩ cert130 cert131 (by decide +kernel) checked130 checked131
/-- The coverage subtree at node 127; `checked127` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert127 : Certificate 276 1228 1498 := .split ⟨196, of_decide_eq_true rfl⟩ cert128 cert129
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked127 : Certificate.checkMask projection candidates clauses 4048120414261596259870416834908073751760623067562837120190411966469690109242408960 0 cert127 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4048120414261596259870416834908073751760623067562837120190411966469690109242408960 0 4048120414261596259870517268535839938652844440193608442853069604156801533794615296 100433627766186892221372630771322662657637687111424552206336 ⟨196, of_decide_eq_true rfl⟩ cert128 cert129 (by decide +kernel) checked128 checked129
/-- The coverage subtree at node 125; `checked125` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert125 : Certificate 276 1228 1498 := .split ⟨101, of_decide_eq_true rfl⟩ cert126 cert127
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked125 : Certificate.checkMask projection candidates clauses 4048120414261596259870416834908073751760623067562834584889211510010887115835998208 0 cert125 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4048120414261596259870416834908073751760623067562834584889211510010887115835998208 0 4048120414261596259870416834908073751760623067562837120190411966469690109242408960 2535301200456458802993406410752 ⟨101, of_decide_eq_true rfl⟩ cert126 cert127 (by decide +kernel) checked126 checked127
/-- The coverage subtree at node 123; `checked123` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert123 : Certificate 276 1228 1498 := .split ⟨197, of_decide_eq_true rfl⟩ cert124 cert125
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked123 : Certificate.checkMask projection candidates clauses 4048120414261596259870215967652541377976180322301291939563896234636664266731585536 0 cert123 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4048120414261596259870215967652541377976180322301291939563896234636664266731585536 0 4048120414261596259870416834908073751760623067562834584889211510010887115835998208 200867255532373784442745261542645325315275374222849104412672 ⟨197, of_decide_eq_true rfl⟩ cert124 cert125 (by decide +kernel) checked124 checked125
/-- The coverage subtree at node 121; `checked121` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert121 : Certificate 276 1228 1498 := .split ⟨45, of_decide_eq_true rfl⟩ cert122 cert123
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked121 : Certificate.checkMask projection candidates clauses 4048120414261596259870215967652541377976180322301291939563896234636629082359496704 0 cert121 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4048120414261596259870215967652541377976180322301291939563896234636629082359496704 0 4048120414261596259870215967652541377976180322301291939563896234636664266731585536 35184372088832 ⟨45, of_decide_eq_true rfl⟩ cert122 cert123 (by decide +kernel) checked122 checked123
/-- The coverage subtree at node 119; `checked119` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert119 : Certificate 276 1228 1498 := .split ⟨186, of_decide_eq_true rfl⟩ cert120 cert121
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked119 : Certificate.checkMask projection candidates clauses 4048120414261596259870215869572826762559293387367082201944108483037325262608957440 0 cert119 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4048120414261596259870215869572826762559293387367082201944108483037325262608957440 0 4048120414261596259870215967652541377976180322301291939563896234636629082359496704 98079714615416886934934209737619787751599303819750539264 ⟨186, of_decide_eq_true rfl⟩ cert120 cert121 (by decide +kernel) checked120 checked121
/-- The coverage subtree at node 117; `checked117` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert117 : Certificate 276 1228 1498 := .split ⟨74, of_decide_eq_true rfl⟩ cert118 cert119
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked117 : Certificate.checkMask projection candidates clauses 4048120414261596259870215869572826762559293387367082201944089593571393784028102656 0 cert117 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4048120414261596259870215869572826762559293387367082201944089593571393784028102656 0 4048120414261596259870215869572826762559293387367082201944108483037325262608957440 18889465931478580854784 ⟨74, of_decide_eq_true rfl⟩ cert118 cert119 (by decide +kernel) checked118 checked119
/-- The coverage subtree at node 115; `checked115` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert115 : Certificate 276 1228 1498 := .split ⟨254, of_decide_eq_true rfl⟩ cert116 cert117
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked115 : Certificate.checkMask projection candidates clauses 4048091466239286930821359976826574590582330069870915791803079729175391805745692672 0 cert115 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4048091466239286930821359976826574590582330069870915791803079729175391805745692672 0 4048120414261596259870215869572826762559293387367082201944089593571393784028102656 28948022309329048855892746252171976963317496166410141009864396001978282409984 ⟨254, of_decide_eq_true rfl⟩ cert116 cert117 (by decide +kernel) checked116 checked117
/-- The coverage subtree at node 113; `checked113` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert113 : Certificate 276 1228 1498 := .split ⟨33, of_decide_eq_true rfl⟩ cert114 cert115
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked113 : Certificate.checkMask projection candidates clauses 4048091466239286930821359976826574590582330069870915791803079729175391797155758080 0 cert113 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4048091466239286930821359976826574590582330069870915791803079729175391797155758080 0 4048091466239286930821359976826574590582330069870915791803079729175391805745692672 8589934592 ⟨33, of_decide_eq_true rfl⟩ cert114 cert115 (by decide +kernel) checked114 checked115
/-- The coverage subtree at node 111; `checked111` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert111 : Certificate 276 1228 1498 := .split ⟨21, of_decide_eq_true rfl⟩ cert112 cert113
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked111 : Certificate.checkMask projection candidates clauses 4048091466239286930821359976826574590582330069870915791803079729175391797153660928 0 cert111 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4048091466239286930821359976826574590582330069870915791803079729175391797153660928 0 4048091466239286930821359976826574590582330069870915791803079729175391797155758080 2097152 ⟨21, of_decide_eq_true rfl⟩ cert112 cert113 (by decide +kernel) checked112 checked113
/-- The coverage subtree at node 109; `checked109` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert109 : Certificate 276 1228 1498 := .split ⟨42, of_decide_eq_true rfl⟩ cert110 cert111
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked109 : Certificate.checkMask projection candidates clauses 4048091466239286930821359976826574590582330069870915791803079729175387399107149824 0 cert109 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4048091466239286930821359976826574590582330069870915791803079729175387399107149824 0 4048091466239286930821359976826574590582330069870915791803079729175391797153660928 4398046511104 ⟨42, of_decide_eq_true rfl⟩ cert110 cert111 (by decide +kernel) checked110 checked111
/-- The coverage subtree at node 107; `checked107` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert107 : Certificate 276 1228 1498 := .split ⟨209, of_decide_eq_true rfl⟩ cert108 cert109
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked107 : Certificate.checkMask projection candidates clauses 4048091466239286929998607698165971569504845478592240539311711796358597467432845312 0 cert107 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4048091466239286929998607698165971569504845478592240539311711796358597467432845312 0 4048091466239286930821359976826574590582330069870915791803079729175387399107149824 822752278660603021077484591278675252491367932816789931674304512 ⟨209, of_decide_eq_true rfl⟩ cert108 cert109 (by decide +kernel) checked108 checked109
/-- The coverage subtree at node 105; `checked105` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert105 : Certificate 276 1228 1498 := .split ⟨79, of_decide_eq_true rfl⟩ cert106 cert107
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked105 : Certificate.checkMask projection candidates clauses 4048091466239286929998607698165971569504845478592240539311107333448790152845492224 0 cert105 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4048091466239286929998607698165971569504845478592240539311107333448790152845492224 0 4048091466239286929998607698165971569504845478592240539311711796358597467432845312 604462909807314587353088 ⟨79, of_decide_eq_true rfl⟩ cert106 cert107 (by decide +kernel) checked106 checked107
/-- The coverage subtree at node 103; `checked103` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert103 : Certificate 276 1228 1498 := .split ⟨78, of_decide_eq_true rfl⟩ cert104 cert105
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked103 : Certificate.checkMask projection candidates clauses 4048091466239286929998607698165971569504845478592240539310805101993886495551815680 0 cert103 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4048091466239286929998607698165971569504845478592240539310805101993886495551815680 0 4048091466239286929998607698165971569504845478592240539311107333448790152845492224 302231454903657293676544 ⟨78, of_decide_eq_true rfl⟩ cert104 cert105 (by decide +kernel) checked104 checked105
/-- The coverage subtree at node 101; `checked101` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert101 : Certificate 276 1228 1498 := .split ⟨166, of_decide_eq_true rfl⟩ cert102 cert103
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked101 : Certificate.checkMask projection candidates clauses 4048091466239286929998607698165878033400056300805475503481511259880628515869065216 0 cert101 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4048091466239286929998607698165878033400056300805475503481511259880628515869065216 0 4048091466239286929998607698165971569504845478592240539310805101993886495551815680 93536104789177786765035829293842113257979682750464 ⟨166, of_decide_eq_true rfl⟩ cert102 cert103 (by decide +kernel) checked102 checked103
/-- The coverage subtree at node 99; `checked99` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert99 : Certificate 276 1228 1498 := .split ⟨140, of_decide_eq_true rfl⟩ cert100 cert101
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked99 : Certificate.checkMask projection candidates clauses 4048091466239286929998607698165878033398662504230567339535165277488587993274941440 0 cert99 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4048091466239286929998607698165878033398662504230567339535165277488587993274941440 0 4048091466239286929998607698165878033400056300805475503481511259880628515869065216 1393796574908163946345982392040522594123776 ⟨140, of_decide_eq_true rfl⟩ cert100 cert101 (by decide +kernel) checked100 checked101
/-- The coverage subtree at node 97; `checked97` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert97 : Certificate 276 1228 1498 := .split ⟨88, of_decide_eq_true rfl⟩ cert98 cert99
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked97 : Certificate.checkMask projection candidates clauses 4048091466239286929998607698165878033398662504230567339225680267667242924550160384 0 cert97 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4048091466239286929998607698165878033398662504230567339225680267667242924550160384 0 4048091466239286929998607698165878033398662504230567339535165277488587993274941440 309485009821345068724781056 ⟨88, of_decide_eq_true rfl⟩ cert98 cert99 (by decide +kernel) checked98 checked99
/-- The coverage subtree at node 95; `checked95` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert95 : Certificate 276 1228 1498 := .split ⟨92, of_decide_eq_true rfl⟩ cert96 cert97
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked95 : Certificate.checkMask projection candidates clauses 4048091466239286929998607698165878033398662504230567334273920110525721824953663488 0 cert95 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4048091466239286929998607698165878033398662504230567334273920110525721824953663488 0 4048091466239286929998607698165878033398662504230567339225680267667242924550160384 4951760157141521099596496896 ⟨92, of_decide_eq_true rfl⟩ cert96 cert97 (by decide +kernel) checked96 checked97
/-- The coverage subtree at node 93; `checked93` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert93 : Certificate 276 1228 1498 := .split ⟨93, of_decide_eq_true rfl⟩ cert94 cert95
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked93 : Certificate.checkMask projection candidates clauses 4048091466239286929998607698165878033398662504230567324370399796242679625760669696 0 cert93 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4048091466239286929998607698165878033398662504230567324370399796242679625760669696 0 4048091466239286929998607698165878033398662504230567334273920110525721824953663488 9903520314283042199192993792 ⟨93, of_decide_eq_true rfl⟩ cert94 cert95 (by decide +kernel) checked94 checked95
/-- The coverage subtree at node 91; `checked91` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert91 : Certificate 276 1228 1498 := .split ⟨67, of_decide_eq_true rfl⟩ cert92 cert93
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked91 : Certificate.checkMask projection candidates clauses 4048091466239286929998607698165878033398662504230567324370399648668727036084256768 0 cert91 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4048091466239286929998607698165878033398662504230567324370399648668727036084256768 0 4048091466239286929998607698165878033398662504230567324370399796242679625760669696 147573952589676412928 ⟨67, of_decide_eq_true rfl⟩ cert92 cert93 (by decide +kernel) checked92 checked93
/-- The coverage subtree at node 89; `checked89` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert89 : Certificate 276 1228 1498 := .split ⟨187, of_decide_eq_true rfl⟩ cert90 cert91
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked89 : Certificate.checkMask projection candidates clauses 4048091466239286929998607502006448802564888634362147849130824145470119396583178240 0 cert89 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4048091466239286929998607502006448802564888634362147849130824145470119396583178240 0 4048091466239286929998607698165878033398662504230567324370399648668727036084256768 196159429230833773869868419475239575503198607639501078528 ⟨187, of_decide_eq_true rfl⟩ cert90 cert91 (by decide +kernel) checked90 checked91
/-- The coverage subtree at node 87; `checked87` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert87 : Certificate 276 1228 1498 := .split ⟨136, of_decide_eq_true rfl⟩ cert88 cert89
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked87 : Certificate.checkMask projection candidates clauses 4048091466239286929998607502006448802564801522076216088884177521570616863921045504 0 cert87 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4048091466239286929998607502006448802564801522076216088884177521570616863921045504 0 4048091466239286929998607502006448802564888634362147849130824145470119396583178240 87112285931760246646623899502532662132736 ⟨136, of_decide_eq_true rfl⟩ cert88 cert89 (by decide +kernel) checked88 checked89
/-- The coverage subtree at node 85; `checked85` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert85 : Certificate 276 1228 1498 := .split ⟨68, of_decide_eq_true rfl⟩ cert86 cert87
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked85 : Certificate.checkMask projection candidates clauses 4048091466239286929998607502006448802564801522076216088884177226422711684568219648 0 cert85 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4048091466239286929998607502006448802564801522076216088884177226422711684568219648 0 4048091466239286929998607502006448802564801522076216088884177521570616863921045504 295147905179352825856 ⟨68, of_decide_eq_true rfl⟩ cert86 cert87 (by decide +kernel) checked86 checked87
/-- The coverage subtree at node 83; `checked83` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert83 : Certificate 276 1228 1498 := .split ⟨169, of_decide_eq_true rfl⟩ cert84 cert85
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked83 : Certificate.checkMask projection candidates clauses 4048091466239286929998607502005700513726488099782095802249826489516647847106215936 0 cert83 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4048091466239286929998607502005700513726488099782095802249826489516647847106215936 0 4048091466239286929998607502006448802564801522076216088884177226422711684568219648 748288838313422294120286634350736906063837462003712 ⟨169, of_decide_eq_true rfl⟩ cert84 cert85 (by decide +kernel) checked84 checked85
/-- The coverage subtree at node 81; `checked81` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert81 : Certificate 276 1228 1498 := .split ⟨48, of_decide_eq_true rfl⟩ cert82 cert83
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked81 : Certificate.checkMask projection candidates clauses 4048091466239286929998607502005700513726488099782095802249826489516366372129505280 0 cert81 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4048091466239286929998607502005700513726488099782095802249826489516366372129505280 0 4048091466239286929998607502005700513726488099782095802249826489516647847106215936 281474976710656 ⟨48, of_decide_eq_true rfl⟩ cert82 cert83 (by decide +kernel) checked82 checked83
/-- The coverage subtree at node 79; `checked79` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert79 : Certificate 276 1228 1498 := .split ⟨170, of_decide_eq_true rfl⟩ cert80 cert81
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked79 : Certificate.checkMask projection candidates clauses 4048091466239286929998607502004203936049861255193855228981125015704238697205497856 0 cert79 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4048091466239286929998607502004203936049861255193855228981125015704238697205497856 0 4048091466239286929998607502005700513726488099782095802249826489516366372129505280 1496577676626844588240573268701473812127674924007424 ⟨170, of_decide_eq_true rfl⟩ cert80 cert81 (by decide +kernel) checked80 checked81
/-- The coverage subtree at node 77; `checked77` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert77 : Certificate 276 1228 1498 := .split ⟨39, of_decide_eq_true rfl⟩ cert78 cert79
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked77 : Certificate.checkMask projection candidates clauses 4048091466239286929998607502004203936049861255193855228981125015704238147449683968 0 cert77 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4048091466239286929998607502004203936049861255193855228981125015704238147449683968 0 4048091466239286929998607502004203936049861255193855228981125015704238697205497856 549755813888 ⟨39, of_decide_eq_true rfl⟩ cert78 cert79 (by decide +kernel) checked78 checked79
/-- The coverage subtree at node 75; `checked75` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert75 : Certificate 276 1228 1498 := .split ⟨267, of_decide_eq_true rfl⟩ cert76 cert77
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked75 : Certificate.checkMask projection candidates clauses 3810949267481263361771134124706411100766364326598623353828315883656032057947095040 0 cert75 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3810949267481263361771134124706411100766364326598623353828315883656032057947095040 0 4048091466239286929998607502004203936049861255193855228981125015704238147449683968 237142198758023568227473377297792835283496928595231875152809132048206089502588928 ⟨267, of_decide_eq_true rfl⟩ cert76 cert77 (by decide +kernel) checked76 checked77
/-- The coverage subtree at node 73; `checked73` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert73 : Certificate 276 1228 1498 := .split ⟨214, of_decide_eq_true rfl⟩ cert74 cert75
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked73 : Certificate.checkMask projection candidates clauses 3810949267481263335443061207567114426286857405681015274104542033518754244369350656 0 cert73 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3810949267481263335443061207567114426286857405681015274104542033518754244369350656 0 3810949267481263361771134124706411100766364326598623353828315883656032057947095040 26328072917139296674479506920917608079723773850137277813577744384 ⟨214, of_decide_eq_true rfl⟩ cert74 cert75 (by decide +kernel) checked74 checked75
/-- The coverage subtree at node 71; `checked71` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert71 : Certificate 276 1228 1498 := .split ⟨181, of_decide_eq_true rfl⟩ cert72 cert73
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked71 : Certificate.checkMask projection candidates clauses 3810949267481263335443061204502123344555079688964321219803923666281276000002146304 0 cert71 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3810949267481263335443061204502123344555079688964321219803923666281276000002146304 0 3810949267481263335443061207567114426286857405681015274104542033518754244369350656 3064991081731777716716694054300618367237478244367204352 ⟨181, of_decide_eq_true rfl⟩ cert72 cert73 (by decide +kernel) checked72 checked73
/-- The coverage subtree at node 69; `checked69` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert69 : Certificate 276 1228 1498 := .split ⟨172, of_decide_eq_true rfl⟩ cert70 cert71
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked69 : Certificate.checkMask projection candidates clauses 3810949267481263335443061204496137033848572310611358926729117771032765300306116608 0 cert69 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3810949267481263335443061204496137033848572310611358926729117771032765300306116608 0 3810949267481263335443061204502123344555079688964321219803923666281276000002146304 5986310706507378352962293074805895248510699696029696 ⟨172, of_decide_eq_true rfl⟩ cert70 cert71 (by decide +kernel) checked70 checked71
/-- The coverage subtree at node 67; `checked67` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert67 : Certificate 276 1228 1498 := .split ⟨157, of_decide_eq_true rfl⟩ cert68 cert69
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked67 : Certificate.checkMask projection candidates clauses 3810949267481263335443061204496136851160867644248494151268513681497387843314548736 0 cert67 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3810949267481263335443061204496136851160867644248494151268513681497387843314548736 0 3810949267481263335443061204496137033848572310611358926729117771032765300306116608 182687704666362864775460604089535377456991567872 ⟨157, of_decide_eq_true rfl⟩ cert68 cert69 (by decide +kernel) checked68 checked69
/-- The coverage subtree at node 65; `checked65` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert65 : Certificate 276 1228 1498 := .split ⟨125, of_decide_eq_true rfl⟩ cert66 cert67
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked65 : Certificate.checkMask projection candidates clauses 3810949267481263335443061204496136851160867601713198286151205748575561914343522304 0 cert65 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3810949267481263335443061204496136851160867601713198286151205748575561914343522304 0 3810949267481263335443061204496136851160867644248494151268513681497387843314548736 42535295865117307932921825928971026432 ⟨125, of_decide_eq_true rfl⟩ cert66 cert67 (by decide +kernel) checked66 checked67
/-- The coverage subtree at node 63; `checked63` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert63 : Certificate 276 1228 1498 := .split ⟨65, of_decide_eq_true rfl⟩ cert64 cert65
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked63 : Certificate.checkMask projection candidates clauses 3810949267481263335443061204496136851160867601713198286151205711682073766924419072 0 cert63 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3810949267481263335443061204496136851160867601713198286151205711682073766924419072 0 3810949267481263335443061204496136851160867601713198286151205748575561914343522304 36893488147419103232 ⟨65, of_decide_eq_true rfl⟩ cert64 cert65 (by decide +kernel) checked64 checked65
/-- The coverage subtree at node 61; `checked61` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert61 : Certificate 276 1228 1498 := .split ⟨195, of_decide_eq_true rfl⟩ cert62 cert63
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked61 : Certificate.checkMask projection candidates clauses 3810949267481263335443010987682253757714756915397812624819876892838518054648315904 0 cert61 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3810949267481263335443010987682253757714756915397812624819876892838518054648315904 0 3810949267481263335443061204496136851160867601713198286151205711682073766924419072 50216813883093446110686315385661331328818843555712276103168 ⟨195, of_decide_eq_true rfl⟩ cert62 cert63 (by decide +kernel) checked62 checked63
/-- The coverage subtree at node 59; `checked59` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert59 : Certificate 276 1228 1498 := .split ⟨40, of_decide_eq_true rfl⟩ cert60 cert61
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked59 : Certificate.checkMask projection candidates clauses 3810949267481263335443010987682253757714756915397812624819876892838516955136688128 0 cert59 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3810949267481263335443010987682253757714756915397812624819876892838516955136688128 0 3810949267481263335443010987682253757714756915397812624819876892838518054648315904 1099511627776 ⟨40, of_decide_eq_true rfl⟩ cert60 cert61 (by decide +kernel) checked60 checked61
/-- The coverage subtree at node 57; `checked57` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert57 : Certificate 276 1228 1498 := .split ⟨82, of_decide_eq_true rfl⟩ cert58 cert59
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked57 : Certificate.checkMask projection candidates clauses 3810949267481263335443010987682253757714756915397812624815041189560058438437863424 0 cert57 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3810949267481263335443010987682253757714756915397812624815041189560058438437863424 0 3810949267481263335443010987682253757714756915397812624819876892838516955136688128 4835703278458516698824704 ⟨82, of_decide_eq_true rfl⟩ cert58 cert59 (by decide +kernel) checked58 checked59
/-- The coverage subtree at node 55; `checked55` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert55 : Certificate 276 1228 1498 := .split ⟨183, of_decide_eq_true rfl⟩ cert56 cert57
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked55 : Certificate.checkMask projection candidates clauses 3810949267481263335443010975422289430787646048531036407612567720610145460969046016 0 cert55 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3810949267481263335443010975422289430787646048531036407612567720610145460969046016 0 3810949267481263335443010987682253757714756915397812624815041189560058438437863424 12259964326927110866866776217202473468949912977468817408 ⟨183, of_decide_eq_true rfl⟩ cert56 cert57 (by decide +kernel) checked56 checked57
/-- The coverage subtree at node 53; `checked53` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert53 : Certificate 276 1228 1498 := .split ⟨15, of_decide_eq_true rfl⟩ cert54 cert55
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked53 : Certificate.checkMask projection candidates clauses 3810949267481263335443010975422289430787646048531036407612567720610145460969013248 0 cert53 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3810949267481263335443010975422289430787646048531036407612567720610145460969013248 0 3810949267481263335443010975422289430787646048531036407612567720610145460969046016 32768 ⟨15, of_decide_eq_true rfl⟩ cert54 cert55 (by decide +kernel) checked54 checked55
/-- The coverage subtree at node 51; `checked51` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert51 : Certificate 276 1228 1498 := .split ⟨46, of_decide_eq_true rfl⟩ cert52 cert53
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked51 : Certificate.checkMask projection candidates clauses 3810949267481263335443010975422289430787646048531036407612567720610075092224835584 0 cert51 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3810949267481263335443010975422289430787646048531036407612567720610075092224835584 0 3810949267481263335443010975422289430787646048531036407612567720610145460969013248 70368744177664 ⟨46, of_decide_eq_true rfl⟩ cert52 cert53 (by decide +kernel) checked52 checked53
/-- The coverage subtree at node 49; `checked49` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert49 : Certificate 276 1228 1498 := .split ⟨192, of_decide_eq_true rfl⟩ cert50 cert51
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked49 : Certificate.checkMask projection candidates clauses 3810949267481263335443004698320554044106882212741613199946151618254630628190322688 0 cert49 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3810949267481263335443004698320554044106882212741613199946151618254630628190322688 0 3810949267481263335443010975422289430787646048531036407612567720610075092224835584 6277101735386680763835789423207666416102355444464034512896 ⟨192, of_decide_eq_true rfl⟩ cert50 cert51 (by decide +kernel) checked50 checked51
/-- The coverage subtree at node 47; `checked47` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert47 : Certificate 276 1228 1498 := .split ⟨222, of_decide_eq_true rfl⟩ cert48 cert49
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked47 : Certificate.checkMask projection candidates clauses 3810949267481256595456337910660605377353110457833944790660045983111510352287760384 0 cert47 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3810949267481256595456337910660605377353110457833944790660045983111510352287760384 0 3810949267481263335443004698320554044106882212741613199946151618254630628190322688 6739986666787659948666753771754907668409286105635143120275902562304 ⟨222, of_decide_eq_true rfl⟩ cert48 cert49 (by decide +kernel) checked48 checked49
/-- The coverage subtree at node 45; `checked45` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert45 : Certificate 276 1228 1498 := .split ⟨190, of_decide_eq_true rfl⟩ cert46 cert47
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked45 : Certificate.checkMask projection candidates clauses 3810949267481256595456336341385171530682919498886588988743441957522649236279132160 0 cert45 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3810949267481256595456336341385171530682919498886588988743441957522649236279132160 0 3810949267481256595456337910660605377353110457833944790660045983111510352287760384 1569275433846670190958947355801916604025588861116008628224 ⟨190, of_decide_eq_true rfl⟩ cert46 cert47 (by decide +kernel) checked46 checked47
/-- The coverage subtree at node 43; `checked43` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert43 : Certificate 276 1228 1498 := .split ⟨149, of_decide_eq_true rfl⟩ cert44 cert45
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked43 : Certificate.checkMask projection candidates clauses 3810949267481256595456336341385171529969295652533609048214298972797901668087758848 0 cert43 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3810949267481256595456336341385171529969295652533609048214298972797901668087758848 0 3810949267481256595456336341385171530682919498886588988743441957522649236279132160 713623846352979940529142984724747568191373312 ⟨149, of_decide_eq_true rfl⟩ cert44 cert45 (by decide +kernel) checked44 checked45
/-- The coverage subtree at node 41; `checked41` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert41 : Certificate 276 1228 1498 := .split ⟨263, of_decide_eq_true rfl⟩ cert42 cert43
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked41 : Certificate.checkMask projection candidates clauses 3796127880058880122442119255304059477764077094496407056017248402044888787493847040 0 cert41 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3796127880058880122442119255304059477764077094496407056017248402044888787493847040 0 3810949267481256595456336341385171529969295652533609048214298972797901668087758848 14821387422376473014217086081112052205218558037201992197050570753012880593911808 ⟨263, of_decide_eq_true rfl⟩ cert42 cert43 (by decide +kernel) checked42 checked43
/-- The coverage subtree at node 39; `checked39` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert39 : Certificate 276 1228 1498 := .split ⟨271, of_decide_eq_true rfl⟩ cert40 cert41
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked39 : Certificate.checkMask projection candidates clauses 1852699930503030802545218539374113228126236972697053572302289273591355452424192 0 cert39 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1852699930503030802545218539374113228126236972697053572302289273591355452424192 0 3796127880058880122442119255304059477764077094496407056017248402044888787493847040 3794275180128377091639574036764685364535950857523710002444946112771297432041422848 ⟨271, of_decide_eq_true rfl⟩ cert40 cert41 (by decide +kernel) checked40 checked41
/-- The coverage subtree at node 37; `checked37` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert37 : Certificate 276 1228 1498 := .split ⟨37, of_decide_eq_true rfl⟩ cert38 cert39
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked37 : Certificate.checkMask projection candidates clauses 1852699930503030802545218539374113228126236972697053572302289273591218013470720 0 cert37 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1852699930503030802545218539374113228126236972697053572302289273591218013470720 0 1852699930503030802545218539374113228126236972697053572302289273591355452424192 137438953472 ⟨37, of_decide_eq_true rfl⟩ cert38 cert39 (by decide +kernel) checked38 checked39
/-- The coverage subtree at node 35; `checked35` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert35 : Certificate 276 1228 1498 := .split ⟨260, of_decide_eq_true rfl⟩ cert36 cert37
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked35 : Certificate.checkMask projection candidates clauses 26502705971675768082779235106702473917218046804547670967929464607939231744 0 cert35 = true := by
  exact Certificate.checkMask_split projection candidates clauses 26502705971675768082779235106702473917218046804547670967929464607939231744 0 1852699930503030802545218539374113228126236972697053572302289273591218013470720 1852673427797059126777135760139006525652319754650249024631321344126610074238976 ⟨260, of_decide_eq_true rfl⟩ cert36 cert37 (by decide +kernel) checked36 checked37
/-- The coverage subtree at node 33; `checked33` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert33 : Certificate 276 1228 1498 := .split ⟨133, of_decide_eq_true rfl⟩ cert34 cert35
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked33 : Certificate.checkMask projection candidates clauses 26502705971675768082779235106702463028182305334516840139942026791356465152 0 cert33 = true := by
  exact Certificate.checkMask_split projection candidates clauses 26502705971675768082779235106702463028182305334516840139942026791356465152 0 26502705971675768082779235106702473917218046804547670967929464607939231744 10889035741470030830827987437816582766592 ⟨133, of_decide_eq_true rfl⟩ cert34 cert35 (by decide +kernel) checked34 checked35
/-- The coverage subtree at node 31; `checked31` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert31 : Certificate 276 1228 1498 := .split ⟨130, of_decide_eq_true rfl⟩ cert32 cert33
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked31 : Certificate.checkMask projection candidates clauses 26502705971675768082779235106702461667052837650762986286443597064283619328 0 cert31 = true := by
  exact Certificate.checkMask_split projection candidates clauses 26502705971675768082779235106702461667052837650762986286443597064283619328 0 26502705971675768082779235106702463028182305334516840139942026791356465152 1361129467683753853853498429727072845824 ⟨130, of_decide_eq_true rfl⟩ cert32 cert33 (by decide +kernel) checked32 checked33
/-- The coverage subtree at node 29; `checked29` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert29 : Certificate 276 1228 1498 := .split ⟨128, of_decide_eq_true rfl⟩ cert30 cert31
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked29 : Certificate.checkMask projection candidates clauses 26502705971675768082779235106702461326770470729824522823068989632515407872 0 cert29 = true := by
  exact Certificate.checkMask_split projection candidates clauses 26502705971675768082779235106702461326770470729824522823068989632515407872 0 26502705971675768082779235106702461667052837650762986286443597064283619328 340282366920938463463374607431768211456 ⟨128, of_decide_eq_true rfl⟩ cert30 cert31 (by decide +kernel) checked30 checked31
/-- The coverage subtree at node 27; `checked27` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert27 : Certificate 276 1228 1498 := .split ⟨36, of_decide_eq_true rfl⟩ cert28 cert29
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked27 : Certificate.checkMask projection candidates clauses 26502705971675768082779235106702461326770470729824522823068989563795931136 0 cert27 = true := by
  exact Certificate.checkMask_split projection candidates clauses 26502705971675768082779235106702461326770470729824522823068989563795931136 0 26502705971675768082779235106702461326770470729824522823068989632515407872 68719476736 ⟨36, of_decide_eq_true rfl⟩ cert28 cert29 (by decide +kernel) checked28 checked29
/-- The coverage subtree at node 25; `checked25` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert25 : Certificate 276 1228 1498 := .split ⟨240, of_decide_eq_true rfl⟩ cert26 cert27
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked25 : Certificate.checkMask projection candidates clauses 24735858906897383753195937605959542810942986832948903864947383362503311360 0 cert25 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24735858906897383753195937605959542810942986832948903864947383362503311360 0 26502705971675768082779235106702461326770470729824522823068989563795931136 1766847064778384329583297500742918515827483896875618958121606201292619776 ⟨240, of_decide_eq_true rfl⟩ cert26 cert27 (by decide +kernel) checked26 checked27
/-- The coverage subtree at node 23; `checked23` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert23 : Certificate 276 1228 1498 := .split ⟨191, of_decide_eq_true rfl⟩ cert24 cert25
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked23 : Certificate.checkMask projection candidates clauses 24735858906897380614645069912619160893048275229115695813769661130486054912 0 cert23 = true := by
  exact Certificate.checkMask_split projection candidates clauses 24735858906897380614645069912619160893048275229115695813769661130486054912 0 24735858906897383753195937605959542810942986832948903864947383362503311360 3138550867693340381917894711603833208051177722232017256448 ⟨191, of_decide_eq_true rfl⟩ cert24 cert25 (by decide +kernel) checked24 checked25
/-- The coverage subtree at node 21; `checked21` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert21 : Certificate 276 1228 1498 := .split ⟨241, of_decide_eq_true rfl⟩ cert22 cert23
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked21 : Certificate.checkMask projection candidates clauses 21202164777340611955478474911133323861393307435364457897526448727900815360 0 cert21 = true := by
  exact Certificate.checkMask_split projection candidates clauses 21202164777340611955478474911133323861393307435364457897526448727900815360 0 24735858906897380614645069912619160893048275229115695813769661130486054912 3533694129556768659166595001485837031654967793751237916243212402585239552 ⟨241, of_decide_eq_true rfl⟩ cert22 cert23 (by decide +kernel) checked22 checked23
/-- The coverage subtree at node 19; `checked19` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert19 : Certificate 276 1228 1498 := .split ⟨72, of_decide_eq_true rfl⟩ cert20 cert21
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked19 : Certificate.checkMask projection candidates clauses 21202164777340611955478474911133323861393307435364453175159965858255601664 0 cert19 = true := by
  exact Certificate.checkMask_split projection candidates clauses 21202164777340611955478474911133323861393307435364453175159965858255601664 0 21202164777340611955478474911133323861393307435364457897526448727900815360 4722366482869645213696 ⟨72, of_decide_eq_true rfl⟩ cert20 cert21 (by decide +kernel) checked20 checked21
/-- The coverage subtree at node 17; `checked17` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert17 : Certificate 276 1228 1498 := .split ⟨178, of_decide_eq_true rfl⟩ cert18 cert19
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked17 : Certificate.checkMask projection candidates clauses 21202164777340611955095351025916851646803720678576875879255281077709701120 0 cert17 = true := by
  exact Certificate.checkMask_split projection candidates clauses 21202164777340611955095351025916851646803720678576875879255281077709701120 0 21202164777340611955478474911133323861393307435364453175159965858255601664 383123885216472214589586756787577295904684780545900544 ⟨178, of_decide_eq_true rfl⟩ cert18 cert19 (by decide +kernel) checked18 checked19
/-- The coverage subtree at node 15; `checked15` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert15 : Certificate 276 1228 1498 := .split ⟨242, of_decide_eq_true rfl⟩ cert16 cert17
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked15 : Certificate.checkMask projection candidates clauses 14134776518227074636762161022945177583493785091074400046768856272539222016 0 cert15 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14134776518227074636762161022945177583493785091074400046768856272539222016 0 21202164777340611955095351025916851646803720678576875879255281077709701120 7067388259113537318333190002971674063309935587502475832486424805170479104 ⟨242, of_decide_eq_true rfl⟩ cert16 cert17 (by decide +kernel) checked16 checked17
/-- The coverage subtree at node 13; `checked13` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert13 : Certificate 276 1228 1498 := .split ⟨176, of_decide_eq_true rfl⟩ cert14 cert15
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked13 : Certificate.checkMask projection candidates clauses 14134776518227074636666380051641059529846388401877505722792685077402746880 0 cert13 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14134776518227074636666380051641059529846388401877505722792685077402746880 0 14134776518227074636762161022945177583493785091074400046768856272539222016 95780971304118053647396689196894323976171195136475136 ⟨176, of_decide_eq_true rfl⟩ cert14 cert15 (by decide +kernel) checked14 checked15
/-- The coverage subtree at node 11; `checked11` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert11 : Certificate 276 1228 1498 := .split ⟨144, of_decide_eq_true rfl⟩ cert12 cert13
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked11 : Certificate.checkMask projection candidates clauses 14134776518227074636666380051618758784647857778735970004520036715896766464 0 cert11 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14134776518227074636666380051618758784647857778735970004520036715896766464 0 14134776518227074636666380051641059529846388401877505722792685077402746880 22300745198530623141535718272648361505980416 ⟨144, of_decide_eq_true rfl⟩ cert12 cert13 (by decide +kernel) checked12 checked13
/-- The coverage subtree at node 9; `checked9` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert9 : Certificate 276 1228 1498 := .split ⟨139, of_decide_eq_true rfl⟩ cert10 cert11
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked9 : Certificate.checkMask projection candidates clauses 14134776518227074636666380051618061886360403696762797013324016454599704576 0 cert9 = true := by
  exact Certificate.checkMask_split projection candidates clauses 14134776518227074636666380051618061886360403696762797013324016454599704576 0 14134776518227074636666380051618758784647857778735970004520036715896766464 696898287454081973172991196020261297061888 ⟨139, of_decide_eq_true rfl⟩ cert10 cert11 (by decide +kernel) checked10 checked11
/-- The coverage subtree at node 7; `checked7` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert7 : Certificate 276 1228 1498 := .split ⟨243, of_decide_eq_true rfl⟩ cert8 cert9
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked7 : Certificate.checkMask projection candidates clauses 45674713759740532521757845348351166844258746368 0 cert7 = true := by
  exact Certificate.checkMask_split projection candidates clauses 45674713759740532521757845348351166844258746368 0 14134776518227074636666380051618061886360403696762797013324016454599704576 14134776518227074636666380005943348126619871175004951664972849610340958208 ⟨243, of_decide_eq_true rfl⟩ cert8 cert9 (by decide +kernel) checked8 checked9
/-- The coverage subtree at node 5; `checked5` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert5 : Certificate 276 1228 1498 := .split ⟨155, of_decide_eq_true rfl⟩ cert6 cert7
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked5 : Certificate.checkMask projection candidates clauses 2787593149816327892694325967322480010854400 0 cert5 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2787593149816327892694325967322480010854400 0 45674713759740532521757845348351166844258746368 45671926166590716193865151022383844364247891968 ⟨155, of_decide_eq_true rfl⟩ cert6 cert7 (by decide +kernel) checked6 checked7
/-- The coverage subtree at node 3; `checked3` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert3 : Certificate 276 1228 1498 := .split ⟨141, of_decide_eq_true rfl⟩ cert4 cert5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked3 : Certificate.checkMask projection candidates clauses 2361183241434822606848 0 cert3 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2361183241434822606848 0 2787593149816327892694325967322480010854400 2787593149816327892691964784081045188247552 ⟨141, of_decide_eq_true rfl⟩ cert4 cert5 (by decide +kernel) checked4 checked5
/-- The coverage subtree at node 1; `checked1` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert1 : Certificate 276 1228 1498 := .split ⟨71, of_decide_eq_true rfl⟩ cert2 cert3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked1 : Certificate.checkMask projection candidates clauses 0 0 cert1 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 0 2361183241434822606848 2361183241434822606848 ⟨71, of_decide_eq_true rfl⟩ cert2 cert3 (by decide +kernel) checked2 checked3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem coverage (r : Row 276) (h : ∀ i, Satisfies (clauses i) r) :
    ∃ j, (fun i ↦ r (projection i)) = candidates j :=
  Certificate.coversMask projection candidates clauses cert1 checked1 r h
end TopologyByExample.Slices.CompactConnectedCWComplexes.Candidates
