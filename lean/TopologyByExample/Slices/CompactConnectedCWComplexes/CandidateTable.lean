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
def projection (i : Fin 19) : Fin 306 := (if i.val < 9 then (if i.val < 4 then (if i.val < 2 then (if i.val < 1 then ⟨53, of_decide_eq_true rfl⟩ else ⟨245, of_decide_eq_true rfl⟩) else (if i.val < 3 then ⟨1, of_decide_eq_true rfl⟩ else ⟨99, of_decide_eq_true rfl⟩)) else (if i.val < 6 then (if i.val < 5 then ⟨274, of_decide_eq_true rfl⟩ else ⟨17, of_decide_eq_true rfl⟩) else (if i.val < 7 then ⟨116, of_decide_eq_true rfl⟩ else (if i.val < 8 then ⟨3, of_decide_eq_true rfl⟩ else ⟨215, of_decide_eq_true rfl⟩)))) else (if i.val < 14 then (if i.val < 11 then (if i.val < 10 then ⟨280, of_decide_eq_true rfl⟩ else ⟨275, of_decide_eq_true rfl⟩) else (if i.val < 12 then ⟨94, of_decide_eq_true rfl⟩ else (if i.val < 13 then ⟨107, of_decide_eq_true rfl⟩ else ⟨265, of_decide_eq_true rfl⟩))) else (if i.val < 16 then (if i.val < 15 then ⟨82, of_decide_eq_true rfl⟩ else ⟨134, of_decide_eq_true rfl⟩) else (if i.val < 17 then ⟨4, of_decide_eq_true rfl⟩ else (if i.val < 18 then ⟨105, of_decide_eq_true rfl⟩ else ⟨133, of_decide_eq_true rfl⟩)))))
end
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The study-independent clauses, in canonical order. -/
@[expose]
noncomputable def commonClauses (i : Fin 1804) : List (Literal 306) := (if i.val < 902 then (if i.val < 451 then (if i.val < 225 then (if i.val < 112 then (if i.val < 56 then (if i.val < 28 then (if i.val < 14 then (if i.val < 7 then (if i.val < 3 then (if i.val < 1 then [(⟨0, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, true)] else (if i.val < 2 then [(⟨2, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)] else [(⟨2, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 5 then (if i.val < 4 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨3, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)]) else (if i.val < 6 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, true)] else [(⟨3, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 10 then (if i.val < 8 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, true)] else (if i.val < 9 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)])) else (if i.val < 12 then (if i.val < 11 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]) else (if i.val < 13 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 21 then (if i.val < 17 then (if i.val < 15 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨290, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else (if i.val < 16 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)] else [(⟨5, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)])) else (if i.val < 19 then (if i.val < 18 then [(⟨6, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)] else [(⟨6, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)]) else (if i.val < 20 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else [(⟨7, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 24 then (if i.val < 22 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else (if i.val < 23 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] else [(⟨7, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)])) else (if i.val < 26 then (if i.val < 25 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)] else [(⟨7, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)]) else (if i.val < 27 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else [(⟨7, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 42 then (if i.val < 35 then (if i.val < 31 then (if i.val < 29 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else (if i.val < 30 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)])) else (if i.val < 33 then (if i.val < 32 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)]) else (if i.val < 34 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 38 then (if i.val < 36 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false)] else (if i.val < 37 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨228, of_decide_eq_true rfl⟩, true)])) else (if i.val < 40 then (if i.val < 39 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true), (⟨95, of_decide_eq_true rfl⟩, true)]) else (if i.val < 41 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 49 then (if i.val < 45 then (if i.val < 43 then [(⟨9, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)] else (if i.val < 44 then [(⟨10, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)] else [(⟨11, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)])) else (if i.val < 47 then (if i.val < 46 then [(⟨12, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 48 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 52 then (if i.val < 50 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)] else (if i.val < 51 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, false)])) else (if i.val < 54 then (if i.val < 53 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 55 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 84 then (if i.val < 70 then (if i.val < 63 then (if i.val < 59 then (if i.val < 57 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)] else (if i.val < 58 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, true)])) else (if i.val < 61 then (if i.val < 60 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 62 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨15, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 66 then (if i.val < 64 then [(⟨15, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else (if i.val < 65 then [(⟨15, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨15, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)])) else (if i.val < 68 then (if i.val < 67 then [(⟨15, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)]) else (if i.val < 69 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨16, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 77 then (if i.val < 73 then (if i.val < 71 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else (if i.val < 72 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨16, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)])) else (if i.val < 75 then (if i.val < 74 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨18, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)]) else (if i.val < 76 then [(⟨19, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false)] else [(⟨30, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 80 then (if i.val < 78 then [(⟨20, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)] else (if i.val < 79 then [(⟨20, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨21, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)])) else (if i.val < 82 then (if i.val < 81 then [(⟨21, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)] else [(⟨21, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)]) else (if i.val < 83 then [(⟨21, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨21, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)]))))) else (if i.val < 98 then (if i.val < 91 then (if i.val < 87 then (if i.val < 85 then [(⟨21, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else (if i.val < 86 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)] else [(⟨21, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)])) else (if i.val < 89 then (if i.val < 88 then [(⟨21, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, true), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨22, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)]) else (if i.val < 90 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 94 then (if i.val < 92 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)] else (if i.val < 93 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 96 then (if i.val < 95 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨222, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 97 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨222, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true), (⟨47, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 105 then (if i.val < 101 then (if i.val < 99 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 100 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)])) else (if i.val < 103 then (if i.val < 102 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)]) else (if i.val < 104 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 108 then (if i.val < 106 then [(⟨25, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, true)] else (if i.val < 107 then [(⟨25, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨26, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)])) else (if i.val < 110 then (if i.val < 109 then [(⟨26, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)] else [(⟨26, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)]) else (if i.val < 111 then [(⟨26, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨28, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 168 then (if i.val < 140 then (if i.val < 126 then (if i.val < 119 then (if i.val < 115 then (if i.val < 113 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false)] else (if i.val < 114 then [(⟨29, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, true)] else [(⟨30, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)])) else (if i.val < 117 then (if i.val < 116 then [(⟨30, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)] else [(⟨30, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true), (⟨31, of_decide_eq_true rfl⟩, true)]) else (if i.val < 118 then [(⟨31, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨31, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 122 then (if i.val < 120 then [(⟨31, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false)] else (if i.val < 121 then [(⟨33, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨33, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)])) else (if i.val < 124 then (if i.val < 123 then [(⟨33, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false)] else [(⟨58, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]) else (if i.val < 125 then [(⟨34, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)] else [(⟨34, of_decide_eq_true rfl⟩, false), (⟨281, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 133 then (if i.val < 129 then (if i.val < 127 then [(⟨34, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else (if i.val < 128 then [(⟨34, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨35, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)])) else (if i.val < 131 then (if i.val < 130 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨291, of_decide_eq_true rfl⟩, true)] else [(⟨36, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)]) else (if i.val < 132 then [(⟨36, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false)] else [(⟨37, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 136 then (if i.val < 134 then [(⟨39, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] else (if i.val < 135 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)])) else (if i.val < 138 then (if i.val < 137 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)]) else (if i.val < 139 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 154 then (if i.val < 147 then (if i.val < 143 then (if i.val < 141 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] else (if i.val < 142 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)])) else (if i.val < 145 then (if i.val < 144 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)]) else (if i.val < 146 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 150 then (if i.val < 148 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else (if i.val < 149 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)])) else (if i.val < 152 then (if i.val < 151 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨189, of_decide_eq_true rfl⟩, true)]) else (if i.val < 153 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 161 then (if i.val < 157 then (if i.val < 155 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)] else (if i.val < 156 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)])) else (if i.val < 159 then (if i.val < 158 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)]) else (if i.val < 160 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 164 then (if i.val < 162 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else (if i.val < 163 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])) else (if i.val < 166 then (if i.val < 165 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)]) else (if i.val < 167 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨41, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 196 then (if i.val < 182 then (if i.val < 175 then (if i.val < 171 then (if i.val < 169 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else (if i.val < 170 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)])) else (if i.val < 173 then (if i.val < 172 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨247, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)]) else (if i.val < 174 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 178 then (if i.val < 176 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else (if i.val < 177 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, true), (⟨299, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)])) else (if i.val < 180 then (if i.val < 179 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)]) else (if i.val < 181 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 189 then (if i.val < 185 then (if i.val < 183 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)] else (if i.val < 184 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])) else (if i.val < 187 then (if i.val < 186 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)]) else (if i.val < 188 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 192 then (if i.val < 190 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] else (if i.val < 191 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)])) else (if i.val < 194 then (if i.val < 193 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)]) else (if i.val < 195 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 210 then (if i.val < 203 then (if i.val < 199 then (if i.val < 197 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)] else (if i.val < 198 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)])) else (if i.val < 201 then (if i.val < 200 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨58, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)]) else (if i.val < 202 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨220, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨44, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 206 then (if i.val < 204 then [(⟨44, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] else (if i.val < 205 then [(⟨44, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)])) else (if i.val < 208 then (if i.val < 207 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)]) else (if i.val < 209 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 217 then (if i.val < 213 then (if i.val < 211 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] else (if i.val < 212 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else [(⟨47, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)])) else (if i.val < 215 then (if i.val < 214 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨46, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)]) else (if i.val < 216 then [(⟨47, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] else [(⟨47, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 221 then (if i.val < 219 then (if i.val < 218 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)]) else (if i.val < 220 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)])) else (if i.val < 223 then (if i.val < 222 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)]) else (if i.val < 224 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)] else [(⟨47, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 338 then (if i.val < 281 then (if i.val < 253 then (if i.val < 239 then (if i.val < 232 then (if i.val < 228 then (if i.val < 226 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)] else (if i.val < 227 then [(⟨187, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨186, of_decide_eq_true rfl⟩, true)] else [(⟨203, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨202, of_decide_eq_true rfl⟩, true)])) else (if i.val < 230 then (if i.val < 229 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)]) else (if i.val < 231 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨248, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨249, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 235 then (if i.val < 233 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨281, of_decide_eq_true rfl⟩, true)] else (if i.val < 234 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)])) else (if i.val < 237 then (if i.val < 236 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)]) else (if i.val < 238 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 246 then (if i.val < 242 then (if i.val < 240 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else (if i.val < 241 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)])) else (if i.val < 244 then (if i.val < 243 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)]) else (if i.val < 245 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨193, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 249 then (if i.val < 247 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨153, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)] else (if i.val < 248 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)])) else (if i.val < 251 then (if i.val < 250 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)]) else (if i.val < 252 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 267 then (if i.val < 260 then (if i.val < 256 then (if i.val < 254 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] else (if i.val < 255 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)])) else (if i.val < 258 then (if i.val < 257 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)]) else (if i.val < 259 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨153, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 263 then (if i.val < 261 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, true), (⟨265, of_decide_eq_true rfl⟩, true)] else (if i.val < 262 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)])) else (if i.val < 265 then (if i.val < 264 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] else [(⟨51, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false)]) else (if i.val < 266 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false)] else [(⟨51, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 274 then (if i.val < 270 then (if i.val < 268 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false)] else (if i.val < 269 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false)] else [(⟨51, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, false)])) else (if i.val < 272 then (if i.val < 271 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false)] else [(⟨51, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false)]) else (if i.val < 273 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, false)] else [(⟨51, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 277 then (if i.val < 275 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, false)] else (if i.val < 276 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false)] else [(⟨52, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])) else (if i.val < 279 then (if i.val < 278 then [(⟨52, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨52, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)]) else (if i.val < 280 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true)] else [(⟨53, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 309 then (if i.val < 295 then (if i.val < 288 then (if i.val < 284 then (if i.val < 282 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] else (if i.val < 283 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, true)] else [(⟨53, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, true)])) else (if i.val < 286 then (if i.val < 285 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨292, of_decide_eq_true rfl⟩, true)] else [(⟨53, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)]) else (if i.val < 287 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 291 then (if i.val < 289 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else (if i.val < 290 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨205, of_decide_eq_true rfl⟩, true)])) else (if i.val < 293 then (if i.val < 292 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)]) else (if i.val < 294 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 302 then (if i.val < 298 then (if i.val < 296 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else (if i.val < 297 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else [(⟨56, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)])) else (if i.val < 300 then (if i.val < 299 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)]) else (if i.val < 301 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 305 then (if i.val < 303 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 304 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)])) else (if i.val < 307 then (if i.val < 306 then [(⟨57, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨57, of_decide_eq_true rfl⟩, false), (⟨295, of_decide_eq_true rfl⟩, true)]) else (if i.val < 308 then [(⟨57, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 323 then (if i.val < 316 then (if i.val < 312 then (if i.val < 310 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else (if i.val < 311 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)])) else (if i.val < 314 then (if i.val < 313 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)]) else (if i.val < 315 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨294, of_decide_eq_true rfl⟩, true)] else [(⟨60, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 319 then (if i.val < 317 then [(⟨60, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else (if i.val < 318 then [(⟨61, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)])) else (if i.val < 321 then (if i.val < 320 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)]) else (if i.val < 322 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)] else [(⟨62, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 330 then (if i.val < 326 then (if i.val < 324 then [(⟨62, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else (if i.val < 325 then [(⟨62, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨62, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])) else (if i.val < 328 then (if i.val < 327 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true)]) else (if i.val < 329 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 334 then (if i.val < 332 then (if i.val < 331 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)]) else (if i.val < 333 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)])) else (if i.val < 336 then (if i.val < 335 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, true)]) else (if i.val < 337 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 394 then (if i.val < 366 then (if i.val < 352 then (if i.val < 345 then (if i.val < 341 then (if i.val < 339 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else (if i.val < 340 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true), (⟨72, of_decide_eq_true rfl⟩, true)] else [(⟨63, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)])) else (if i.val < 343 then (if i.val < 342 then [(⟨63, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)]) else (if i.val < 344 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨64, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 348 then (if i.val < 346 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else (if i.val < 347 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true), (⟨58, of_decide_eq_true rfl⟩, false)])) else (if i.val < 350 then (if i.val < 349 then [(⟨66, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)] else [(⟨66, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)]) else (if i.val < 351 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 359 then (if i.val < 355 then (if i.val < 353 then [(⟨67, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)] else (if i.val < 354 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨68, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)])) else (if i.val < 357 then (if i.val < 356 then [(⟨68, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)]) else (if i.val < 358 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 362 then (if i.val < 360 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] else (if i.val < 361 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)])) else (if i.val < 364 then (if i.val < 363 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 365 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 380 then (if i.val < 373 then (if i.val < 369 then (if i.val < 367 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 368 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)])) else (if i.val < 371 then (if i.val < 370 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)]) else (if i.val < 372 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 376 then (if i.val < 374 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)] else (if i.val < 375 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])) else (if i.val < 378 then (if i.val < 377 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)]) else (if i.val < 379 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 387 then (if i.val < 383 then (if i.val < 381 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else (if i.val < 382 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨72, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)])) else (if i.val < 385 then (if i.val < 384 then [(⟨72, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false)] else [(⟨74, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)]) else (if i.val < 386 then [(⟨74, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else [(⟨210, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨188, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 390 then (if i.val < 388 then [(⟨210, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨188, of_decide_eq_true rfl⟩, true)] else (if i.val < 389 then [(⟨210, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨188, of_decide_eq_true rfl⟩, true)] else [(⟨76, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)])) else (if i.val < 392 then (if i.val < 391 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)]) else (if i.val < 393 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, false)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨94, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 422 then (if i.val < 408 then (if i.val < 401 then (if i.val < 397 then (if i.val < 395 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, true)] else (if i.val < 396 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨245, of_decide_eq_true rfl⟩, false)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)])) else (if i.val < 399 then (if i.val < 398 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨265, of_decide_eq_true rfl⟩, true), (⟨107, of_decide_eq_true rfl⟩, false)]) else (if i.val < 400 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨53, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 404 then (if i.val < 402 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else (if i.val < 403 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)])) else (if i.val < 406 then (if i.val < 405 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)]) else (if i.val < 407 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 415 then (if i.val < 411 then (if i.val < 409 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else (if i.val < 410 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨220, of_decide_eq_true rfl⟩, false)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)])) else (if i.val < 413 then (if i.val < 412 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨107, of_decide_eq_true rfl⟩, false)]) else (if i.val < 414 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 418 then (if i.val < 416 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)] else (if i.val < 417 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)])) else (if i.val < 420 then (if i.val < 419 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)]) else (if i.val < 421 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 436 then (if i.val < 429 then (if i.val < 425 then (if i.val < 423 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)] else (if i.val < 424 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)])) else (if i.val < 427 then (if i.val < 426 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨102, of_decide_eq_true rfl⟩, true)]) else (if i.val < 428 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨245, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 432 then (if i.val < 430 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨280, of_decide_eq_true rfl⟩, true)] else (if i.val < 431 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨245, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])) else (if i.val < 434 then (if i.val < 433 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] else [(⟨78, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)]) else (if i.val < 435 then [(⟨80, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨80, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 443 then (if i.val < 439 then (if i.val < 437 then [(⟨81, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else (if i.val < 438 then [(⟨82, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])) else (if i.val < 441 then (if i.val < 440 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨31, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)]) else (if i.val < 442 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 447 then (if i.val < 445 then (if i.val < 444 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 446 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)])) else (if i.val < 449 then (if i.val < 448 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 450 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)]))))))))) else (if i.val < 676 then (if i.val < 563 then (if i.val < 507 then (if i.val < 479 then (if i.val < 465 then (if i.val < 458 then (if i.val < 454 then (if i.val < 452 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] else (if i.val < 453 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)])) else (if i.val < 456 then (if i.val < 455 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)]) else (if i.val < 457 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 461 then (if i.val < 459 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨162, of_decide_eq_true rfl⟩, true)] else (if i.val < 460 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)])) else (if i.val < 463 then (if i.val < 462 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)]) else (if i.val < 464 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 472 then (if i.val < 468 then (if i.val < 466 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] else (if i.val < 467 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨283, of_decide_eq_true rfl⟩, true)])) else (if i.val < 470 then (if i.val < 469 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)]) else (if i.val < 471 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 475 then (if i.val < 473 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 474 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])) else (if i.val < 477 then (if i.val < 476 then [(⟨84, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false)] else [(⟨121, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)]) else (if i.val < 478 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else [(⟨121, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 493 then (if i.val < 486 then (if i.val < 482 then (if i.val < 480 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] else (if i.val < 481 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else [(⟨121, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true), (⟨136, of_decide_eq_true rfl⟩, true)])) else (if i.val < 484 then (if i.val < 483 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)] else [(⟨85, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)]) else (if i.val < 485 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true), (⟨8, of_decide_eq_true rfl⟩, true)] else [(⟨86, of_decide_eq_true rfl⟩, false), (⟨186, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 489 then (if i.val < 487 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false)] else (if i.val < 488 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨87, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)])) else (if i.val < 491 then (if i.val < 490 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨87, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)]) else (if i.val < 492 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨87, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 500 then (if i.val < 496 then (if i.val < 494 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true), (⟨125, of_decide_eq_true rfl⟩, true)] else (if i.val < 495 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true), (⟨51, of_decide_eq_true rfl⟩, true)] else [(⟨87, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)])) else (if i.val < 498 then (if i.val < 497 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨87, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)]) else (if i.val < 499 then [(⟨88, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨88, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 503 then (if i.val < 501 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else (if i.val < 502 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true), (⟨58, of_decide_eq_true rfl⟩, true)])) else (if i.val < 505 then (if i.val < 504 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true), (⟨153, of_decide_eq_true rfl⟩, true)]) else (if i.val < 506 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true), (⟨156, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 535 then (if i.val < 521 then (if i.val < 514 then (if i.val < 510 then (if i.val < 508 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true), (⟨43, of_decide_eq_true rfl⟩, false)] else (if i.val < 509 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)])) else (if i.val < 512 then (if i.val < 511 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)]) else (if i.val < 513 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 517 then (if i.val < 515 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true), (⟨220, of_decide_eq_true rfl⟩, false)] else (if i.val < 516 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)])) else (if i.val < 519 then (if i.val < 518 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)]) else (if i.val < 520 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨91, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 528 then (if i.val < 524 then (if i.val < 522 then [(⟨92, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else (if i.val < 523 then [(⟨92, of_decide_eq_true rfl⟩, false), (⟨290, of_decide_eq_true rfl⟩, true)] else [(⟨93, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)])) else (if i.val < 526 then (if i.val < 525 then [(⟨93, of_decide_eq_true rfl⟩, false), (⟨286, of_decide_eq_true rfl⟩, true)] else [(⟨95, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)]) else (if i.val < 527 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨95, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 531 then (if i.val < 529 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] else (if i.val < 530 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, true)] else [(⟨95, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)])) else (if i.val < 533 then (if i.val < 532 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true), (⟨51, of_decide_eq_true rfl⟩, true)] else [(⟨96, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, false)]) else (if i.val < 534 then [(⟨96, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨97, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 549 then (if i.val < 542 then (if i.val < 538 then (if i.val < 536 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else (if i.val < 537 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else [(⟨98, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)])) else (if i.val < 540 then (if i.val < 539 then [(⟨98, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else [(⟨99, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)]) else (if i.val < 541 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 545 then (if i.val < 543 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, true)] else (if i.val < 544 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)])) else (if i.val < 547 then (if i.val < 546 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)]) else (if i.val < 548 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 556 then (if i.val < 552 then (if i.val < 550 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else (if i.val < 551 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)])) else (if i.val < 554 then (if i.val < 553 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)]) else (if i.val < 555 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 559 then (if i.val < 557 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else (if i.val < 558 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨162, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)])) else (if i.val < 561 then (if i.val < 560 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, false)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)]) else (if i.val < 562 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 619 then (if i.val < 591 then (if i.val < 577 then (if i.val < 570 then (if i.val < 566 then (if i.val < 564 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, true)] else (if i.val < 565 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)])) else (if i.val < 568 then (if i.val < 567 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)]) else (if i.val < 569 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 573 then (if i.val < 571 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)] else (if i.val < 572 then [(⟨101, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else [(⟨104, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, true)])) else (if i.val < 575 then (if i.val < 574 then [(⟨104, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)] else [(⟨104, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)]) else (if i.val < 576 then [(⟨104, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨105, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 584 then (if i.val < 580 then (if i.val < 578 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else (if i.val < 579 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)])) else (if i.val < 582 then (if i.val < 581 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)]) else (if i.val < 583 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 587 then (if i.val < 585 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨290, of_decide_eq_true rfl⟩, true)] else (if i.val < 586 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)])) else (if i.val < 589 then (if i.val < 588 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]) else (if i.val < 590 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true), (⟨14, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 605 then (if i.val < 598 then (if i.val < 594 then (if i.val < 592 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else (if i.val < 593 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)])) else (if i.val < 596 then (if i.val < 595 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)]) else (if i.val < 597 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 601 then (if i.val < 599 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else (if i.val < 600 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)])) else (if i.val < 603 then (if i.val < 602 then [(⟨107, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨107, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)]) else (if i.val < 604 then [(⟨107, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨107, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 612 then (if i.val < 608 then (if i.val < 606 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)] else (if i.val < 607 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)] else [(⟨109, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)])) else (if i.val < 610 then (if i.val < 609 then [(⟨109, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else [(⟨110, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)]) else (if i.val < 611 then [(⟨110, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] else [(⟨110, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 615 then (if i.val < 613 then [(⟨110, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, true)] else (if i.val < 614 then [(⟨110, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, false), (⟨289, of_decide_eq_true rfl⟩, true)])) else (if i.val < 617 then (if i.val < 616 then [(⟨112, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else [(⟨113, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)]) else (if i.val < 618 then [(⟨114, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else [(⟨114, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 647 then (if i.val < 633 then (if i.val < 626 then (if i.val < 622 then (if i.val < 620 then [(⟨114, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else (if i.val < 621 then [(⟨114, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)] else [(⟨114, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)])) else (if i.val < 624 then (if i.val < 623 then [(⟨115, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)]) else (if i.val < 625 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨118, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 629 then (if i.val < 627 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else (if i.val < 628 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)] else [(⟨118, of_decide_eq_true rfl⟩, false), (⟨290, of_decide_eq_true rfl⟩, true)])) else (if i.val < 631 then (if i.val < 630 then [(⟨118, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨255, of_decide_eq_true rfl⟩, true)] else [(⟨118, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true), (⟨135, of_decide_eq_true rfl⟩, true)]) else (if i.val < 632 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)] else [(⟨120, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 640 then (if i.val < 636 then (if i.val < 634 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else (if i.val < 635 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨122, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)])) else (if i.val < 638 then (if i.val < 637 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨122, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)]) else (if i.val < 639 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, true)] else [(⟨123, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 643 then (if i.val < 641 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else (if i.val < 642 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else [(⟨123, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)])) else (if i.val < 645 then (if i.val < 644 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else [(⟨123, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)]) else (if i.val < 646 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] else [(⟨124, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false)]))))) else (if i.val < 661 then (if i.val < 654 then (if i.val < 650 then (if i.val < 648 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else (if i.val < 649 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨126, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)])) else (if i.val < 652 then (if i.val < 651 then [(⟨127, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else [(⟨127, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)]) else (if i.val < 653 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 657 then (if i.val < 655 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else (if i.val < 656 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)])) else (if i.val < 659 then (if i.val < 658 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false)]) else (if i.val < 660 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true), (⟨255, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 668 then (if i.val < 664 then (if i.val < 662 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else (if i.val < 663 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)])) else (if i.val < 666 then (if i.val < 665 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)]) else (if i.val < 667 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨281, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)] else [(⟨130, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 672 then (if i.val < 670 then (if i.val < 669 then [(⟨130, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)] else [(⟨130, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)]) else (if i.val < 671 then [(⟨130, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨130, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)])) else (if i.val < 674 then (if i.val < 673 then [(⟨131, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)] else [(⟨132, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)]) else (if i.val < 675 then [(⟨132, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨132, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 789 then (if i.val < 732 then (if i.val < 704 then (if i.val < 690 then (if i.val < 683 then (if i.val < 679 then (if i.val < 677 then [(⟨132, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else (if i.val < 678 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, true)])) else (if i.val < 681 then (if i.val < 680 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true), (⟨156, of_decide_eq_true rfl⟩, true)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true), (⟨156, of_decide_eq_true rfl⟩, true)]) else (if i.val < 682 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 686 then (if i.val < 684 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)] else (if i.val < 685 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 688 then (if i.val < 687 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)]) else (if i.val < 689 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 697 then (if i.val < 693 then (if i.val < 691 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true), (⟨188, of_decide_eq_true rfl⟩, true)] else (if i.val < 692 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 695 then (if i.val < 694 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨279, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 696 then [(⟨279, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, false), (⟨304, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 700 then (if i.val < 698 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else (if i.val < 699 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)])) else (if i.val < 702 then (if i.val < 701 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)]) else (if i.val < 703 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 718 then (if i.val < 711 then (if i.val < 707 then (if i.val < 705 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] else (if i.val < 706 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)])) else (if i.val < 709 then (if i.val < 708 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true), (⟨117, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, false)]) else (if i.val < 710 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 714 then (if i.val < 712 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] else (if i.val < 713 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)])) else (if i.val < 716 then (if i.val < 715 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨136, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)]) else (if i.val < 717 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨136, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 725 then (if i.val < 721 then (if i.val < 719 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else (if i.val < 720 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else [(⟨136, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)])) else (if i.val < 723 then (if i.val < 722 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)] else [(⟨136, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)]) else (if i.val < 724 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] else [(⟨136, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 728 then (if i.val < 726 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] else (if i.val < 727 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] else [(⟨136, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)])) else (if i.val < 730 then (if i.val < 729 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)] else [(⟨136, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, true)]) else (if i.val < 731 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨136, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 760 then (if i.val < 746 then (if i.val < 739 then (if i.val < 735 then (if i.val < 733 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)] else (if i.val < 734 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨117, of_decide_eq_true rfl⟩, false)] else [(⟨136, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)])) else (if i.val < 737 then (if i.val < 736 then [(⟨136, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨101, of_decide_eq_true rfl⟩, true), (⟨18, of_decide_eq_true rfl⟩, true)]) else (if i.val < 738 then [(⟨124, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, true)] else [(⟨232, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 742 then (if i.val < 740 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false)] else (if i.val < 741 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] else [(⟨139, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)])) else (if i.val < 744 then (if i.val < 743 then [(⟨139, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)] else [(⟨139, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)]) else (if i.val < 745 then [(⟨140, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)] else [(⟨140, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 753 then (if i.val < 749 then (if i.val < 747 then [(⟨140, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else (if i.val < 748 then [(⟨141, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else [(⟨142, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)])) else (if i.val < 751 then (if i.val < 750 then [(⟨142, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨143, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 752 then [(⟨143, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)] else [(⟨143, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 756 then (if i.val < 754 then [(⟨143, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)] else (if i.val < 755 then [(⟨144, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, true)] else [(⟨145, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)])) else (if i.val < 758 then (if i.val < 757 then [(⟨145, of_decide_eq_true rfl⟩, false), (⟨291, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)] else [(⟨146, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)]) else (if i.val < 759 then [(⟨147, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨147, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 774 then (if i.val < 767 then (if i.val < 763 then (if i.val < 761 then [(⟨147, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, true)] else (if i.val < 762 then [(⟨147, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨147, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)])) else (if i.val < 765 then (if i.val < 764 then [(⟨147, of_decide_eq_true rfl⟩, false), (⟨291, of_decide_eq_true rfl⟩, true)] else [(⟨148, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)]) else (if i.val < 766 then [(⟨150, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, true)] else [(⟨155, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨58, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 770 then (if i.val < 768 then [(⟨155, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, true)] else (if i.val < 769 then [(⟨155, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨220, of_decide_eq_true rfl⟩, false)] else [(⟨149, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)])) else (if i.val < 772 then (if i.val < 771 then [(⟨149, of_decide_eq_true rfl⟩, false), (⟨228, of_decide_eq_true rfl⟩, true)] else [(⟨151, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)]) else (if i.val < 773 then [(⟨152, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨152, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 781 then (if i.val < 777 then (if i.val < 775 then [(⟨152, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] else (if i.val < 776 then [(⟨152, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] else [(⟨152, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)])) else (if i.val < 779 then (if i.val < 778 then [(⟨152, of_decide_eq_true rfl⟩, false), (⟨295, of_decide_eq_true rfl⟩, true)] else [(⟨181, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)]) else (if i.val < 780 then [(⟨152, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨152, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 785 then (if i.val < 783 then (if i.val < 782 then [(⟨152, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] else [(⟨153, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)]) else (if i.val < 784 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨153, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)])) else (if i.val < 787 then (if i.val < 786 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨153, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)]) else (if i.val < 788 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] else [(⟨153, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 845 then (if i.val < 817 then (if i.val < 803 then (if i.val < 796 then (if i.val < 792 then (if i.val < 790 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else (if i.val < 791 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨153, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)])) else (if i.val < 794 then (if i.val < 793 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, true)] else [(⟨153, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)]) else (if i.val < 795 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨153, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 799 then (if i.val < 797 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] else (if i.val < 798 then [(⟨203, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨153, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)])) else (if i.val < 801 then (if i.val < 800 then [(⟨154, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] else [(⟨154, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 802 then [(⟨154, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨154, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 810 then (if i.val < 806 then (if i.val < 804 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else (if i.val < 805 then [(⟨155, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)] else [(⟨155, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)])) else (if i.val < 808 then (if i.val < 807 then [(⟨155, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨155, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)]) else (if i.val < 809 then [(⟨155, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 813 then (if i.val < 811 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else (if i.val < 812 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)])) else (if i.val < 815 then (if i.val < 814 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨193, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 816 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 831 then (if i.val < 824 then (if i.val < 820 then (if i.val < 818 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] else (if i.val < 819 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)])) else (if i.val < 822 then (if i.val < 821 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨157, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)]) else (if i.val < 823 then [(⟨157, of_decide_eq_true rfl⟩, false), (⟨173, of_decide_eq_true rfl⟩, true)] else [(⟨157, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 827 then (if i.val < 825 then [(⟨158, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)] else (if i.val < 826 then [(⟨158, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨158, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, true)])) else (if i.val < 829 then (if i.val < 828 then [(⟨158, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else [(⟨159, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)]) else (if i.val < 830 then [(⟨159, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else [(⟨160, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 838 then (if i.val < 834 then (if i.val < 832 then [(⟨161, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)] else (if i.val < 833 then [(⟨162, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨162, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, true)])) else (if i.val < 836 then (if i.val < 835 then [(⟨162, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)] else [(⟨162, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)]) else (if i.val < 837 then [(⟨163, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)] else [(⟨164, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 841 then (if i.val < 839 then [(⟨164, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else (if i.val < 840 then [(⟨165, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨165, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true)])) else (if i.val < 843 then (if i.val < 842 then [(⟨165, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, true)] else [(⟨166, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, true)]) else (if i.val < 844 then [(⟨166, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, true)] else [(⟨167, of_decide_eq_true rfl⟩, false), (⟨161, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 873 then (if i.val < 859 then (if i.val < 852 then (if i.val < 848 then (if i.val < 846 then [(⟨167, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)] else (if i.val < 847 then [(⟨168, of_decide_eq_true rfl⟩, false), (⟨167, of_decide_eq_true rfl⟩, true)] else [(⟨169, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true)])) else (if i.val < 850 then (if i.val < 849 then [(⟨170, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] else [(⟨170, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, true)]) else (if i.val < 851 then [(⟨171, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨171, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 855 then (if i.val < 853 then [(⟨171, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)] else (if i.val < 854 then [(⟨172, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)] else [(⟨172, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])) else (if i.val < 857 then (if i.val < 856 then [(⟨173, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] else [(⟨173, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, true)]) else (if i.val < 858 then [(⟨174, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, true)] else [(⟨175, of_decide_eq_true rfl⟩, false), (⟨174, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 866 then (if i.val < 862 then (if i.val < 860 then [(⟨175, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, true)] else (if i.val < 861 then [(⟨176, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)] else [(⟨176, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)])) else (if i.val < 864 then (if i.val < 863 then [(⟨177, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, true)] else [(⟨177, of_decide_eq_true rfl⟩, false), (⟨253, of_decide_eq_true rfl⟩, true)]) else (if i.val < 865 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else [(⟨178, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 869 then (if i.val < 867 then [(⟨180, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else (if i.val < 868 then [(⟨180, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else [(⟨180, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)])) else (if i.val < 871 then (if i.val < 870 then [(⟨180, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else [(⟨181, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)]) else (if i.val < 872 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨181, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 887 then (if i.val < 880 then (if i.val < 876 then (if i.val < 874 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)] else (if i.val < 875 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, true)] else [(⟨181, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)])) else (if i.val < 878 then (if i.val < 877 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else [(⟨181, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true)]) else (if i.val < 879 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)] else [(⟨181, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 883 then (if i.val < 881 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)] else (if i.val < 882 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨181, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])) else (if i.val < 885 then (if i.val < 884 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨182, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)]) else (if i.val < 886 then [(⟨182, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else [(⟨183, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 894 then (if i.val < 890 then (if i.val < 888 then [(⟨183, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)] else (if i.val < 889 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)])) else (if i.val < 892 then (if i.val < 891 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 893 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 898 then (if i.val < 896 then (if i.val < 895 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)]) else (if i.val < 897 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)])) else (if i.val < 900 then (if i.val < 899 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]) else (if i.val < 901 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)])))))))))) else (if i.val < 1353 then (if i.val < 1127 then (if i.val < 1014 then (if i.val < 958 then (if i.val < 930 then (if i.val < 916 then (if i.val < 909 then (if i.val < 905 then (if i.val < 903 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] else (if i.val < 904 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])) else (if i.val < 907 then (if i.val < 906 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨268, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)]) else (if i.val < 908 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 912 then (if i.val < 910 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else (if i.val < 911 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])) else (if i.val < 914 then (if i.val < 913 then [(⟨185, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)]) else (if i.val < 915 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 923 then (if i.val < 919 then (if i.val < 917 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)] else (if i.val < 918 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)] else [(⟨278, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨304, of_decide_eq_true rfl⟩, false)])) else (if i.val < 921 then (if i.val < 920 then [(⟨286, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, true), (⟨245, of_decide_eq_true rfl⟩, true)] else [(⟨296, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨304, of_decide_eq_true rfl⟩, false)]) else (if i.val < 922 then [(⟨224, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else [(⟨187, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 926 then (if i.val < 924 then [(⟨187, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else (if i.val < 925 then [(⟨187, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] else [(⟨187, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨294, of_decide_eq_true rfl⟩, true)])) else (if i.val < 928 then (if i.val < 927 then [(⟨187, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else [(⟨186, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)]) else (if i.val < 929 then [(⟨186, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨186, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true), (⟨86, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 944 then (if i.val < 937 then (if i.val < 933 then (if i.val < 931 then [(⟨187, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] else (if i.val < 932 then [(⟨187, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, true)] else [(⟨187, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)])) else (if i.val < 935 then (if i.val < 934 then [(⟨187, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else [(⟨187, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)]) else (if i.val < 936 then [(⟨187, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)] else [(⟨187, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, false), (⟨236, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 940 then (if i.val < 938 then [(⟨187, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)] else (if i.val < 939 then [(⟨187, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨187, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, true)])) else (if i.val < 942 then (if i.val < 941 then [(⟨187, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] else [(⟨121, of_decide_eq_true rfl⟩, true), (⟨84, of_decide_eq_true rfl⟩, true)]) else (if i.val < 943 then [(⟨125, of_decide_eq_true rfl⟩, true), (⟨10, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true), (⟨235, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 951 then (if i.val < 947 then (if i.val < 945 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true), (⟨153, of_decide_eq_true rfl⟩, true)] else (if i.val < 946 then [(⟨232, of_decide_eq_true rfl⟩, true), (⟨58, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, true), (⟨185, of_decide_eq_true rfl⟩, true)])) else (if i.val < 949 then (if i.val < 948 then [(⟨269, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 950 then [(⟨269, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨156, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨156, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 954 then (if i.val < 952 then [(⟨269, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨201, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else (if i.val < 953 then [(⟨269, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨201, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨232, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)])) else (if i.val < 956 then (if i.val < 955 then [(⟨189, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else [(⟨191, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)]) else (if i.val < 957 then [(⟨192, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)] else [(⟨193, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 986 then (if i.val < 972 then (if i.val < 965 then (if i.val < 961 then (if i.val < 959 then [(⟨194, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)] else (if i.val < 960 then [(⟨194, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨194, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)])) else (if i.val < 963 then (if i.val < 962 then [(⟨194, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨194, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)]) else (if i.val < 964 then [(⟨302, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)] else [(⟨195, of_decide_eq_true rfl⟩, false), (⟨193, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 968 then (if i.val < 966 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] else (if i.val < 967 then [(⟨196, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else [(⟨196, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)])) else (if i.val < 970 then (if i.val < 969 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else [(⟨197, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 971 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨197, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 979 then (if i.val < 975 then (if i.val < 973 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)] else (if i.val < 974 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨197, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)])) else (if i.val < 977 then (if i.val < 976 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] else [(⟨197, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)]) else (if i.val < 978 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨197, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 982 then (if i.val < 980 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else (if i.val < 981 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨198, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)])) else (if i.val < 984 then (if i.val < 983 then [(⟨199, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] else [(⟨199, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]) else (if i.val < 985 then [(⟨199, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨199, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1000 then (if i.val < 993 then (if i.val < 989 then (if i.val < 987 then [(⟨199, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)] else (if i.val < 988 then [(⟨199, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)] else [(⟨199, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)])) else (if i.val < 991 then (if i.val < 990 then [(⟨199, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] else [(⟨199, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]) else (if i.val < 992 then [(⟨199, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] else [(⟨199, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 996 then (if i.val < 994 then [(⟨199, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, true)] else (if i.val < 995 then [(⟨200, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨200, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true)])) else (if i.val < 998 then (if i.val < 997 then [(⟨201, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)] else [(⟨201, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)]) else (if i.val < 999 then [(⟨201, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨201, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1007 then (if i.val < 1003 then (if i.val < 1001 then [(⟨201, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] else (if i.val < 1002 then [(⟨201, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else [(⟨201, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true), (⟨282, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1005 then (if i.val < 1004 then [(⟨201, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true), (⟨282, of_decide_eq_true rfl⟩, true)] else [(⟨203, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1006 then [(⟨203, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else [(⟨203, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1010 then (if i.val < 1008 then [(⟨203, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)] else (if i.val < 1009 then [(⟨203, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)] else [(⟨203, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1012 then (if i.val < 1011 then [(⟨202, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else [(⟨202, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1013 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 1070 then (if i.val < 1042 then (if i.val < 1028 then (if i.val < 1021 then (if i.val < 1017 then (if i.val < 1015 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)] else (if i.val < 1016 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1019 then (if i.val < 1018 then [(⟨204, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨204, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1020 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨107, of_decide_eq_true rfl⟩, false)] else [(⟨205, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1024 then (if i.val < 1022 then [(⟨205, of_decide_eq_true rfl⟩, false), (⟨290, of_decide_eq_true rfl⟩, true)] else (if i.val < 1023 then [(⟨205, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1026 then (if i.val < 1025 then [(⟨207, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else [(⟨207, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1027 then [(⟨207, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] else [(⟨207, of_decide_eq_true rfl⟩, false), (⟨205, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1035 then (if i.val < 1031 then (if i.val < 1029 then [(⟨207, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)] else (if i.val < 1030 then [(⟨207, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨208, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1033 then (if i.val < 1032 then [(⟨210, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] else [(⟨211, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)]) else (if i.val < 1034 then [(⟨211, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else [(⟨212, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1038 then (if i.val < 1036 then [(⟨213, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)] else (if i.val < 1037 then [(⟨213, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨214, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1040 then (if i.val < 1039 then [(⟨214, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else [(⟨214, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1041 then [(⟨215, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨215, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false)]))))) else (if i.val < 1056 then (if i.val < 1049 then (if i.val < 1045 then (if i.val < 1043 then [(⟨215, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true)] else (if i.val < 1044 then [(⟨216, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)] else [(⟨216, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1047 then (if i.val < 1046 then [(⟨216, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else [(⟨217, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1048 then [(⟨217, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)] else [(⟨217, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1052 then (if i.val < 1050 then [(⟨217, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else (if i.val < 1051 then [(⟨218, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, true)] else [(⟨218, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1054 then (if i.val < 1053 then [(⟨218, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, true)] else [(⟨218, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1055 then [(⟨218, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨218, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1063 then (if i.val < 1059 then (if i.val < 1057 then [(⟨218, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨244, of_decide_eq_true rfl⟩, true)] else (if i.val < 1058 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1061 then (if i.val < 1060 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨213, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1062 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1066 then (if i.val < 1064 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] else (if i.val < 1065 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1068 then (if i.val < 1067 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1069 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1098 then (if i.val < 1084 then (if i.val < 1077 then (if i.val < 1073 then (if i.val < 1071 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 1072 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1075 then (if i.val < 1074 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1076 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1080 then (if i.val < 1078 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else (if i.val < 1079 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1082 then (if i.val < 1081 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1083 then [(⟨220, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] else [(⟨220, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1091 then (if i.val < 1087 then (if i.val < 1085 then [(⟨220, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 1086 then [(⟨220, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] else [(⟨220, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, false)])) else (if i.val < 1089 then (if i.val < 1088 then [(⟨220, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨221, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1090 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1094 then (if i.val < 1092 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else (if i.val < 1093 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1096 then (if i.val < 1095 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1097 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨53, of_decide_eq_true rfl⟩, false)]))))) else (if i.val < 1112 then (if i.val < 1105 then (if i.val < 1101 then (if i.val < 1099 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨121, of_decide_eq_true rfl⟩, false)] else (if i.val < 1100 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨107, of_decide_eq_true rfl⟩, false)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, false)])) else (if i.val < 1103 then (if i.val < 1102 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨188, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨265, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1104 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1108 then (if i.val < 1106 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 1107 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨225, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1110 then (if i.val < 1109 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1111 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1119 then (if i.val < 1115 then (if i.val < 1113 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)] else (if i.val < 1114 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1117 then (if i.val < 1116 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨225, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1118 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)] else [(⟨225, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1123 then (if i.val < 1121 then (if i.val < 1120 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨225, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1122 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨225, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1125 then (if i.val < 1124 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else [(⟨225, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1126 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else [(⟨225, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 1240 then (if i.val < 1183 then (if i.val < 1155 then (if i.val < 1141 then (if i.val < 1134 then (if i.val < 1130 then (if i.val < 1128 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else (if i.val < 1129 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨225, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1132 then (if i.val < 1131 then [(⟨225, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true), (⟨31, of_decide_eq_true rfl⟩, true)] else [(⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1133 then [(⟨226, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else [(⟨226, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨135, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 1137 then (if i.val < 1135 then [(⟨229, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else (if i.val < 1136 then [(⟨229, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)] else [(⟨232, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1139 then (if i.val < 1138 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨232, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1140 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨231, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1148 then (if i.val < 1144 then (if i.val < 1142 then [(⟨231, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)] else (if i.val < 1143 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] else [(⟨232, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1146 then (if i.val < 1145 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨232, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1147 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false)] else [(⟨232, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1151 then (if i.val < 1149 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false)] else (if i.val < 1150 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨232, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1153 then (if i.val < 1152 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false)] else [(⟨232, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1154 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨232, of_decide_eq_true rfl⟩, false), (⟨189, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1169 then (if i.val < 1162 then (if i.val < 1158 then (if i.val < 1156 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else (if i.val < 1157 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨232, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1160 then (if i.val < 1159 then [(⟨233, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] else [(⟨233, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1161 then [(⟨233, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)] else [(⟨233, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1165 then (if i.val < 1163 then [(⟨233, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true), (⟨7, of_decide_eq_true rfl⟩, true)] else (if i.val < 1164 then [(⟨233, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨233, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1167 then (if i.val < 1166 then [(⟨233, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] else [(⟨234, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1168 then [(⟨234, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true), (⟨125, of_decide_eq_true rfl⟩, true)] else [(⟨235, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1176 then (if i.val < 1172 then (if i.val < 1170 then [(⟨235, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, false)] else (if i.val < 1171 then [(⟨235, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] else [(⟨235, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1174 then (if i.val < 1173 then [(⟨235, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨236, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1175 then [(⟨210, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨210, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1179 then (if i.val < 1177 then [(⟨210, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 1178 then [(⟨237, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] else [(⟨237, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1181 then (if i.val < 1180 then [(⟨237, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)] else [(⟨237, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, false)]) else (if i.val < 1182 then [(⟨237, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else [(⟨237, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1211 then (if i.val < 1197 then (if i.val < 1190 then (if i.val < 1186 then (if i.val < 1184 then [(⟨237, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else (if i.val < 1185 then [(⟨237, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false)])) else (if i.val < 1188 then (if i.val < 1187 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false)]) else (if i.val < 1189 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1193 then (if i.val < 1191 then [(⟨237, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)] else (if i.val < 1192 then [(⟨237, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨237, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1195 then (if i.val < 1194 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨239, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1196 then [(⟨239, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)] else [(⟨240, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1204 then (if i.val < 1200 then (if i.val < 1198 then [(⟨240, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)] else (if i.val < 1199 then [(⟨241, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)] else [(⟨241, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1202 then (if i.val < 1201 then [(⟨242, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else [(⟨243, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1203 then [(⟨244, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)] else [(⟨244, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1207 then (if i.val < 1205 then [(⟨245, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else (if i.val < 1206 then [(⟨245, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨245, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1209 then (if i.val < 1208 then [(⟨245, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)] else [(⟨245, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false)]) else (if i.val < 1210 then [(⟨245, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] else [(⟨245, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1225 then (if i.val < 1218 then (if i.val < 1214 then (if i.val < 1212 then [(⟨245, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, true)] else (if i.val < 1213 then [(⟨245, of_decide_eq_true rfl⟩, false), (⟨286, of_decide_eq_true rfl⟩, true)] else [(⟨245, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1216 then (if i.val < 1215 then [(⟨259, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨259, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1217 then [(⟨259, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true), (⟨201, of_decide_eq_true rfl⟩, true)] else [(⟨259, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1221 then (if i.val < 1219 then [(⟨246, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else (if i.val < 1220 then [(⟨246, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨246, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)])) else (if i.val < 1223 then (if i.val < 1222 then [(⟨246, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)] else [(⟨246, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1224 then [(⟨246, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)] else [(⟨246, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1232 then (if i.val < 1228 then (if i.val < 1226 then [(⟨247, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else (if i.val < 1227 then [(⟨247, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨247, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1230 then (if i.val < 1229 then [(⟨247, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else [(⟨248, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1231 then [(⟨248, of_decide_eq_true rfl⟩, false), (⟨247, of_decide_eq_true rfl⟩, true)] else [(⟨248, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1236 then (if i.val < 1234 then (if i.val < 1233 then [(⟨248, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)] else [(⟨249, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1235 then [(⟨249, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨249, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1238 then (if i.val < 1237 then [(⟨250, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else [(⟨251, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1239 then [(⟨251, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, true)] else [(⟨252, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 1296 then (if i.val < 1268 then (if i.val < 1254 then (if i.val < 1247 then (if i.val < 1243 then (if i.val < 1241 then [(⟨253, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, true)] else (if i.val < 1242 then [(⟨253, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, true)] else [(⟨254, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1245 then (if i.val < 1244 then [(⟨254, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else [(⟨254, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true), (⟨279, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1246 then [(⟨254, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true), (⟨278, of_decide_eq_true rfl⟩, true)] else [(⟨254, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1250 then (if i.val < 1248 then [(⟨254, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 1249 then [(⟨255, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨256, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1252 then (if i.val < 1251 then [(⟨257, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] else [(⟨257, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1253 then [(⟨257, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨257, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1261 then (if i.val < 1257 then (if i.val < 1255 then [(⟨257, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else (if i.val < 1256 then [(⟨257, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, true)] else [(⟨258, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1259 then (if i.val < 1258 then [(⟨259, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨259, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1260 then [(⟨260, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1264 then (if i.val < 1262 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else (if i.val < 1263 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1266 then (if i.val < 1265 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)] else [(⟨263, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1267 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)] else [(⟨264, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1282 then (if i.val < 1275 then (if i.val < 1271 then (if i.val < 1269 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else (if i.val < 1270 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1273 then (if i.val < 1272 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1274 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1278 then (if i.val < 1276 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else (if i.val < 1277 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1280 then (if i.val < 1279 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1281 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1289 then (if i.val < 1285 then (if i.val < 1283 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 1284 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1287 then (if i.val < 1286 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1288 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1292 then (if i.val < 1290 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] else (if i.val < 1291 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1294 then (if i.val < 1293 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1295 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1324 then (if i.val < 1310 then (if i.val < 1303 then (if i.val < 1299 then (if i.val < 1297 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨94, of_decide_eq_true rfl⟩, true)] else (if i.val < 1298 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1301 then (if i.val < 1300 then [(⟨266, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else [(⟨266, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1302 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨267, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1306 then (if i.val < 1304 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else (if i.val < 1305 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨268, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1308 then (if i.val < 1307 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else [(⟨268, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1309 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨268, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1317 then (if i.val < 1313 then (if i.val < 1311 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else (if i.val < 1312 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨268, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1315 then (if i.val < 1314 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else [(⟨268, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨289, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1316 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1320 then (if i.val < 1318 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] else (if i.val < 1319 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1322 then (if i.val < 1321 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1323 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1338 then (if i.val < 1331 then (if i.val < 1327 then (if i.val < 1325 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)] else (if i.val < 1326 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1329 then (if i.val < 1328 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, false)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1330 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1334 then (if i.val < 1332 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else (if i.val < 1333 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, false), (⟨226, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1336 then (if i.val < 1335 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1337 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, true)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1345 then (if i.val < 1341 then (if i.val < 1339 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] else (if i.val < 1340 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨213, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1343 then (if i.val < 1342 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨226, of_decide_eq_true rfl⟩, true)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1344 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1349 then (if i.val < 1347 then (if i.val < 1346 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1348 then [(⟨270, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)] else [(⟨272, of_decide_eq_true rfl⟩, false), (⟨167, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1351 then (if i.val < 1350 then [(⟨272, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨272, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1352 then [(⟨271, of_decide_eq_true rfl⟩, false), (⟨166, of_decide_eq_true rfl⟩, true)] else [(⟨271, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)]))))))))) else (if i.val < 1578 then (if i.val < 1465 then (if i.val < 1409 then (if i.val < 1381 then (if i.val < 1367 then (if i.val < 1360 then (if i.val < 1356 then (if i.val < 1354 then [(⟨271, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else (if i.val < 1355 then [(⟨273, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨277, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1358 then (if i.val < 1357 then [(⟨277, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else [(⟨277, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1359 then [(⟨277, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)] else [(⟨277, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1363 then (if i.val < 1361 then [(⟨277, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else (if i.val < 1362 then [(⟨277, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] else [(⟨278, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1365 then (if i.val < 1364 then [(⟨278, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else [(⟨278, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1366 then [(⟨278, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else [(⟨278, of_decide_eq_true rfl⟩, false), (⟨228, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1374 then (if i.val < 1370 then (if i.val < 1368 then [(⟨278, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else (if i.val < 1369 then [(⟨278, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨278, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1372 then (if i.val < 1371 then [(⟨278, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, true)] else [(⟨278, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1373 then [(⟨278, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨279, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1377 then (if i.val < 1375 then [(⟨279, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] else (if i.val < 1376 then [(⟨279, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨279, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1379 then (if i.val < 1378 then [(⟨279, of_decide_eq_true rfl⟩, false), (⟨289, of_decide_eq_true rfl⟩, true)] else [(⟨281, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1380 then [(⟨281, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨282, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨47, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1395 then (if i.val < 1388 then (if i.val < 1384 then (if i.val < 1382 then [(⟨282, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 1383 then [(⟨282, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else [(⟨282, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1386 then (if i.val < 1385 then [(⟨282, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else [(⟨282, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1387 then [(⟨282, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨282, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1391 then (if i.val < 1389 then [(⟨282, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)] else (if i.val < 1390 then [(⟨282, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)] else [(⟨282, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1393 then (if i.val < 1392 then [(⟨282, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else [(⟨282, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1394 then [(⟨282, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨282, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1402 then (if i.val < 1398 then (if i.val < 1396 then [(⟨283, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else (if i.val < 1397 then [(⟨283, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] else [(⟨284, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1400 then (if i.val < 1399 then [(⟨284, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, true)] else [(⟨285, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1401 then [(⟨285, of_decide_eq_true rfl⟩, false), (⟨264, of_decide_eq_true rfl⟩, true)] else [(⟨286, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1405 then (if i.val < 1403 then [(⟨287, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else (if i.val < 1404 then [(⟨288, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨288, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1407 then (if i.val < 1406 then [(⟨288, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨288, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1408 then [(⟨288, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨288, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true), (⟨83, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1437 then (if i.val < 1423 then (if i.val < 1416 then (if i.val < 1412 then (if i.val < 1410 then [(⟨289, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else (if i.val < 1411 then [(⟨290, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)] else [(⟨290, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1414 then (if i.val < 1413 then [(⟨290, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨291, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1415 then [(⟨293, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)] else [(⟨294, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1419 then (if i.val < 1417 then [(⟨295, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] else (if i.val < 1418 then [(⟨295, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨296, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1421 then (if i.val < 1420 then [(⟨296, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨296, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1422 then [(⟨296, of_decide_eq_true rfl⟩, false), (⟨213, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)] else [(⟨296, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1430 then (if i.val < 1426 then (if i.val < 1424 then [(⟨296, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else (if i.val < 1425 then [(⟨296, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else [(⟨296, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1428 then (if i.val < 1427 then [(⟨296, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)] else [(⟨296, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1429 then [(⟨297, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, true)] else [(⟨297, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1433 then (if i.val < 1431 then [(⟨298, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, true)] else (if i.val < 1432 then [(⟨298, of_decide_eq_true rfl⟩, false), (⟨228, of_decide_eq_true rfl⟩, true)] else [(⟨268, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1435 then (if i.val < 1434 then [(⟨300, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨300, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1436 then [(⟨301, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨268, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1451 then (if i.val < 1444 then (if i.val < 1440 then (if i.val < 1438 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else (if i.val < 1439 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)] else [(⟨302, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1442 then (if i.val < 1441 then [(⟨302, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨302, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1443 then [(⟨302, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨152, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1447 then (if i.val < 1445 then [(⟨302, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, true)] else (if i.val < 1446 then [(⟨302, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1449 then (if i.val < 1448 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1450 then [(⟨302, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else [(⟨302, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1458 then (if i.val < 1454 then (if i.val < 1452 then [(⟨302, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)] else (if i.val < 1453 then [(⟨302, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨303, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1456 then (if i.val < 1455 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1457 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1461 then (if i.val < 1459 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, true)] else (if i.val < 1460 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false)])) else (if i.val < 1463 then (if i.val < 1462 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1464 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 1521 then (if i.val < 1493 then (if i.val < 1479 then (if i.val < 1472 then (if i.val < 1468 then (if i.val < 1466 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)] else (if i.val < 1467 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1470 then (if i.val < 1469 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1471 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, false)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 1475 then (if i.val < 1473 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else (if i.val < 1474 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1477 then (if i.val < 1476 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1478 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1486 then (if i.val < 1482 then (if i.val < 1480 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, false)] else (if i.val < 1481 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1484 then (if i.val < 1483 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨31, of_decide_eq_true rfl⟩, false)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1485 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1489 then (if i.val < 1487 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)] else (if i.val < 1488 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1491 then (if i.val < 1490 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1492 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1507 then (if i.val < 1500 then (if i.val < 1496 then (if i.val < 1494 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else (if i.val < 1495 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1498 then (if i.val < 1497 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1499 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1503 then (if i.val < 1501 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else (if i.val < 1502 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, false)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1505 then (if i.val < 1504 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1506 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1514 then (if i.val < 1510 then (if i.val < 1508 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else (if i.val < 1509 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1512 then (if i.val < 1511 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1513 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1517 then (if i.val < 1515 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)] else (if i.val < 1516 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1519 then (if i.val < 1518 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1520 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1549 then (if i.val < 1535 then (if i.val < 1528 then (if i.val < 1524 then (if i.val < 1522 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, false)] else (if i.val < 1523 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1526 then (if i.val < 1525 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false)]) else (if i.val < 1527 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1531 then (if i.val < 1529 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)] else (if i.val < 1530 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1533 then (if i.val < 1532 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1534 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 1542 then (if i.val < 1538 then (if i.val < 1536 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else (if i.val < 1537 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1540 then (if i.val < 1539 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1541 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1545 then (if i.val < 1543 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else (if i.val < 1544 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1547 then (if i.val < 1546 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1548 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1563 then (if i.val < 1556 then (if i.val < 1552 then (if i.val < 1550 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else (if i.val < 1551 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1554 then (if i.val < 1553 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1555 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1559 then (if i.val < 1557 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] else (if i.val < 1558 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1561 then (if i.val < 1560 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1562 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1570 then (if i.val < 1566 then (if i.val < 1564 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false)] else (if i.val < 1565 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, false)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1568 then (if i.val < 1567 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1569 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1574 then (if i.val < 1572 then (if i.val < 1571 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1573 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1576 then (if i.val < 1575 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1577 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 1691 then (if i.val < 1634 then (if i.val < 1606 then (if i.val < 1592 then (if i.val < 1585 then (if i.val < 1581 then (if i.val < 1579 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)] else (if i.val < 1580 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1583 then (if i.val < 1582 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1584 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1588 then (if i.val < 1586 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] else (if i.val < 1587 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1590 then (if i.val < 1589 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨155, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1591 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1599 then (if i.val < 1595 then (if i.val < 1593 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨162, of_decide_eq_true rfl⟩, true)] else (if i.val < 1594 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1597 then (if i.val < 1596 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1598 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1602 then (if i.val < 1600 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, true)] else (if i.val < 1601 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1604 then (if i.val < 1603 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1605 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1620 then (if i.val < 1613 then (if i.val < 1609 then (if i.val < 1607 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, true)] else (if i.val < 1608 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false)])) else (if i.val < 1611 then (if i.val < 1610 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨186, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1612 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨189, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨193, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1616 then (if i.val < 1614 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, true)] else (if i.val < 1615 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1618 then (if i.val < 1617 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1619 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1627 then (if i.val < 1623 then (if i.val < 1621 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨202, of_decide_eq_true rfl⟩, true)] else (if i.val < 1622 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1625 then (if i.val < 1624 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨205, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1626 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1630 then (if i.val < 1628 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)] else (if i.val < 1629 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1632 then (if i.val < 1631 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨213, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1633 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1662 then (if i.val < 1648 then (if i.val < 1641 then (if i.val < 1637 then (if i.val < 1635 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)] else (if i.val < 1636 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1639 then (if i.val < 1638 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1640 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1644 then (if i.val < 1642 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨226, of_decide_eq_true rfl⟩, true)] else (if i.val < 1643 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨228, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1646 then (if i.val < 1645 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1647 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1655 then (if i.val < 1651 then (if i.val < 1649 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] else (if i.val < 1650 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨236, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1653 then (if i.val < 1652 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1654 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1658 then (if i.val < 1656 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)] else (if i.val < 1657 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1660 then (if i.val < 1659 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨244, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1661 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨247, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨248, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1676 then (if i.val < 1669 then (if i.val < 1665 then (if i.val < 1663 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨249, of_decide_eq_true rfl⟩, true)] else (if i.val < 1664 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨253, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1667 then (if i.val < 1666 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1668 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1672 then (if i.val < 1670 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)] else (if i.val < 1671 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1674 then (if i.val < 1673 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1675 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨264, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1683 then (if i.val < 1679 then (if i.val < 1677 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)] else (if i.val < 1678 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1681 then (if i.val < 1680 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1682 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1687 then (if i.val < 1685 then (if i.val < 1684 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1686 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1689 then (if i.val < 1688 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1690 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨281, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 1747 then (if i.val < 1719 then (if i.val < 1705 then (if i.val < 1698 then (if i.val < 1694 then (if i.val < 1692 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨283, of_decide_eq_true rfl⟩, true)] else (if i.val < 1693 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1696 then (if i.val < 1695 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨286, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1697 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨289, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1701 then (if i.val < 1699 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨290, of_decide_eq_true rfl⟩, true)] else (if i.val < 1700 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨291, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1703 then (if i.val < 1702 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨294, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨295, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1704 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1712 then (if i.val < 1708 then (if i.val < 1706 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] else (if i.val < 1707 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1710 then (if i.val < 1709 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨303, of_decide_eq_true rfl⟩, true)] else [(⟨106, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1711 then [(⟨225, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)] else [(⟨232, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1715 then (if i.val < 1713 then [(⟨152, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)] else (if i.val < 1714 then [(⟨181, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)] else [(⟨270, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1717 then (if i.val < 1716 then [(⟨43, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)] else [(⟨237, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1718 then [(⟨71, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)] else [(⟨234, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1733 then (if i.val < 1726 then (if i.val < 1722 then (if i.val < 1720 then [(⟨296, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)] else (if i.val < 1721 then [(⟨268, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1724 then (if i.val < 1723 then [(⟨289, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1725 then [(⟨48, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)] else [(⟨187, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1729 then (if i.val < 1727 then [(⟨47, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)] else (if i.val < 1728 then [(⟨203, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1731 then (if i.val < 1730 then [(⟨201, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1732 then [(⟨170, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)] else [(⟨277, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1740 then (if i.val < 1736 then (if i.val < 1734 then [(⟨279, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)] else (if i.val < 1735 then [(⟨302, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)] else [(⟨151, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1738 then (if i.val < 1737 then [(⟨57, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1739 then [(⟨111, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)] else [(⟨230, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1743 then (if i.val < 1741 then [(⟨206, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)] else (if i.val < 1742 then [(⟨172, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)] else [(⟨239, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1745 then (if i.val < 1744 then [(⟨199, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)] else [(⟨74, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1746 then [(⟨135, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)] else [(⟨282, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1775 then (if i.val < 1761 then (if i.val < 1754 then (if i.val < 1750 then (if i.val < 1748 then [(⟨257, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)] else (if i.val < 1749 then [(⟨278, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)] else [(⟨95, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1752 then (if i.val < 1751 then [(⟨222, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1753 then [(⟨224, of_decide_eq_true rfl⟩, false), (⟨304, of_decide_eq_true rfl⟩, true)] else [(⟨7, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1757 then (if i.val < 1755 then [(⟨128, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)] else (if i.val < 1756 then [(⟨14, of_decide_eq_true rfl⟩, true), (⟨304, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨304, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1759 then (if i.val < 1758 then [(⟨106, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨225, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1760 then [(⟨232, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨152, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1768 then (if i.val < 1764 then (if i.val < 1762 then [(⟨181, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else (if i.val < 1763 then [(⟨270, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1766 then (if i.val < 1765 then [(⟨237, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1767 then [(⟨234, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨296, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1771 then (if i.val < 1769 then [(⟨268, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else (if i.val < 1770 then [(⟨269, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨289, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1773 then (if i.val < 1772 then [(⟨219, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1774 then [(⟨187, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨47, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1789 then (if i.val < 1782 then (if i.val < 1778 then (if i.val < 1776 then [(⟨203, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else (if i.val < 1777 then [(⟨50, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨201, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1780 then (if i.val < 1779 then [(⟨156, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨170, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1781 then [(⟨277, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨279, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1785 then (if i.val < 1783 then [(⟨302, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else (if i.val < 1784 then [(⟨151, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨57, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1787 then (if i.val < 1786 then [(⟨83, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨111, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1788 then [(⟨230, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨206, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1796 then (if i.val < 1792 then (if i.val < 1790 then [(⟨172, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else (if i.val < 1791 then [(⟨239, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨199, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1794 then (if i.val < 1793 then [(⟨74, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1795 then [(⟨282, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨257, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1800 then (if i.val < 1798 then (if i.val < 1797 then [(⟨278, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨95, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1799 then [(⟨222, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1802 then (if i.val < 1801 then [(⟨7, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1803 then [(⟨14, of_decide_eq_true rfl⟩, true), (⟨305, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨305, of_decide_eq_true rfl⟩, true)])))))))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The clauses of the encoded Boolean theory, indexed in certificate order. -/
@[expose]
noncomputable def clauses (i : Fin 1807) : List (Literal 306) := if h : i.val < 1804 then commonClauses ⟨i.val, h⟩ else (if i.val < 1805 then [(⟨77, of_decide_eq_true rfl⟩, true)] else (if i.val < 1806 then [(⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, true)]))
/-- The coverage subtree at node 2; `checked2` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert2 : Certificate 306 1228 1807 := (.reject ⟨1804, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked2 : Certificate.checkMask projection candidates clauses 0 151115727451828646838272 cert2 = true := by
  decide +kernel
/-- The coverage subtree at node 4; `checked4` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert4 : Certificate 306 1228 1807 := (.reject ⟨418, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked4 : Certificate.checkMask projection candidates clauses 151115727451828646838272 91343852333181432387730302044767688728495783936 cert4 = true := by
  decide +kernel
/-- The coverage subtree at node 6; `checked6` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert6 : Certificate 306 1228 1807 := (.reject ⟨419, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked6 : Certificate.checkMask projection candidates clauses 91343852333181432387730453160495140557142622208 1496577676626844588240573268701473812127674924007424 cert6 = true := by
  decide +kernel
/-- The coverage subtree at node 8; `checked8` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert8 : Certificate 306 1228 1807 := (.reject ⟨420, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked8 : Certificate.checkMask projection candidates clauses 1496669020479177769672960999154634307268232066629632 803469022129495137770981046170581301261101496891396417650688 cert8 = true := by
  decide +kernel
/-- The coverage subtree at node 10; `checked10` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert10 : Certificate 306 1228 1807 := (.reject ⟨421, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked10 : Certificate.checkMask projection candidates clauses 803469023626164158250158815843542300415735804159628484280320 12855504354071922204335696738729300820177623950262342682411008 cert10 = true := by
  decide +kernel
/-- The coverage subtree at node 12; `checked12` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert12 : Certificate 306 1228 1807 := (.reject ⟨422, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked12 : Certificate.checkMask projection candidates clauses 13658973377698086362585855554572843120593359754421971166691328 13803492693581127574869511724554050904902217944340773110325048447598592 cert12 = true := by
  decide +kernel
/-- The coverage subtree at node 14; `checked14` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert14 : Certificate 306 1228 1807 := (.reject ⟨423, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked14 : Certificate.checkMask projection candidates clauses 13803492707240100952567598087139906459475061064934132864747019614289920 1897137590064188545819787018382342682267975428761855001222473056385648716020711424 cert14 = true := by
  decide +kernel
/-- The coverage subtree at node 16; `checked16` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert16 : Certificate 306 1228 1807 := (.reject ⟨647, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked16 : Certificate.checkMask projection candidates clauses 1897137590077992038527027119334910280355115335221330062287407189250395735635001344 22835963083295358096932575511191922182123945984 cert16 = true := by
  decide +kernel
/-- The coverage subtree at node 18; `checked18` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert18 : Certificate 306 1228 1807 := (.reject ⟨802, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked18 : Certificate.checkMask projection candidates clauses 1897137590077992038527027119334910303191078418516688159219982700442317917758947328 730750818665451459101842416358141509827966271488 cert18 = true := by
  decide +kernel
/-- The coverage subtree at node 20; `checked20` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert20 : Certificate 306 1228 1807 := (.reject ⟨813, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked20 : Certificate.checkMask projection candidates clauses 1897137590077992038527027119334911033941897083968147261062399058583827745725218816 12554203470773361527671578846415332832204710888928069025792 cert20 = true := by
  decide +kernel
/-- The coverage subtree at node 22; `checked22` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert22 : Certificate 306 1228 1807 := (.reject ⟨829, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked22 : Certificate.checkMask projection candidates clauses 1897137590077992038527039673538381807303424755546993676395231263294716673794244608 948568795032094272909893509191171341133987714380927500611236528192824358010355712 cert22 = true := by
  decide +kernel
/-- The coverage subtree at node 24; `checked24` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert24 : Certificate 306 1228 1807 := (.reject ⟨227, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked24 : Certificate.checkMask projection candidates clauses 2845706385110086311436933182729553148437412469927921177006467791487541031804600320 6427752177035961102167848369364650410088811975131171341205504 cert24 = true := by
  decide +kernel
/-- The coverage subtree at node 26; `checked26` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert26 : Certificate 306 1228 1807 := (.reject ⟨849, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked26 : Certificate.checkMask projection candidates clauses 2845706385110086311443360934906589109539580318297285827416556603462672203145805824 50216813883093446110686315385661331328818843555712276103168 cert26 = true := by
  decide +kernel
/-- The coverage subtree at node 28; `checked28` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert28 : Certificate 306 1228 1807 := (.reject ⟨957, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked28 : Certificate.checkMask projection candidates clauses 2845706385110086311443411151720472202985691004612671488747885422306227915421908992 562949953421312 cert28 = true := by
  decide +kernel
/-- The coverage subtree at node 30; `checked30` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert30 : Certificate 306 1228 1807 := (.reject ⟨985, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked30 : Certificate.checkMask projection candidates clauses 2845706385110086311443411151720472202985691004612671488747885422306790865375330304 18889465931478580854784 cert30 = true := by
  decide +kernel
/-- The coverage subtree at node 32; `checked32` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert32 : Certificate 306 1228 1807 := (.reject ⟨385, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked32 : Certificate.checkMask projection candidates clauses 2845706385110086311443411151720472202985691004612671488747904311772722343956185088 9444732965739290427392 cert32 = true := by
  decide +kernel
/-- The coverage subtree at node 35; `checked35` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert35 : Certificate 306 1228 1807 := (.reject ⟨986, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked35 : Certificate.checkMask projection candidates clauses 2845706385110086311443411151720472202985691004612671488747913756505688083246612480 1532495540865888858358347027227680436074075389364797440 cert35 = true := by
  decide +kernel
/-- The coverage subtree at node 37; `checked37` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert37 : Certificate 306 1228 1807 := (.reject ⟨868, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked37 : Certificate.checkMask projection candidates clauses 2845706385110086311443411153252967743851579862971018515898222940124427205430214656 766247770432944429179173513652525844264705828272996352 cert37 = true := by
  decide +kernel
/-- The coverage subtree at node 39; `checked39` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert39 : Certificate 306 1228 1807 := (.reject ⟨869, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked39 : Certificate.checkMask projection candidates clauses 2845706385110086311443411154019215514284524292150192029473377531933796766522015744 7410693711188236507108543040556026102609279018600996175896537831842707478151168 cert39 = true := by
  decide +kernel
/-- The coverage subtree at node 41; `checked41` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert41 : Certificate 306 1228 1807 := (.reject ⟨987, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked41 : Certificate.checkMask projection candidates clauses 2853117078821274547950519697059771540387133571168793025571902817310303206818971648 401734511064747568885490523085290728001803203781965390020608 cert41 = true := by
  decide +kernel
/-- The coverage subtree at node 43; `checked43` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert43 : Certificate 306 1228 1807 := (.reject ⟨988, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked43 : Certificate.checkMask projection candidates clauses 2853117078821274547950921431570836287956019061691878316222533368058748905027796992 1361129467683831225105953765994254041088 cert43 = true := by
  decide +kernel
/-- The coverage subtree at node 46; `checked46` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert46 : Certificate 306 1228 1807 := (.reject ⟨670, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked46 : Certificate.checkMask projection candidates clauses 2853117078821274547950921431570836287956020422821345999976387221557178632100642816 77371252457728804483235840 cert46 = true := by
  decide +kernel
/-- The coverage subtree at node 48; `checked48` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert48 : Certificate 306 1228 1807 := (.reject ⟨215, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked48 : Certificate.checkMask projection candidates clauses 2853117078821274547950921431570836287956020422821345999976387221557319369588998144 196159429230833773869868419475316946755656195706495959040 cert48 = true := by
  decide +kernel
/-- The coverage subtree at node 50; `checked50` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert50 : Certificate 306 1228 1807 := (.reject ⟨224, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked50 : Certificate.checkMask projection candidates clauses 2853117078821274547950921627730265518789794292689765475215962724755927009090076672 77371252457658435739058176 cert50 = true := by
  decide +kernel
/-- The coverage subtree at node 52; `checked52` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert52 : Certificate 306 1228 1807 := (.reject ⟨226, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked52 : Certificate.checkMask projection candidates clauses 2853117078821274547950921627730265518789794292689765475215962724755997377834254336 98079714615416886934934209737697159004056891886745419776 cert52 = true := by
  decide +kernel
/-- The coverage subtree at node 54; `checked54` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert54 : Certificate 306 1228 1807 := (.reject ⟨671, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked54 : Certificate.checkMask projection candidates clauses 2853117078821274547950921725809980134206681227623975212835750476355301197584793600 170141183460546602984144891782878986240 cert54 = true := by
  decide +kernel
/-- The coverage subtree at node 56; `checked56` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert56 : Certificate 306 1228 1807 := (.reject ⟨650, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked56 : Certificate.checkMask projection candidates clauses 2853117078821274547950921725809980134206681397765158673304982208042604913468899328 77371252457589166506508288 cert56 = true := by
  decide +kernel
/-- The coverage subtree at node 58; `checked58` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert58 : Certificate 306 1228 1807 := (.reject ⟨134, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked58 : Certificate.checkMask projection candidates clauses 2853117078821274547950921725809980134206681397765158673304982208042606012980527104 77371252457588616750694400 cert58 = true := by
  decide +kernel
/-- The coverage subtree at node 60; `checked60` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert60 : Certificate 306 1228 1807 := (.reject ⟨931, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked60 : Certificate.checkMask projection candidates clauses 2853117078821274547950921725809980134206681397765158673304982208042606562736340992 411376139330301510538742295639337626323055218865983032832032768 cert60 = true := by
  decide +kernel
/-- The coverage subtree at node 62; `checked62` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert62 : Certificate 306 1228 1807 := (.reject ⟨935, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked62 : Certificate.checkMask projection candidates clauses 2853117078821274548362297865140281644745423693404496299550666174451001528573493248 1298074292004959364720691077185536 cert62 = true := by
  decide +kernel
/-- The coverage subtree at node 64; `checked64` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert64 : Certificate 306 1228 1807 := (.reject ⟨612, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked64 : Certificate.checkMask projection candidates clauses 2853117078821274548362297865140281644745423693405794373765299881358134152655798272 115792089237316195423570985008687907853269984665640641410710041595980124520448 cert64 = true := by
  decide +kernel
/-- The coverage subtree at node 66; `checked66` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert66 : Certificate 306 1228 1807 := (.reject ⟨613, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked66 : Certificate.checkMask projection candidates clauses 2853232870910511864557721436125290332653276963390460014329339338942142065785438208 649037184688105911154379036033024 cert66 = true := by
  decide +kernel
/-- The coverage subtree at node 68; `checked68` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert68 : Certificate 306 1228 1807 := (.reject ⟨936, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked68 : Certificate.checkMask projection candidates clauses 2853232870910511864557721436125290332653276963391109051436656192395708377826590720 110427941548649020598956093796432407239217743632097437340188454575669248 cert68 = true := by
  decide +kernel
/-- The coverage subtree at node 70; `checked70` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert70 : Certificate 306 1228 1807 := (.reject ⟨1006, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked70 : Certificate.checkMask projection candidates clauses 2853232871020939806106370456724246426449709370630326794991382377278308765407379456 77409031389451024156590080 cert70 = true := by
  decide +kernel
/-- The coverage subtree at node 72; `checked72` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert72 : Certificate 306 1228 1807 := (.reject ⟨1007, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked72 : Certificate.checkMask projection candidates clauses 2853232871020939806106370456724246426449709370630326794991420156210171722569089024 20769187511510562971710052311760896 cert72 = true := by
  decide +kernel
/-- The coverage subtree at node 74; `checked74` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert74 : Certificate 306 1228 1807 := (.reject ⟨618, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked74 : Certificate.checkMask projection candidates clauses 2853232871020939806106370456724246426449709370651095982425559466724293707885969408 6582018229284824168619876730229402020008314714991907520389316608 cert74 = true := by
  decide +kernel
/-- The coverage subtree at node 76; `checked76` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert76 : Certificate 306 1228 1807 := (.reject ⟨621, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked76 : Certificate.checkMask projection candidates clauses 2853232871020939812688388686009070595069586100880498002356502929258613161280405504 10384593794440907714649059653320704 cert76 = true := by
  decide +kernel
/-- The coverage subtree at node 78; `checked78` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert78 : Certificate 306 1228 1807 := (.reject ⟨938, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked78 : Certificate.checkMask projection candidates clauses 2853232871020939812688388686009070595069586100890882596073572584515674153938845696 77371252457869541971591168 cert78 = true := by
  decide +kernel
/-- The coverage subtree at node 80; `checked80` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert80 : Certificate 306 1228 1807 := (.reject ⟨219, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked80 : Certificate.checkMask projection candidates clauses 2853232871020939812688388686009070595069586100890882596073572584515955628915556352 842498333348457493583344221469363458551238134456850478101482700800 cert80 = true := by
  decide +kernel
/-- The coverage subtree at node 82; `checked82` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert82 : Certificate 306 1228 1807 := (.reject ⟨229, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked82 : Certificate.checkMask projection candidates clauses 2853232871020940655186722034466564178413807570254341147234335788908845663403376640 421249166674228746791672110734681729275657752854654033084238790656 cert82 = true := by
  decide +kernel
/-- The coverage subtree at node 84; `checked84` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert84 : Certificate 306 1228 1807 := (.reject ⟨232, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked84 : Certificate.checkMask projection candidates clauses 2853232871020941076435888708695310970085918304936070422814717391105290680647286784 3885337784451458141838923813647037813284813678104279042503702190730266158477411876864 cert84 = true := by
  decide +kernel
/-- The coverage subtree at node 86; `checked86` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert86 : Certificate 306 1228 1807 := (.reject ⟨1058, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked86 : Certificate.checkMask projection candidates clauses 3888191017322479082915359702355733124254899596409215112926439536868913861091064283136 77371252457588341872787456 cert86 = true := by
  decide +kernel
/-- The coverage subtree at node 88; `checked88` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert88 : Certificate 306 1228 1807 := (.reject ⟨1060, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked88 : Certificate.checkMask projection candidates clauses 3888191017322479082915359702355733124254899596409215112926439536868913861365942190080 13164036458569648337239753460458804039939258177526226973783752704 cert88 = true := by
  decide +kernel
/-- The coverage subtree at node 90; `checked90` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert90 : Certificate 306 1228 1807 := (.reject ⟨1061, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked90 : Certificate.checkMask projection candidates clauses 3888191017322479082928523738814302772592139349869673916966301423793982500272731062272 1725436586697640946858688965569256363112777320413849096378698050830336 cert90 = true := by
  decide +kernel
/-- The coverage subtree at node 92; `checked92` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert92 : Certificate 306 1228 1807 := (.reject ⟨1062, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked92 : Certificate.checkMask projection candidates clauses 3888191017322480808365110436455249631281104919126037029743544466390621290903787012096 4074071952668972172536891376818756322102936787331872501272280898786133851984261479361675264 cert92 = true := by
  decide +kernel
/-- The coverage subtree at node 94; `checked94` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert94 : Certificate 306 1228 1807 := (.reject ⟨1159, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked94 : Certificate.checkMask projection candidates clauses 4074075840859989495017699741929192777352568068436791627309310642253228990147964316153806848 77371842753398425700532224 cert94 = true := by
  decide +kernel
/-- The coverage subtree at node 96; `checked96` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert96 : Certificate 306 1228 1807 := (.reject ⟨1160, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked96 : Certificate.checkMask projection candidates clauses 4074075840859989495017699741929192777352568068436791627309310642253229580443774674859458560 44601490397061246360442689002884790006841344 cert96 = true := by
  decide +kernel
/-- The coverage subtree at node 98; `checked98` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert98 : Certificate 306 1228 1807 := (.reject ⟨755, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked98 : Certificate.checkMask projection candidates clauses 4074075840859989495017699741929192777352568068481393117706371888536301016989071397871419392 11150372599265311648139111593912247747870720 cert98 = true := by
  decide +kernel
/-- The coverage subtree at node 100; `checked100` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert100 : Certificate 306 1228 1807 := (.reject ⟨1161, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked100 : Certificate.checkMask projection candidates clauses 4074075840859989495017699741929192777352568068492543490305637200107068876125395578624409600 822752278660603021077484591278675252568739185274377998669185024 cert100 = true := by
  decide +kernel
/-- The coverage subtree at node 102; `checked102` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert102 : Certificate 306 1228 1807 := (.reject ⟨1320, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked102 : Certificate.checkMask projection candidates clauses 4074075840859989495017699742751945056013171089570028081584312452598436808942185510298714112 77673483912491724288557056 cert102 = true := by
  decide +kernel
/-- The coverage subtree at node 104; `checked104` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert104 : Certificate 306 1228 1807 := (.reject ⟨432, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked104 : Certificate.checkMask projection candidates clauses 4074075840859989495017699742751945056013171089570028081584312452598739040397089167592390656 474284397516047136454946754595585670566993857190463750382989516554000246000058368 cert104 = true := by
  decide +kernel
/-- The coverage subtree at node 106; `checked106` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert106 : Certificate 306 1228 1807 := (.reject ⟨222, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked106 : Certificate.checkMask projection candidates clauses 4074075841334273892533746879206891810608756760137021938774776202904357304493501346597568512 2596148506638666271853315159490560 cert106 = true := by
  decide +kernel
/-- The coverage subtree at node 108; `checked108` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert108 : Certificate 306 1228 1807 := (.reject ⟨614, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked108 : Certificate.checkMask projection candidates clauses 4074075841334273892533746879206891810608756760137021938777372351333624718307766594762178560 994646472819573284310764496293641680200912301594695434880928031157571451613133745946624 cert108 = true := by
  decide +kernel
/-- The coverage subtree at node 110; `checked110` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert110 : Certificate 306 1228 1807 := (.reject ⟨1322, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked110 : Certificate.checkMask projection candidates clauses 4075070487807093465818057643703185452288957672438616634212253279287411037301791661513244672 237142198758023568227473377297792835283496928595231875230180384505794156497469440 cert110 = true := by
  decide +kernel
/-- The coverage subtree at node 112; `checked112` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert112 : Certificate 306 1228 1807 := (.reject ⟨1332, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked112 : Certificate.checkMask projection candidates clauses 4075070488044235664576081211930658829586750507722113562807485154440220169349997751015833600 107839786668602559178668060348078522694548655061414747512481435877376 cert112 = true := by
  decide +kernel
/-- The coverage subtree at node 114; `checked114` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert114 : Certificate 306 1228 1807 := (.reject ⟨1335, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked114 : Certificate.checkMask projection candidates clauses 4075070488044235664576189051717327432145929175782461641330179703017910331639922165456830464 77371252457588204433833984 cert114 = true := by
  decide +kernel
/-- The coverage subtree at node 116; `checked116` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert116 : Certificate 306 1228 1807 := (.reject ⟨1336, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked116 : Certificate.checkMask projection candidates clauses 4075070488044235664576189051717327432145929175782461641330179703017910331639922302895783936 5575186299632655862755182025750157371375616 cert116 = true := by
  decide +kernel
/-- The coverage subtree at node 118; `checked118` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert118 : Certificate 306 1228 1807 := (.reject ⟨748, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked118 : Certificate.checkMask projection candidates clauses 4075070488044235664576189051717327432145929175788036827629812358803294261208084393272279040 22300745198530623218906970730236428500860928 cert118 = true := by
  decide +kernel
/-- The coverage subtree at node 120; `checked120` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert120 : Certificate 306 1228 1807 := (.reject ⟨749, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked120 : Certificate.checkMask projection candidates clauses 4075070488044235664576189051717327432145929175810337572828342981944829979480732754778259456 178405961588244985209656998638774959042723840 cert120 = true := by
  decide +kernel
/-- The coverage subtree at node 122; `checked122` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert122 : Certificate 306 1228 1807 := (.reject ⟨752, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked122 : Certificate.checkMask projection candidates clauses 4075070488044235664576189051717327432145929175988743534416587967077115725661919646826102784 89202980794122492643514125548181513018802176 cert122 = true := by
  decide +kernel
/-- The coverage subtree at node 124; `checked124` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert124 : Certificate 306 1228 1807 := (.reject ⟨754, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked124 : Certificate.checkMask projection candidates clauses 4075070488044235664576189051717327432145929176077946515210710459643258598752513092850024448 248661618204893321077691124073410420050228075398673858720232065817832206094333682647040 cert124 = true := by
  decide +kernel
/-- The coverage subtree at node 126; `checked126` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert126 : Certificate 306 1228 1807 := (.reject ⟨763, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked126 : Certificate.checkMask projection candidates clauses 4075319149662440557897266742841400842565979404153345189069430691631705178501019359537790976 3978585891278293137243057985174566720803649206378781739523711892516528433688333999144960 cert126 = true := by
  decide +kernel
/-- The coverage subtree at node 128; `checked128` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert128 : Certificate 306 1228 1807 := (.reject ⟨756, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked128 : Certificate.checkMask projection candidates clauses 4079297735553718851034509800826575409286783053359723970808954403446850454477119626542055424 77371252457588101354618880 cert128 = true := by
  decide +kernel
/-- The coverage subtree at node 130; `checked130` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert130 : Certificate 306 1228 1807 := (.reject ⟨1337, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked130 : Certificate.checkMask projection candidates clauses 4079297735553718851034509800826575409286783053359723970808954403446850454477119660901793792 356811923176489970341942744819961851090567168 cert130 = true := by
  decide +kernel
/-- The coverage subtree at node 132; `checked132` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert132 : Certificate 306 1228 1807 := (.reject ⟨1339, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked132 : Certificate.checkMask projection candidates clauses 4079297735553718851034509800826575409286783053716535893985444373711421946839493444997480448 23384026197294446691259034694712985902561915568128 cert132 = true := by
  decide +kernel
/-- The coverage subtree at node 134; `checked134` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert134 : Certificate 306 1228 1807 := (.reject ⟨837, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked134 : Certificate.checkMask projection candidates clauses 4079297735553718851034509800826575409286806437742733188432135632668745407367807939918168064 3291009114642412084309938365114701010042842983724747793692098560 cert134 = true := by
  decide +kernel
/-- The coverage subtree at node 136; `checked136` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert136 : Certificate 306 1228 1807 := (.reject ⟨1033, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked136 : Certificate.checkMask projection candidates clauses 4079297735553718851034509804117584523929218522052671553546836642634217138634967666615386112 113078212145816597093331040047546785012958969400116984572240384949722546176 cert136 = true := by
  decide +kernel
/-- The coverage subtree at node 138; `checked138` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert138 : Certificate 306 1228 1807 := (.reject ⟨1805, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked138 : Certificate.checkMask projection candidates clauses 4079297735553718964112721949934181617260258569599456566505806042673830458417764549343051776 77371252458713966901723136 cert138 = true := by
  decide +kernel
/-- The coverage subtree at node 140; `checked140` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert140 : Certificate 306 1228 1807 := (.reject ⟨248, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked140 : Certificate.checkMask projection candidates clauses 4079297735553718964112721949934181617260258569599456566505806042673830458418890449249894400 77371252457588066994913280 cert140 = true := by
  decide +kernel
/-- The coverage subtree at node 142; `checked142` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert142 : Certificate 306 1228 1807 := (.reject ⟨62, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked142 : Certificate.checkMask projection candidates clauses 4079297735553718964112721949934181617260258569599456566505806042673830458418890449249927168 3213876088517980551083924184682325282415658445153652665483264 cert142 = true := by
  decide +kernel
/-- The coverage subtree at node 144; `checked144` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert144 : Certificate 306 1228 1807 := (.reject ⟨66, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked144 : Certificate.checkMask projection candidates clauses 4079297735553718964112721949937395493348776550150540490690488367878874864406456034920529920 2553251331028348616793128960 cert144 = true := by
  decide +kernel
/-- The coverage subtree at node 146; `checked146` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert146 : Certificate 306 1228 1807 := (.reject ⟨1000, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked146 : Certificate.checkMask projection candidates clauses 4079297735553718964112721949937395493348776550150540490690488370354754942977216584718778368 441711766194596082395824375185729628956870974296275991987989617318035456 cert146 = true := by
  decide +kernel
/-- The coverage subtree at node 148; `checked148` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert148 : Certificate 306 1228 1807 := (.reject ⟨1806, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked148 : Certificate.checkMask projection candidates clauses 4079297735553718964554433716131991575744600925336270119647359344573659682507618135041933312 77371252457596863087902720 cert148 = true := by
  decide +kernel
/-- The coverage subtree at node 150; `checked150` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert150 : Certificate 306 1228 1807 := (.reject ⟨146, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked150 : Certificate.checkMask projection candidates clauses 4079297735553718964554433716131991575744600925336270119647359344573659682507626931134955520 210624583337114373395836055367340864637867562053555810575616835584 cert150 = true := by
  decide +kernel
/-- The coverage subtree at node 152; `checked152` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert152 : Certificate 306 1228 1807 := (.reject ⟨148, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked152 : Certificate.checkMask projection candidates clauses 4079297735553718964554433926756574912858974321172325486988223982363850483605849439756910592 77373613640829501817487360 cert152 = true := by
  decide +kernel
/-- The coverage subtree at node 154; `checked154` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert154 : Certificate 306 1228 1807 := (.reject ⟨149, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked154 : Certificate.checkMask projection candidates clauses 4079297735553718964554433926756574912858974321172325486988223982363852844789090874579517440 696898287454082050544243653608328291942400 cert154 = true := by
  decide +kernel
/-- The coverage subtree at node 156; `checked156` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert156 : Certificate 306 1228 1807 := (.reject ⟨150, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked156 : Certificate.checkMask projection candidates clauses 4079297735553718964554433926756574912858974321173022385275678064337025835985111135876579328 5986310706507378352962293152177147706098766690910208 cert156 = true := by
  decide +kernel
/-- The coverage subtree at node 158; `checked158` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert158 : Certificate 306 1228 1807 := (.reject ⟨151, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked158 : Certificate.checkMask projection candidates clauses 4079297735553718964554433926756574912864960631879529763628640357411831731233621835572609024 784637716923335095479473677901035673265252018624999194624 cert158 = true := by
  decide +kernel
/-- The coverage subtree at node 160; `checked160` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert160 : Certificate 306 1228 1807 := (.reject ⟨153, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked160 : Certificate.checkMask projection candidates clauses 4079297735553718964554433926756575697502677555214625243102318258370133744028052393576923136 220855883097298041197912187592864814478435487186823622222788842156457984 cert160 = true := by
  decide +kernel
/-- The coverage subtree at node 162; `checked162` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert162 : Certificate 306 1228 1807 := (.reject ⟨154, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked162 : Certificate.checkMask projection candidates clauses 4079297735553718964775289809853873738700589742807490057580753745479586113793253168738500608 127314748520905380391777855525586135065716774604121015664758778162020083692796611131342848 cert162 = true := by
  decide +kernel
/-- The coverage subtree at node 164; `checked164` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert164 : Certificate 306 1228 1807 := (.reject ⟨177, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked164 : Certificate.checkMask projection candidates clauses 4206612484074624345167067665379459873766306517411611073245512523564234945028461712874962944 324518631029679184371223015456768 cert164 = true := by
  decide +kernel
/-- The coverage subtree at node 166; `checked166` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert166 : Certificate 306 1228 1807 := (.reject ⟨187, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked166 : Certificate.checkMask projection candidates clauses 4206612484074624345167067665379459873766306517411611073245837042117893371755244868895539200 77371252457592465041391616 cert166 = true := by
  decide +kernel
/-- The coverage subtree at node 168; `checked168` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert168 : Certificate 306 1228 1807 := (.reject ⟨225, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked168 : Certificate.checkMask projection candidates clauses 4206612484074624345167067665379459873766306517411611073245837042117893371755249266942050304 77371252462091666622251008 cert168 = true := by
  decide +kernel
/-- The coverage subtree at node 170; `checked170` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert170 : Certificate 306 1228 1807 := (.reject ⟨373, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked170 : Certificate.checkMask projection candidates clauses 4206612484074624345167067665379459873766306517411611073245837042117893371759752866569420800 2854495385411919762193943191356578339760373760 cert170 = true := by
  decide +kernel
/-- The coverage subtree at node 172; `checked172` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert172 : Certificate 306 1228 1807 := (.reject ⟨374, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked172 : Certificate.checkMask projection candidates clauses 4206612484074624345167067665379459873766306520266106458657756804234465310658743139334914048 102844034832575377634685573909834406638792244059686808454168576 cert172 = true := by
  decide +kernel
/-- The coverage subtree at node 174; `checked174` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert174 : Certificate 306 1228 1807 := (.reject ⟨376, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked174 : Certificate.checkMask projection candidates clauses 4206612484074624345167067665482303908598881897900792032567591210795886302260841880794202112 81129715785859139283856000024576 cert174 = true := by
  decide +kernel
/-- The coverage subtree at node 176; `checked176` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert176 : Certificate 306 1228 1807 := (.reject ⟨67, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked176 : Certificate.checkMask projection candidates clauses 4206612484074624345167067665482303908598881897900792032567672340434300908942537669799346176 77371252457588068068622336 cert176 = true := by
  decide +kernel
/-- The coverage subtree at node 178; `checked178` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert178 : Certificate 306 1228 1807 := (.reject ⟨76, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked178 : Certificate.checkMask projection candidates clauses 4206612484074624345167067665482303908598881897900792032567672340434300908942537670873088000 77371252457588071289847808 cert178 = true := by
  decide +kernel
/-- The coverage subtree at node 180; `checked180` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert180 : Certificate 306 1228 1807 := (.reject ⟨114, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked180 : Certificate.checkMask projection candidates clauses 4206612484074624345167067665482303908598881897900792032567672340434300908942537675168055296 77371252457588067531751424 cert180 = true := by
  decide +kernel
/-- The coverage subtree at node 182; `checked182` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert182 : Certificate 306 1228 1807 := (.reject ⟨113, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked182 : Certificate.checkMask projection candidates clauses 4206612484074624345167067665482303908598881897900792032567672340434300908942537675704926208 77371252457588067003269120 cert182 = true := by
  decide +kernel
/-- The coverage subtree at node 184; `checked184` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert184 : Certificate 306 1228 1807 := (.reject ⟨115, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked184 : Certificate.checkMask projection candidates clauses 4206612484074624345167067665482303908598881897900792032567672340434300908942537675713314816 77975715367395381582233600 cert184 = true := by
  decide +kernel
/-- The coverage subtree at node 186; `checked186` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert186 : Certificate 306 1228 1807 := (.reject ⟨175, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked186 : Certificate.checkMask projection candidates clauses 4206612484074624345167067665482303908598881897900792032567672340434905371852344990300667904 1018517988167243043134222844204689080525734196832968125318070224754561902339256420086579200 cert186 = true := by
  decide +kernel
/-- The coverage subtree at node 188; `checked188` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert188 : Certificate 306 1228 1807 := (.reject ⟨378, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked188 : Certificate.checkMask projection candidates clauses 5225130472241867388301290509686992989124616094733760157885742565112096021734013343392366592 77371252457588066996977664 cert188 = true := by
  decide +kernel
/-- The coverage subtree at node 190; `checked190` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert190 : Certificate 306 1228 1807 := (.reject ⟨403, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked190 : Certificate.checkMask projection candidates clauses 5225130472241867388301290509686992989124616094733760157885742565112096021734013343394463744 10141282173078292800040620523520 cert190 = true := by
  decide +kernel
/-- The coverage subtree at node 192; `checked192` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert192 : Certificate 306 1228 1807 := (.reject ⟨404, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked192 : Certificate.checkMask projection candidates clauses 5225130472241867388301290509686992989124616094733760157885752706316897847569225317020106752 5070679772165375194053807702016 cert192 = true := by
  decide +kernel
/-- The coverage subtree at node 194; `checked194` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert194 : Certificate 306 1228 1807 := (.reject ⟨405, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked194 : Certificate.checkMask projection candidates clauses 5225130472241867388301290509686992989124616094733760157885757776919298760486831303832928256 316990021309514938441170681856 cert194 = true := by
  decide +kernel
/-- The coverage subtree at node 196; `checked196` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert196 : Certificate 306 1228 1807 := (.reject ⟨406, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked196 : Certificate.checkMask projection candidates clauses 5225130472241867388301290509686992989124616094733760157885758093831948817544181678008729600 45671926166590716193942522274841432431242772480 cert196 = true := by
  decide +kernel
/-- The coverage subtree at node 198; `checked198` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert198 : Certificate 306 1228 1807 := (.reject ⟨407, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked198 : Certificate.checkMask projection candidates clauses 5225130472241867388301290509686992989124616140405686324476474287697099839928026042256621568 3064991081731777716716694054377989619695066311362084864 cert198 = true := by
  decide +kernel
/-- The coverage subtree at node 200; `checked200` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert200 : Certificate 306 1228 1807 := (.reject ⟨161, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked200 : Certificate.checkMask projection candidates clauses 5225130472241867388301290509686992992189607222137464041193168341997718207165504286623825920 232113757368260601357271040 cert200 = true := by
  decide +kernel
/-- The coverage subtree at node 202; `checked202` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert202 : Certificate 306 1228 1807 := (.reject ⟨162, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked202 : Certificate.checkMask projection candidates clauses 5225130472241867388301290509686992992189607222137464041193168342152460712076176820986216448 386856262278933135719661568 cert202 = true := by
  decide +kernel
/-- The coverage subtree at node 204; `checked204` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert204 : Certificate 306 1228 1807 := (.reject ⟨408, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked204 : Certificate.checkMask projection candidates clauses 5225130472241867388301290509686992992189607222137464041193168342461945721897521889710997504 6901746346790563787434755862277025452451109049541639012750591218679808 cert204 = true := by
  decide +kernel
/-- The coverage subtree at node 206; `checked206` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert206 : Certificate 306 1228 1807 := (.reject ⟨431, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked206 : Certificate.checkMask projection candidates clauses 5225130472241867388308192256033783555977041977999741066645619451434116108452684413934796800 77371252457623251366969344 cert206 = true := by
  decide +kernel
/-- The coverage subtree at node 208; `checked208` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert208 : Certificate 306 1228 1807 := (.reject ⟨207, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked208 : Certificate.checkMask projection candidates clauses 5225130472241867388308192256033783555977041977999741066645619451434116108452719598306885632 77371252457588084174749696 cert208 = true := by
  decide +kernel
/-- The coverage subtree at node 210; `checked210` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert210 : Certificate 306 1228 1807 := (.reject ⟨124, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked210 : Certificate.checkMask projection candidates clauses 5225130472241867388308192256033783555977041977999741066645619451434116108452719615486754816 57896044618658097711785492504343953926634992332820359390981249592023559700480 cert210 = true := by
  decide +kernel
/-- The coverage subtree at node 212; `checked212` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert212 : Certificate 306 1228 1807 := (.reject ⟨208, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked212 : Certificate.checkMask projection candidates clauses 5225130472241925284352810914131495341469546321953667701637952271716135837244723572051574784 79789104096817325344292864 cert212 = true := by
  decide +kernel
/-- The coverage subtree at node 214; `checked214` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert214 : Certificate 306 1228 1807 := (.reject ⟨228, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked214 : Certificate.checkMask projection candidates clauses 5225130472241925284352810914131495341469546321953667701637952271718553688883952830400987136 25711008708143844408671393477458601717726500358112752359702528 cert214 = true := by
  decide +kernel
/-- The coverage subtree at node 216; `checked216` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert216 : Certificate 306 1228 1807 := (.reject ⟨490, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked216 : Certificate.checkMask projection candidates clauses 5225130472241925284352810914157206350177690166362339095115410873358908936784477515765809152 77371252601703255070736384 cert216 = true := by
  decide +kernel
/-- The coverage subtree at node 218; `checked218` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert218 : Certificate 306 1228 1807 := (.reject ⟨133, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked218 : Certificate.checkMask projection candidates clauses 5225130472241925284352810914157206350177690166362339095115410873358908936928592703841665024 77371254763431076208574464 cert218 = true := by
  decide +kernel
/-- The coverage subtree at node 221; `checked221` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert221 : Certificate 306 1228 1807 := (.reject ⟨306, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked221 : Certificate.checkMask projection candidates clauses 5225130472241925284352810914157206350177690166362339095115410873358908939234435713055358976 63657374260452690195888927762793067532858387302060507832379389119695668075192407782588416 cert221 = true := by
  decide +kernel
/-- The coverage subtree at node 223; `checked223` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert223 : Certificate 306 1228 1807 := (.reject ⟨317, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked223 : Certificate.checkMask projection candidates clauses 5288787846502377974548699841919999417710548553664399602947790262401233354852039985123590144 77371547605493315067183104 cert223 = true := by
  decide +kernel
/-- The coverage subtree at node 225; `checked225` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert225 : Certificate 306 1228 1807 := (.reject ⟨499, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked225 : Certificate.checkMask projection candidates clauses 5288787846502377974548699841919999417710548553664399602947790262401233649999945164476416000 77371252493616932733321216 cert225 = true := by
  decide +kernel
/-- The coverage subtree at node 227; `checked227` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert227 : Certificate 306 1228 1807 := (.reject ⟨288, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked227 : Certificate.checkMask projection candidates clauses 5288787846502377974548699841919999417710548553664399602947790262401233650035973961495379968 5029131409599109235310854144 cert227 = true := by
  decide +kernel
/-- The coverage subtree at node 229; `checked229` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert229 : Certificate 306 1228 1807 := (.reject ⟨290, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked229 : Certificate.checkMask projection candidates clauses 5288787846502377974548699841919999417710548553664399602947790267352993807177495061091876864 51422017416287688817342786954917203358081748258637506444001280 cert229 = true := by
  decide +kernel
/-- The coverage subtree at node 231; `checked231` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert231 : Certificate 306 1228 1807 := (.reject ⟨522, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked231 : Certificate.checkMask projection candidates clauses 5288787846502377974548699841971421435126836242481742389902707470633704302978544431821520896 1989292945639146568621528992587283360401824603189390869761855984943890445638269216489472 cert231 = true := by
  decide +kernel
/-- The coverage subtree at node 233; `checked233` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert233 : Certificate 306 1228 1807 := (.reject ⟨581, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked233 : Certificate.checkMask projection candidates clauses 5290777139448017121117321370964008718487238067084931780772469326541276940966594565323653120 77371252457588135714358272 cert233 = true := by
  decide +kernel
/-- The coverage subtree at node 235; `checked235` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert235 : Certificate 306 1228 1807 := (.reject ⟨43, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked235 : Certificate.checkMask projection candidates clauses 5290777139448017121117321370964008718487238067084931780772469326541276940966594565323654144 77371252457588135714357760 cert235 = true := by
  decide +kernel
/-- The coverage subtree at node 237; `checked237` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert237 : Certificate 306 1228 1807 := (.reject ⟨42, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked237 : Certificate.checkMask projection candidates clauses 5290777139448017121117321370964008718487238067084931780772469326541276940966594565323654656 77371252457588135714359296 cert237 = true := by
  decide +kernel
/-- The coverage subtree at node 239; `checked239` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert239 : Certificate 306 1228 1807 := (.reject ⟨44, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked239 : Certificate.checkMask projection candidates clauses 5290777139448017121117321370964008718487238067084931780772469326541276940966594565323656704 77371252457588135714361344 cert239 = true := by
  decide +kernel
/-- The coverage subtree at node 241; `checked241` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert241 : Certificate 306 1228 1807 := (.reject ⟨45, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked241 : Certificate.checkMask projection candidates clauses 5290777139448017121117321370964008718487238067084931780772469326541276940966594565323660800 77371252457588135714365440 cert241 = true := by
  decide +kernel
/-- The coverage subtree at node 243; `checked243` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert243 : Certificate 306 1228 1807 := (.reject ⟨582, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked243 : Certificate.checkMask projection candidates clauses 5290777139448017121117321370964008718487238067084931780772469326541276940966594565323668992 77371289351076283133460480 cert243 = true := by
  decide +kernel
/-- The coverage subtree at node 245; `checked245` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert245 : Certificate 306 1228 1807 := (.reject ⟨585, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked245 : Certificate.checkMask projection candidates clauses 5290777139448017121117321370964008718487238067084931780772469326541276977860082712742772224 15914343565113172548972231940698266883214596825515126958094847337952356361989203731415040 cert245 = true := by
  decide +kernel
/-- The coverage subtree at node 247; `checked247` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert247 : Certificate 306 1228 1807 := (.reject ⟨586, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked247 : Certificate.checkMask projection candidates clauses 5306691483013130293666293602904706985370452663910446907730564173801858081764483780759830016 2037035976334486086268445688409378161051468393665936250636140449431752552220924841897754624 cert247 = true := by
  decide +kernel
/-- The coverage subtree at node 249; `checked249` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert249 : Certificate 306 1228 1807 := (.reject ⟨605, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked249 : Certificate.checkMask projection candidates clauses 7343727459347616379934739291314085146421921057576383158366704623156239381527820486943227392 26328072917139296674479506920917608079801145102594865949292101632 cert249 = true := by
  decide +kernel
/-- The coverage subtree at node 251; `checked251` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert251 : Certificate 306 1228 1807 := (.reject ⟨742, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked251 : Certificate.checkMask projection candidates clauses 7343727459347616379934739317642158063561217732055890079284312702880013231665098300520971776 1393796574908164023717234849628658308481024 cert251 = true := by
  decide +kernel
/-- The coverage subtree at node 253; `checked253` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert253 : Certificate 306 1228 1807 := (.reject ⟨743, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked253 : Certificate.checkMask projection candidates clauses 7343727459347616379934739317642158063561217732057283875859220866826359214057138823115095552 85070591730311987118301239993656410112 cert253 = true := by
  decide +kernel
/-- The coverage subtree at node 255; `checked255` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert255 : Certificate 306 1228 1807 := (.reject ⟨804, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked255 : Certificate.checkMask projection candidates clauses 7343727459347616379934739317642158063561217732057283960929812597060975079900790681057148416 77371252475602534223839232 cert255 = true := by
  decide +kernel
/-- The coverage subtree at node 257; `checked257` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert257 : Certificate 306 1228 1807 := (.reject ⟨870, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked257 : Certificate.checkMask projection candidates clauses 7343727459347616379934739317642158063561217732057283960929812597060975079918805079566630400 78580178277202764889063424 cert257 = true := by
  decide +kernel
/-- The coverage subtree at node 259; `checked259` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert259 : Certificate 306 1228 1807 := (.reject ⟨435, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked259 : Certificate.checkMask projection candidates clauses 7343727459347616379934739317642158063561217732057283960929812597062184005738419708741336576 862718293348820473429344482784628181556388698892550776983451242332160 cert259 = true := by
  decide +kernel
/-- The coverage subtree at node 261; `checked261` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert261 : Certificate 306 1228 1807 := (.reject ⟨873, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked261 : Certificate.checkMask projection candidates clauses 7343727459347616379935602035935506884034647076540068589111368985683705304057815024269311488 46768052394588893382517992018173514217125555732480 cert261 = true := by
  decide +kernel
/-- The coverage subtree at node 263; `checked263` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert263 : Certificate 306 1228 1807 := (.reject ⟨841, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked263 : Certificate.checkMask projection candidates clauses 7343727459347616379935602035935506884034693844592463178004751503598352225114444014110686720 2993155353253689176481146614774200081843485562372096 cert263 = true := by
  decide +kernel
/-- The coverage subtree at node 265; `checked265` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert265 : Certificate 306 1228 1807 := (.reject ⟨874, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked265 : Certificate.checkMask projection candidates clauses 7343727459347616379935602035935506884037686999945716867181232650135755172738699363958701568 6129982163463555433433388108678607986932544624448765952 cert265 = true := by
  decide +kernel
/-- The coverage subtree at node 267; `checked267` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert267 : Certificate 306 1228 1807 := (.reject ⟨877, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked267 : Certificate.checkMask projection candidates clauses 7343727459347616379935602035935506890167669163409272300614620758736991907213655852693110272 205688069665150755269371147819668813200213235661785618632933376 cert267 = true := by
  decide +kernel
/-- The coverage subtree at node 269; `checked269` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert269 : Certificate 306 1228 1807 := (.reject ⟨879, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked269 : Certificate.checkMask projection candidates clauses 7343727459347616379935602036141194959832819918678643448434289571859833890417853335611686400 1766847064778384329583297500742918515827483896952990210579194337006977024 cert269 = true := by
  decide +kernel
/-- The coverage subtree at node 271; `checked271` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert271 : Certificate 306 1228 1807 := (.reject ⟨307, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked271 : Certificate.checkMask projection candidates clauses 7343727459347616381702449100919579289416117419421561964261773468735452848539459536904306176 53919893334301279589334030174039261347274366216333602550342934855680 cert271 = true := by
  decide +kernel
/-- The coverage subtree at node 273; `checked273` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert273 : Certificate 306 1228 1807 := (.reject ⟨537, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked273 : Certificate.checkMask projection candidates clauses 7343727459347616381702503020812913590695706753451736003523120743024297929684421744124804608 77371253034048888017780736 cert273 = true := by
  decide +kernel
/-- The coverage subtree at node 275; `checked275` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert275 : Certificate 306 1228 1807 := (.reject ⟨314, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked275 : Certificate.checkMask projection candidates clauses 7343727459347616381702503020812913590695706753451736003523120743024297930260882496428228096 31828687130226345097944463881396533766429193651030253916189694598533460266390271748472832 cert275 = true := by
  decide +kernel
/-- The coverage subtree at node 277; `checked277` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert277 : Certificate 306 1228 1807 := (.reject ⟨880, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked277 : Certificate.checkMask projection candidates clauses 7375556146477842726800447484694310124462135947102766257439310437545460138069684632462343680 14821387422376473014217086081112052205218558037201992274421823210601016308269056 cert277 = true := by
  decide +kernel
/-- The coverage subtree at node 279; `checked279` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert279 : Certificate 306 1228 1807 := (.reject ⟨982, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked279 : Certificate.checkMask projection candidates clauses 7375556146492664114222823957708527210543247999307984815476512429742510708822697513056255488 5708990770823839524310515130255568681245343744 cert279 = true := by
  decide +kernel
/-- The coverage subtree at node 281; `checked281` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert281 : Certificate 306 1228 1807 := (.reject ⟨619, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked281 : Certificate.checkMask projection candidates clauses 7375556146492664114222823957708527210543248005016975586300351953975654586620678058587241984 680564733841954298179206802999250780160 cert281 = true := by
  decide +kernel
/-- The coverage subtree at node 283; `checked283` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert283 : Certificate 306 1228 1807 := (.reject ⟨666, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked283 : Certificate.checkMask projection candidates clauses 7375556146492664114222823957708527210543248005016976266865085795852581513369892922123664896 2722258935367585078959454447589860048896 cert283 = true := by
  decide +kernel
/-- The coverage subtree at node 285; `checked285` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert285 : Certificate 306 1228 1807 := (.reject ⟨762, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked285 : Certificate.checkMask projection candidates clauses 7375556146492664114222823957708527210543248005016978989124021163360289220366752376269356544 463168356949264781694283940034751631413079938662562333529082793619788232916992 cert285 = true := by
  decide +kernel
/-- The coverage subtree at node 287; `checked287` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert287 : Certificate 306 1228 1807 := (.reject ⟨993, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked287 : Certificate.checkMask projection candidates clauses 7375556146493127282579773222490221494483282756648392069062683725616447050702784028787916288 1852673427797059126777135760139006525652319754650249102002573801714745788596224 cert287 = true := by
  decide +kernel
/-- The coverage subtree at node 289; `checked289` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert289 : Certificate 306 1228 1807 := (.reject ⟨1037, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked289 : Certificate.checkMask projection candidates clauses 7375556146494979956007570281616998630243421763174044388817333974641078372046910638862155264 27606985387162255149739023449108101809804435966052798678238232609554432 cert289 = true := by
  decide +kernel
/-- The coverage subtree at node 291; `checked291` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert291 : Certificate 306 1228 1807 := (.reject ⟨1052, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked291 : Certificate.checkMask projection candidates clauses 7375556146494979956035177267004160885393160786623152490627138410529759918267560735757352448 12259964326927110866866776217279844721407501113183174656 cert291 = true := by
  decide +kernel
/-- The coverage subtree at node 293; `checked293` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert293 : Certificate 306 1228 1807 := (.reject ⟨1117, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked293 : Certificate.checkMask projection candidates clauses 7375556146494979956035177267004160897653125113550263357493914627732233387217473713226169856 77371261680960172569133056 cert293 = true := by
  decide +kernel
/-- The coverage subtree at node 295; `checked295` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert295 : Certificate 306 1228 1807 := (.reject ⟨340, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked295 : Certificate.checkMask projection candidates clauses 7375556146494979956035177267004160897653125113550263357493914627732233396440845750080945664 77371270904332209423908864 cert295 = true := by
  decide +kernel
/-- The coverage subtree at node 297; `checked297` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert297 : Certificate 306 1228 1807 := (.reject ⟨341, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked297 : Certificate.checkMask projection candidates clauses 7375556146494979956035177267004160897653125113550263357493914627732233414887589823790497280 3533694129556768659166595001485837031654967793828609168700800538299596800 cert297 = true := by
  decide +kernel
/-- The coverage subtree at node 299; `checked299` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert299 : Certificate 306 1228 1807 := (.reject ⟨345, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked299 : Certificate.checkMask projection candidates clauses 7375556146494979959568871396560929556819720115036100389148882421483471331130802226375736832 5444517870735092786666451307044005740544 cert299 = true := by
  decide +kernel
/-- The coverage subtree at node 301; `checked301` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert301 : Certificate 306 1228 1807 := (.reject ⟨346, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked301 : Certificate.checkMask projection candidates clauses 7375556146494979959568871396560929556819720115036105833666753156498886745124521134667120128 7067388259113537318333190002971674063309935587579847084944012940884836352 cert301 = true := by
  decide +kernel
/-- The coverage subtree at node 303; `checked303` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert303 : Certificate 306 1228 1807 := (.reject ⟨1050, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked303 : Certificate.checkMask projection candidates clauses 7375556146494979966636259655674466875152910118007779896976688744001362577610945939837599232 77371252457588135714357312 cert303 = true := by
  decide +kernel
/-- The coverage subtree at node 305; `checked305` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert305 : Certificate 306 1228 1807 := (.reject ⟨1051, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked305 : Certificate.checkMask projection candidates clauses 7375556146494979966636259655674466875152910118007779896976688744001362577610945939837599296 77371252529645729752285184 cert305 = true := by
  decide +kernel
/-- The coverage subtree at node 307; `checked307` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert307 : Certificate 306 1228 1807 := (.reject ⟨1055, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked307 : Certificate.checkMask projection candidates clauses 7375556146494979966636259655674466875152910118007779896976688744001362577683003533875527232 77371252457588135714357280 cert307 = true := by
  decide +kernel
/-- The coverage subtree at node 309; `checked309` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert309 : Certificate 306 1228 1807 := (.reject ⟨1056, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked309 : Certificate.checkMask projection candidates clauses 7375556146494979966636259655674466875152910118007779896976688744001362577683003533875527264 28269553036454149273332760011886696253239742350087274582403287356396273664 cert309 = true := by
  decide +kernel
/-- The coverage subtree at node 311; `checked311` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert311 : Certificate 306 1228 1807 := (.reject ⟨1118, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked311 : Certificate.checkMask projection candidates clauses 7375556146494979994905812692128616148485670129894476150216431094011265907628702754557443680 77371326244564430552563712 cert311 = true := by
  decide +kernel
/-- The coverage subtree at node 313; `checked313` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert313 : Certificate 306 1228 1807 := (.reject ⟨1135, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked313 : Certificate.checkMask projection candidates clauses 7375556146494979994905812692128616148485670129894476150216431094011265981415679049395650144 118571099379011784113736688648896417641748464297615937653775818481691180465651712 cert313 = true := by
  decide +kernel
/-- The coverage subtree at node 315; `checked315` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert315 : Certificate 306 1228 1807 := (.reject ⟨1178, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked315 : Certificate.checkMask projection candidates clauses 7375556146613551094284824476242352837134566547536224614514047031587670547439782094146944608 14134776518227074636666380005943348126619871175082322917430437746055315456 cert315 = true := by
  decide +kernel
/-- The coverage subtree at node 317; `checked317` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert317 : Certificate 306 1228 1807 := (.reject ⟨1192, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked317 : Certificate.checkMask projection candidates clauses 7375556146613551108419600994469427473800946553479572741133918206592622212412631704487902816 883423532389192164791648750371459257913741948515180731518391236360667136 cert317 = true := by
  decide +kernel
/-- The coverage subtree at node 319; `checked319` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert319 : Certificate 306 1228 1807 := (.reject ⟨1201, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked319 : Certificate.checkMask projection candidates clauses 7375556146613551109303024526858619638592595303851031999047660155030431691473434805134212704 95780971304118053647396689274265576433759330850832384 cert319 = true := by
  decide +kernel
/-- The coverage subtree at node 321; `checked321` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert321 : Certificate 306 1228 1807 := (.reject ⟨860, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked321 : Certificate.checkMask projection candidates clauses 7375556146613551109303024526858619638688376275155150052695056844227326015449606000270687840 77371252457588135714357249 cert321 = true := by
  decide +kernel
/-- The coverage subtree at node 323; `checked323` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert323 : Certificate 306 1228 1807 := (.reject ⟨0, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked323 : Certificate.checkMask projection candidates clauses 7375556146613551109303024526858619638688376275155150052695056844227326015449606000270687841 7237005577332262213973186563042994240829374041602612623718556588630284959744 cert323 = true := by
  decide +kernel
/-- The coverage subtree at node 325; `checked325` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert325 : Certificate 306 1228 1807 := (.reject ⟨1239, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked325 : Certificate.checkMask projection candidates clauses 7375556146613558346308601859120833611874939318149390882069098446762578481548606494841290337 383123885216472214589586756864948548362272916260257792 cert325 = true := by
  decide +kernel
/-- The coverage subtree at node 327; `checked327` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert327 : Certificate 306 1228 1807 := (.reject ⟨1263, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked327 : Certificate.checkMask projection candidates clauses 7375556146613558346308601859120833612258063203365863096658685203550155777453291275387190881 5192296935906080086118632043577344 cert327 = true := by
  decide +kernel
/-- The coverage subtree at node 329; `checked329` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert329 : Certificate 306 1228 1807 := (.reject ⟨1265, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked329 : Certificate.checkMask projection candidates clauses 7375556146613558346308601859120833612258063203365863096663877500408690605081821771716410977 3450873173395281893717377931138512726225554563456445735169397826256896 cert329 = true := by
  decide +kernel
/-- The coverage subtree at node 334; `checked334` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert334 : Certificate 306 1228 1807 := (.reject ⟨64, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked334 : Certificate.checkMask projection candidates clauses 7375556146613558346312052732294228894151780581297001609390103054894775798359403033828310625 59285549689505892056868344324448208820874274684103833982881468391465595650981888 cert334 = true := by
  decide +kernel
/-- The coverage subtree at node 340; `checked340` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert340 : Certificate 306 1228 1807 := (.reject ⟨87, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked340 : Certificate.checkMask projection candidates clauses 7375556146613558346312052732294228894151780581297001651925398920012083731281228962799337057 59285549689539591990202282624191542589776562830115895419425023134992312523899136 cert340 = true := by
  decide +kernel
/-- The coverage subtree at node 343; `checked343` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert343 : Certificate 306 1228 1807 := (.reject ⟨116, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked343 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710066409586273 59285549689512632043535131984396875574689543199442258275002482562511211077910784 cert343 = true := by
  decide +kernel
/-- The coverage subtree at node 372; `checked372` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert372 : Certificate 306 1228 1807 := (.reject ⟨736, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked372 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557069921 8148641471470956556477180437757859342982237832369333768494552102325220161189850690987835776 cert372 = true := by
  decide +kernel
/-- The coverage subtree at node 374; `checked374` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert374 : Certificate 306 1228 1807 := (.reject ⟨74, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked374 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557332065 8148641471470956556477180437757859342982237832369333768494552102325220161189850690988097920 cert374 = true := by
  decide +kernel
/-- The coverage subtree at node 380; `checked380` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert380 : Certificate 306 1228 1807 := (.reject ⟨941, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked380 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557856353 8148641957138179612909448167623336073381899358207223921600387215363151391132415551735939456 cert380 = true := by
  decide +kernel
/-- The coverage subtree at node 382; `checked382` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert382 : Certificate 306 1228 1807 := (.reject ⟨946, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked382 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557175849084967544135353155169 8148641957138179612909448167623336122421756665915667389067492084153702453818233394815910272 cert382 = true := by
  decide +kernel
/-- The coverage subtree at node 404; `checked404` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert404 : Certificate 306 1228 1807 := (.reject ⟨1732, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked404 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896093831432556020532139023177425985742960767196045228424801 57037560755229521757970496053203090047515479537469978080947536455526217822380744966774276480 cert404 = true := by
  decide +kernel
/-- The coverage subtree at node 406; `checked406` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert406 : Certificate 306 1228 1807 := (.reject ⟨172, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked406 : Certificate.checkMask projection candidates clauses 39968131767965335726607210706790946670654926854675512149201424615655843756980583344162782817 24444985133877744377675365038653039470691985238814998070935442765329231510280333550374961536 cert406 = true := by
  decide +kernel
/-- The coverage subtree at node 408; `checked408` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert408 : Certificate 306 1228 1807 := (.reject ⟨1780, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked408 : Certificate.checkMask projection candidates clauses 39968131767965335726607210706790946670654926854675512149367578115128958241093559226697825889 89630136376581299138265627067753140624338973836124958091125783645196318618594132265708634496 cert408 = true := by
  decide +kernel
/-- The coverage subtree at node 427; `checked427` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert427 : Certificate 306 1228 1807 := (.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨215, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨274, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨0, of_decide_eq_true rfl⟩)
(.accept ⟨1, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨9, of_decide_eq_true rfl⟩)
(.accept ⟨10, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨18, of_decide_eq_true rfl⟩)
(.accept ⟨19, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨27, of_decide_eq_true rfl⟩)
(.accept ⟨28, of_decide_eq_true rfl⟩))))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨36, of_decide_eq_true rfl⟩)
(.accept ⟨37, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨45, of_decide_eq_true rfl⟩)
(.accept ⟨46, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨54, of_decide_eq_true rfl⟩)
(.accept ⟨55, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨63, of_decide_eq_true rfl⟩)
(.accept ⟨64, of_decide_eq_true rfl⟩)))))
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨99, of_decide_eq_true rfl⟩)
(.accept ⟨100, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨108, of_decide_eq_true rfl⟩)
(.accept ⟨109, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨117, of_decide_eq_true rfl⟩)
(.accept ⟨118, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨126, of_decide_eq_true rfl⟩)
(.accept ⟨127, of_decide_eq_true rfl⟩))))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨135, of_decide_eq_true rfl⟩)
(.accept ⟨136, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨144, of_decide_eq_true rfl⟩)
(.accept ⟨145, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨153, of_decide_eq_true rfl⟩)
(.accept ⟨154, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨162, of_decide_eq_true rfl⟩)
(.accept ⟨163, of_decide_eq_true rfl⟩))))))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨198, of_decide_eq_true rfl⟩)
(.accept ⟨199, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨207, of_decide_eq_true rfl⟩)
(.accept ⟨208, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨216, of_decide_eq_true rfl⟩)
(.accept ⟨217, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨225, of_decide_eq_true rfl⟩)
(.accept ⟨226, of_decide_eq_true rfl⟩))))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨234, of_decide_eq_true rfl⟩)
(.accept ⟨235, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨243, of_decide_eq_true rfl⟩)
(.accept ⟨244, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨252, of_decide_eq_true rfl⟩)
(.accept ⟨253, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨261, of_decide_eq_true rfl⟩)
(.accept ⟨262, of_decide_eq_true rfl⟩)))))
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨297, of_decide_eq_true rfl⟩)
(.accept ⟨298, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨306, of_decide_eq_true rfl⟩)
(.accept ⟨307, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨315, of_decide_eq_true rfl⟩)
(.accept ⟨316, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨326, of_decide_eq_true rfl⟩)
(.accept ⟨327, of_decide_eq_true rfl⟩))))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨335, of_decide_eq_true rfl⟩)
(.accept ⟨336, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨344, of_decide_eq_true rfl⟩)
(.accept ⟨345, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨353, of_decide_eq_true rfl⟩)
(.accept ⟨354, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨362, of_decide_eq_true rfl⟩)
(.accept ⟨363, of_decide_eq_true rfl⟩)))))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨274, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨6, of_decide_eq_true rfl⟩)
(.accept ⟨15, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨24, of_decide_eq_true rfl⟩)
(.accept ⟨33, of_decide_eq_true rfl⟩)))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨42, of_decide_eq_true rfl⟩)
(.accept ⟨51, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨60, of_decide_eq_true rfl⟩)
(.accept ⟨69, of_decide_eq_true rfl⟩))))
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨105, of_decide_eq_true rfl⟩)
(.accept ⟨114, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨123, of_decide_eq_true rfl⟩)
(.accept ⟨132, of_decide_eq_true rfl⟩)))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨141, of_decide_eq_true rfl⟩)
(.accept ⟨150, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨159, of_decide_eq_true rfl⟩)
(.accept ⟨168, of_decide_eq_true rfl⟩)))))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨204, of_decide_eq_true rfl⟩)
(.accept ⟨213, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨222, of_decide_eq_true rfl⟩)
(.accept ⟨231, of_decide_eq_true rfl⟩)))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨240, of_decide_eq_true rfl⟩)
(.accept ⟨249, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨258, of_decide_eq_true rfl⟩)
(.accept ⟨267, of_decide_eq_true rfl⟩))))
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨303, of_decide_eq_true rfl⟩)
(.accept ⟨312, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨323, of_decide_eq_true rfl⟩)
(.accept ⟨332, of_decide_eq_true rfl⟩)))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨341, of_decide_eq_true rfl⟩)
(.accept ⟨350, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨359, of_decide_eq_true rfl⟩)
(.accept ⟨368, of_decide_eq_true rfl⟩))))))))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨274, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨72, of_decide_eq_true rfl⟩)
(.accept ⟨73, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨81, of_decide_eq_true rfl⟩)
(.accept ⟨82, of_decide_eq_true rfl⟩)))
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨171, of_decide_eq_true rfl⟩)
(.accept ⟨172, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨180, of_decide_eq_true rfl⟩)
(.accept ⟨181, of_decide_eq_true rfl⟩))))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨270, of_decide_eq_true rfl⟩)
(.accept ⟨271, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨279, of_decide_eq_true rfl⟩)
(.accept ⟨280, of_decide_eq_true rfl⟩)))
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨371, of_decide_eq_true rfl⟩)
(.accept ⟨372, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨380, of_decide_eq_true rfl⟩)
(.accept ⟨381, of_decide_eq_true rfl⟩)))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨274, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.accept ⟨78, of_decide_eq_true rfl⟩)
(.accept ⟨87, of_decide_eq_true rfl⟩))
(.split ⟨280, of_decide_eq_true rfl⟩
(.accept ⟨177, of_decide_eq_true rfl⟩)
(.accept ⟨186, of_decide_eq_true rfl⟩)))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.accept ⟨276, of_decide_eq_true rfl⟩)
(.accept ⟨285, of_decide_eq_true rfl⟩))
(.split ⟨280, of_decide_eq_true rfl⟩
(.accept ⟨377, of_decide_eq_true rfl⟩)
(.accept ⟨386, of_decide_eq_true rfl⟩))))))
(.reject ⟨1042, of_decide_eq_true rfl⟩))
(.reject ⟨1041, of_decide_eq_true rfl⟩)))
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨215, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨274, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨2, of_decide_eq_true rfl⟩)
(.accept ⟨3, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨11, of_decide_eq_true rfl⟩)
(.accept ⟨12, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨20, of_decide_eq_true rfl⟩)
(.accept ⟨21, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨29, of_decide_eq_true rfl⟩)
(.accept ⟨30, of_decide_eq_true rfl⟩))))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨38, of_decide_eq_true rfl⟩)
(.accept ⟨39, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨47, of_decide_eq_true rfl⟩)
(.accept ⟨48, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨56, of_decide_eq_true rfl⟩)
(.accept ⟨57, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨65, of_decide_eq_true rfl⟩)
(.accept ⟨66, of_decide_eq_true rfl⟩)))))
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨101, of_decide_eq_true rfl⟩)
(.accept ⟨102, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨110, of_decide_eq_true rfl⟩)
(.accept ⟨111, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨119, of_decide_eq_true rfl⟩)
(.accept ⟨120, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨128, of_decide_eq_true rfl⟩)
(.accept ⟨129, of_decide_eq_true rfl⟩))))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨137, of_decide_eq_true rfl⟩)
(.accept ⟨138, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨146, of_decide_eq_true rfl⟩)
(.accept ⟨147, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨155, of_decide_eq_true rfl⟩)
(.accept ⟨156, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨164, of_decide_eq_true rfl⟩)
(.accept ⟨165, of_decide_eq_true rfl⟩))))))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨200, of_decide_eq_true rfl⟩)
(.accept ⟨201, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨209, of_decide_eq_true rfl⟩)
(.accept ⟨210, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨218, of_decide_eq_true rfl⟩)
(.accept ⟨219, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨227, of_decide_eq_true rfl⟩)
(.accept ⟨228, of_decide_eq_true rfl⟩))))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨236, of_decide_eq_true rfl⟩)
(.accept ⟨237, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨245, of_decide_eq_true rfl⟩)
(.accept ⟨246, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨254, of_decide_eq_true rfl⟩)
(.accept ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨263, of_decide_eq_true rfl⟩)
(.accept ⟨264, of_decide_eq_true rfl⟩)))))
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨299, of_decide_eq_true rfl⟩)
(.accept ⟨300, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨308, of_decide_eq_true rfl⟩)
(.accept ⟨309, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨317, of_decide_eq_true rfl⟩)
(.accept ⟨318, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨328, of_decide_eq_true rfl⟩)
(.accept ⟨329, of_decide_eq_true rfl⟩))))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨337, of_decide_eq_true rfl⟩)
(.accept ⟨338, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨346, of_decide_eq_true rfl⟩)
(.accept ⟨347, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨355, of_decide_eq_true rfl⟩)
(.accept ⟨356, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨364, of_decide_eq_true rfl⟩)
(.accept ⟨365, of_decide_eq_true rfl⟩)))))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨274, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨7, of_decide_eq_true rfl⟩)
(.accept ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨25, of_decide_eq_true rfl⟩)
(.accept ⟨34, of_decide_eq_true rfl⟩)))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨43, of_decide_eq_true rfl⟩)
(.accept ⟨52, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨61, of_decide_eq_true rfl⟩)
(.accept ⟨70, of_decide_eq_true rfl⟩))))
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨106, of_decide_eq_true rfl⟩)
(.accept ⟨115, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨124, of_decide_eq_true rfl⟩)
(.accept ⟨133, of_decide_eq_true rfl⟩)))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨142, of_decide_eq_true rfl⟩)
(.accept ⟨151, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨160, of_decide_eq_true rfl⟩)
(.accept ⟨169, of_decide_eq_true rfl⟩)))))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨205, of_decide_eq_true rfl⟩)
(.accept ⟨214, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨223, of_decide_eq_true rfl⟩)
(.accept ⟨232, of_decide_eq_true rfl⟩)))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨241, of_decide_eq_true rfl⟩)
(.accept ⟨250, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨259, of_decide_eq_true rfl⟩)
(.accept ⟨268, of_decide_eq_true rfl⟩))))
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨304, of_decide_eq_true rfl⟩)
(.accept ⟨313, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨324, of_decide_eq_true rfl⟩)
(.accept ⟨333, of_decide_eq_true rfl⟩)))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨342, of_decide_eq_true rfl⟩)
(.accept ⟨351, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨360, of_decide_eq_true rfl⟩)
(.accept ⟨369, of_decide_eq_true rfl⟩))))))))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨274, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨74, of_decide_eq_true rfl⟩)
(.accept ⟨75, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨83, of_decide_eq_true rfl⟩)
(.accept ⟨84, of_decide_eq_true rfl⟩)))
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨173, of_decide_eq_true rfl⟩)
(.accept ⟨174, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨182, of_decide_eq_true rfl⟩)
(.accept ⟨183, of_decide_eq_true rfl⟩))))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨272, of_decide_eq_true rfl⟩)
(.accept ⟨273, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨281, of_decide_eq_true rfl⟩)
(.accept ⟨282, of_decide_eq_true rfl⟩)))
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨373, of_decide_eq_true rfl⟩)
(.accept ⟨374, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨382, of_decide_eq_true rfl⟩)
(.accept ⟨383, of_decide_eq_true rfl⟩)))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨274, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.accept ⟨79, of_decide_eq_true rfl⟩)
(.accept ⟨88, of_decide_eq_true rfl⟩))
(.split ⟨280, of_decide_eq_true rfl⟩
(.accept ⟨178, of_decide_eq_true rfl⟩)
(.accept ⟨187, of_decide_eq_true rfl⟩)))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.accept ⟨277, of_decide_eq_true rfl⟩)
(.accept ⟨286, of_decide_eq_true rfl⟩))
(.split ⟨280, of_decide_eq_true rfl⟩
(.accept ⟨378, of_decide_eq_true rfl⟩)
(.accept ⟨387, of_decide_eq_true rfl⟩))))))
(.reject ⟨1042, of_decide_eq_true rfl⟩))
(.reject ⟨1041, of_decide_eq_true rfl⟩)))
(.reject ⟨540, of_decide_eq_true rfl⟩))
(.reject ⟨323, of_decide_eq_true rfl⟩)))
(.split ⟨274, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨215, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨398, of_decide_eq_true rfl⟩)
(.accept ⟨399, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨407, of_decide_eq_true rfl⟩)
(.accept ⟨408, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨479, of_decide_eq_true rfl⟩)
(.accept ⟨480, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨488, of_decide_eq_true rfl⟩)
(.accept ⟨489, of_decide_eq_true rfl⟩))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨404, of_decide_eq_true rfl⟩)
(.accept ⟨413, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨485, of_decide_eq_true rfl⟩)
(.accept ⟨494, of_decide_eq_true rfl⟩)))))
(.reject ⟨429, of_decide_eq_true rfl⟩))
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨416, of_decide_eq_true rfl⟩)
(.accept ⟨417, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨425, of_decide_eq_true rfl⟩)
(.accept ⟨426, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨434, of_decide_eq_true rfl⟩)
(.accept ⟨435, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨443, of_decide_eq_true rfl⟩)
(.accept ⟨444, of_decide_eq_true rfl⟩))))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨497, of_decide_eq_true rfl⟩)
(.accept ⟨498, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨506, of_decide_eq_true rfl⟩)
(.accept ⟨507, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨515, of_decide_eq_true rfl⟩)
(.accept ⟨516, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨524, of_decide_eq_true rfl⟩)
(.accept ⟨525, of_decide_eq_true rfl⟩)))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨422, of_decide_eq_true rfl⟩)
(.accept ⟨431, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨440, of_decide_eq_true rfl⟩)
(.accept ⟨449, of_decide_eq_true rfl⟩)))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨503, of_decide_eq_true rfl⟩)
(.accept ⟨512, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨521, of_decide_eq_true rfl⟩)
(.accept ⟨530, of_decide_eq_true rfl⟩)))))))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨452, of_decide_eq_true rfl⟩)
(.accept ⟨453, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨461, of_decide_eq_true rfl⟩)
(.accept ⟨462, of_decide_eq_true rfl⟩)))
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨533, of_decide_eq_true rfl⟩)
(.accept ⟨534, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨542, of_decide_eq_true rfl⟩)
(.accept ⟨543, of_decide_eq_true rfl⟩))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.accept ⟨458, of_decide_eq_true rfl⟩)
(.accept ⟨467, of_decide_eq_true rfl⟩))
(.split ⟨280, of_decide_eq_true rfl⟩
(.accept ⟨539, of_decide_eq_true rfl⟩)
(.accept ⟨548, of_decide_eq_true rfl⟩)))))
(.reject ⟨1042, of_decide_eq_true rfl⟩))
(.reject ⟨1041, of_decide_eq_true rfl⟩)))
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨215, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨400, of_decide_eq_true rfl⟩)
(.accept ⟨401, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨409, of_decide_eq_true rfl⟩)
(.accept ⟨410, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨481, of_decide_eq_true rfl⟩)
(.accept ⟨482, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨490, of_decide_eq_true rfl⟩)
(.accept ⟨491, of_decide_eq_true rfl⟩))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨405, of_decide_eq_true rfl⟩)
(.accept ⟨414, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨486, of_decide_eq_true rfl⟩)
(.accept ⟨495, of_decide_eq_true rfl⟩)))))
(.reject ⟨429, of_decide_eq_true rfl⟩))
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨418, of_decide_eq_true rfl⟩)
(.accept ⟨419, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨427, of_decide_eq_true rfl⟩)
(.accept ⟨428, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨436, of_decide_eq_true rfl⟩)
(.accept ⟨437, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨445, of_decide_eq_true rfl⟩)
(.accept ⟨446, of_decide_eq_true rfl⟩))))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨499, of_decide_eq_true rfl⟩)
(.accept ⟨500, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨508, of_decide_eq_true rfl⟩)
(.accept ⟨509, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨517, of_decide_eq_true rfl⟩)
(.accept ⟨518, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨526, of_decide_eq_true rfl⟩)
(.accept ⟨527, of_decide_eq_true rfl⟩)))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨423, of_decide_eq_true rfl⟩)
(.accept ⟨432, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨441, of_decide_eq_true rfl⟩)
(.accept ⟨450, of_decide_eq_true rfl⟩)))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨504, of_decide_eq_true rfl⟩)
(.accept ⟨513, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨522, of_decide_eq_true rfl⟩)
(.accept ⟨531, of_decide_eq_true rfl⟩)))))))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨454, of_decide_eq_true rfl⟩)
(.accept ⟨455, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨463, of_decide_eq_true rfl⟩)
(.accept ⟨464, of_decide_eq_true rfl⟩)))
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨535, of_decide_eq_true rfl⟩)
(.accept ⟨536, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨544, of_decide_eq_true rfl⟩)
(.accept ⟨545, of_decide_eq_true rfl⟩))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.accept ⟨459, of_decide_eq_true rfl⟩)
(.accept ⟨468, of_decide_eq_true rfl⟩))
(.split ⟨280, of_decide_eq_true rfl⟩
(.accept ⟨540, of_decide_eq_true rfl⟩)
(.accept ⟨549, of_decide_eq_true rfl⟩)))))
(.reject ⟨1042, of_decide_eq_true rfl⟩))
(.reject ⟨1041, of_decide_eq_true rfl⟩)))
(.reject ⟨540, of_decide_eq_true rfl⟩))
(.reject ⟨323, of_decide_eq_true rfl⟩)))
(.reject ⟨430, of_decide_eq_true rfl⟩)))
(.reject ⟨997, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked427 : Certificate.checkMask projection candidates clauses 105153283010668890487197472735891047824301915451985472169724072494469159833520333824566541921 24445109464687802165611217921047935960157980307924965738763526753747415401855797849907872154 cert427 = true := by
  decide +kernel
/-- The coverage subtree at node 428; `checked428` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert428 : Certificate 306 1228 1807 := (.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨215, of_decide_eq_true rfl⟩
(.split ⟨274, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨560, of_decide_eq_true rfl⟩)
(.accept ⟨561, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨569, of_decide_eq_true rfl⟩)
(.accept ⟨570, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨587, of_decide_eq_true rfl⟩)
(.accept ⟨588, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨597, of_decide_eq_true rfl⟩)
(.accept ⟨598, of_decide_eq_true rfl⟩))))
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨617, of_decide_eq_true rfl⟩)
(.accept ⟨618, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨626, of_decide_eq_true rfl⟩)
(.accept ⟨627, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨644, of_decide_eq_true rfl⟩)
(.accept ⟨645, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨654, of_decide_eq_true rfl⟩)
(.accept ⟨655, of_decide_eq_true rfl⟩)))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨566, of_decide_eq_true rfl⟩)
(.accept ⟨575, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨594, of_decide_eq_true rfl⟩)
(.accept ⟨604, of_decide_eq_true rfl⟩)))
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨623, of_decide_eq_true rfl⟩)
(.accept ⟨632, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨651, of_decide_eq_true rfl⟩)
(.accept ⟨661, of_decide_eq_true rfl⟩))))))
(.reject ⟨427, of_decide_eq_true rfl⟩))
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨674, of_decide_eq_true rfl⟩)
(.accept ⟨675, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨683, of_decide_eq_true rfl⟩)
(.accept ⟨684, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨692, of_decide_eq_true rfl⟩)
(.accept ⟨693, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨701, of_decide_eq_true rfl⟩)
(.accept ⟨702, of_decide_eq_true rfl⟩))))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨719, of_decide_eq_true rfl⟩)
(.accept ⟨720, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨729, of_decide_eq_true rfl⟩)
(.accept ⟨730, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨739, of_decide_eq_true rfl⟩)
(.accept ⟨740, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨749, of_decide_eq_true rfl⟩)
(.accept ⟨750, of_decide_eq_true rfl⟩)))))
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨769, of_decide_eq_true rfl⟩)
(.accept ⟨770, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨778, of_decide_eq_true rfl⟩)
(.accept ⟨779, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨787, of_decide_eq_true rfl⟩)
(.accept ⟨788, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨798, of_decide_eq_true rfl⟩)
(.accept ⟨799, of_decide_eq_true rfl⟩))))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨818, of_decide_eq_true rfl⟩)
(.accept ⟨819, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨828, of_decide_eq_true rfl⟩)
(.accept ⟨829, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨838, of_decide_eq_true rfl⟩)
(.accept ⟨839, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨850, of_decide_eq_true rfl⟩)
(.accept ⟨851, of_decide_eq_true rfl⟩))))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨680, of_decide_eq_true rfl⟩)
(.accept ⟨689, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨698, of_decide_eq_true rfl⟩)
(.accept ⟨707, of_decide_eq_true rfl⟩)))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨726, of_decide_eq_true rfl⟩)
(.accept ⟨736, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨746, of_decide_eq_true rfl⟩)
(.accept ⟨756, of_decide_eq_true rfl⟩))))
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨775, of_decide_eq_true rfl⟩)
(.accept ⟨784, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨795, of_decide_eq_true rfl⟩)
(.accept ⟨806, of_decide_eq_true rfl⟩)))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨825, of_decide_eq_true rfl⟩)
(.accept ⟨835, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨847, of_decide_eq_true rfl⟩)
(.accept ⟨860, of_decide_eq_true rfl⟩))))))))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨274, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨578, of_decide_eq_true rfl⟩)
(.accept ⟨579, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨607, of_decide_eq_true rfl⟩)
(.accept ⟨608, of_decide_eq_true rfl⟩)))
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨635, of_decide_eq_true rfl⟩)
(.accept ⟨636, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨664, of_decide_eq_true rfl⟩)
(.accept ⟨665, of_decide_eq_true rfl⟩))))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨710, of_decide_eq_true rfl⟩)
(.accept ⟨711, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨759, of_decide_eq_true rfl⟩)
(.accept ⟨760, of_decide_eq_true rfl⟩)))
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨809, of_decide_eq_true rfl⟩)
(.accept ⟨810, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨863, of_decide_eq_true rfl⟩)
(.accept ⟨864, of_decide_eq_true rfl⟩)))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨274, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.accept ⟨584, of_decide_eq_true rfl⟩)
(.accept ⟨614, of_decide_eq_true rfl⟩))
(.split ⟨116, of_decide_eq_true rfl⟩
(.accept ⟨641, of_decide_eq_true rfl⟩)
(.accept ⟨671, of_decide_eq_true rfl⟩)))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.accept ⟨716, of_decide_eq_true rfl⟩)
(.accept ⟨766, of_decide_eq_true rfl⟩))
(.split ⟨116, of_decide_eq_true rfl⟩
(.accept ⟨815, of_decide_eq_true rfl⟩)
(.accept ⟨870, of_decide_eq_true rfl⟩))))))
(.reject ⟨1042, of_decide_eq_true rfl⟩))
(.reject ⟨1041, of_decide_eq_true rfl⟩)))
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨215, of_decide_eq_true rfl⟩
(.split ⟨274, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨562, of_decide_eq_true rfl⟩)
(.accept ⟨563, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨571, of_decide_eq_true rfl⟩)
(.accept ⟨572, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨589, of_decide_eq_true rfl⟩)
(.accept ⟨590, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨599, of_decide_eq_true rfl⟩)
(.accept ⟨600, of_decide_eq_true rfl⟩))))
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨619, of_decide_eq_true rfl⟩)
(.accept ⟨620, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨628, of_decide_eq_true rfl⟩)
(.accept ⟨629, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨646, of_decide_eq_true rfl⟩)
(.accept ⟨647, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨656, of_decide_eq_true rfl⟩)
(.accept ⟨657, of_decide_eq_true rfl⟩)))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨567, of_decide_eq_true rfl⟩)
(.accept ⟨576, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨595, of_decide_eq_true rfl⟩)
(.accept ⟨605, of_decide_eq_true rfl⟩)))
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨624, of_decide_eq_true rfl⟩)
(.accept ⟨633, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨652, of_decide_eq_true rfl⟩)
(.accept ⟨662, of_decide_eq_true rfl⟩))))))
(.reject ⟨427, of_decide_eq_true rfl⟩))
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨676, of_decide_eq_true rfl⟩)
(.accept ⟨677, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨685, of_decide_eq_true rfl⟩)
(.accept ⟨686, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨694, of_decide_eq_true rfl⟩)
(.accept ⟨695, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨703, of_decide_eq_true rfl⟩)
(.accept ⟨704, of_decide_eq_true rfl⟩))))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨721, of_decide_eq_true rfl⟩)
(.accept ⟨722, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨731, of_decide_eq_true rfl⟩)
(.accept ⟨732, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨741, of_decide_eq_true rfl⟩)
(.accept ⟨742, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨751, of_decide_eq_true rfl⟩)
(.accept ⟨752, of_decide_eq_true rfl⟩)))))
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨771, of_decide_eq_true rfl⟩)
(.accept ⟨772, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨780, of_decide_eq_true rfl⟩)
(.accept ⟨781, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨789, of_decide_eq_true rfl⟩)
(.accept ⟨790, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨800, of_decide_eq_true rfl⟩)
(.accept ⟨801, of_decide_eq_true rfl⟩))))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨820, of_decide_eq_true rfl⟩)
(.accept ⟨821, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨830, of_decide_eq_true rfl⟩)
(.accept ⟨831, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨840, of_decide_eq_true rfl⟩)
(.accept ⟨841, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨852, of_decide_eq_true rfl⟩)
(.accept ⟨853, of_decide_eq_true rfl⟩))))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨681, of_decide_eq_true rfl⟩)
(.accept ⟨690, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨699, of_decide_eq_true rfl⟩)
(.accept ⟨708, of_decide_eq_true rfl⟩)))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨727, of_decide_eq_true rfl⟩)
(.accept ⟨737, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨747, of_decide_eq_true rfl⟩)
(.accept ⟨757, of_decide_eq_true rfl⟩))))
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨776, of_decide_eq_true rfl⟩)
(.accept ⟨785, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨796, of_decide_eq_true rfl⟩)
(.accept ⟨807, of_decide_eq_true rfl⟩)))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨826, of_decide_eq_true rfl⟩)
(.accept ⟨836, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨848, of_decide_eq_true rfl⟩)
(.accept ⟨861, of_decide_eq_true rfl⟩))))))))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨274, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨580, of_decide_eq_true rfl⟩)
(.accept ⟨581, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨609, of_decide_eq_true rfl⟩)
(.accept ⟨610, of_decide_eq_true rfl⟩)))
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨637, of_decide_eq_true rfl⟩)
(.accept ⟨638, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨666, of_decide_eq_true rfl⟩)
(.accept ⟨667, of_decide_eq_true rfl⟩))))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨712, of_decide_eq_true rfl⟩)
(.accept ⟨713, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨761, of_decide_eq_true rfl⟩)
(.accept ⟨762, of_decide_eq_true rfl⟩)))
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨811, of_decide_eq_true rfl⟩)
(.accept ⟨812, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨865, of_decide_eq_true rfl⟩)
(.accept ⟨866, of_decide_eq_true rfl⟩)))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨274, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.accept ⟨585, of_decide_eq_true rfl⟩)
(.accept ⟨615, of_decide_eq_true rfl⟩))
(.split ⟨116, of_decide_eq_true rfl⟩
(.accept ⟨642, of_decide_eq_true rfl⟩)
(.accept ⟨672, of_decide_eq_true rfl⟩)))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.accept ⟨717, of_decide_eq_true rfl⟩)
(.accept ⟨767, of_decide_eq_true rfl⟩))
(.split ⟨116, of_decide_eq_true rfl⟩
(.accept ⟨816, of_decide_eq_true rfl⟩)
(.accept ⟨871, of_decide_eq_true rfl⟩))))))
(.reject ⟨1042, of_decide_eq_true rfl⟩))
(.reject ⟨1041, of_decide_eq_true rfl⟩)))
(.reject ⟨540, of_decide_eq_true rfl⟩))
(.reject ⟨323, of_decide_eq_true rfl⟩)))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨274, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨215, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨873, of_decide_eq_true rfl⟩)
(.accept ⟨874, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨882, of_decide_eq_true rfl⟩)
(.accept ⟨883, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨900, of_decide_eq_true rfl⟩)
(.accept ⟨901, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨910, of_decide_eq_true rfl⟩)
(.accept ⟨911, of_decide_eq_true rfl⟩))))
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨930, of_decide_eq_true rfl⟩)
(.accept ⟨931, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨939, of_decide_eq_true rfl⟩)
(.accept ⟨940, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨957, of_decide_eq_true rfl⟩)
(.accept ⟨958, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨967, of_decide_eq_true rfl⟩)
(.accept ⟨968, of_decide_eq_true rfl⟩)))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨879, of_decide_eq_true rfl⟩)
(.accept ⟨888, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨907, of_decide_eq_true rfl⟩)
(.accept ⟨917, of_decide_eq_true rfl⟩)))
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨936, of_decide_eq_true rfl⟩)
(.accept ⟨945, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨964, of_decide_eq_true rfl⟩)
(.accept ⟨974, of_decide_eq_true rfl⟩))))))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨891, of_decide_eq_true rfl⟩)
(.accept ⟨892, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨920, of_decide_eq_true rfl⟩)
(.accept ⟨921, of_decide_eq_true rfl⟩)))
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨948, of_decide_eq_true rfl⟩)
(.accept ⟨949, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨977, of_decide_eq_true rfl⟩)
(.accept ⟨978, of_decide_eq_true rfl⟩))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.accept ⟨897, of_decide_eq_true rfl⟩)
(.accept ⟨927, of_decide_eq_true rfl⟩))
(.split ⟨116, of_decide_eq_true rfl⟩
(.accept ⟨954, of_decide_eq_true rfl⟩)
(.accept ⟨984, of_decide_eq_true rfl⟩)))))
(.reject ⟨1041, of_decide_eq_true rfl⟩)))
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨215, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨875, of_decide_eq_true rfl⟩)
(.accept ⟨876, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨884, of_decide_eq_true rfl⟩)
(.accept ⟨885, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨902, of_decide_eq_true rfl⟩)
(.accept ⟨903, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨912, of_decide_eq_true rfl⟩)
(.accept ⟨913, of_decide_eq_true rfl⟩))))
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨932, of_decide_eq_true rfl⟩)
(.accept ⟨933, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨941, of_decide_eq_true rfl⟩)
(.accept ⟨942, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨959, of_decide_eq_true rfl⟩)
(.accept ⟨960, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨969, of_decide_eq_true rfl⟩)
(.accept ⟨970, of_decide_eq_true rfl⟩)))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨880, of_decide_eq_true rfl⟩)
(.accept ⟨889, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨908, of_decide_eq_true rfl⟩)
(.accept ⟨918, of_decide_eq_true rfl⟩)))
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨937, of_decide_eq_true rfl⟩)
(.accept ⟨946, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨965, of_decide_eq_true rfl⟩)
(.accept ⟨975, of_decide_eq_true rfl⟩))))))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨893, of_decide_eq_true rfl⟩)
(.accept ⟨894, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨922, of_decide_eq_true rfl⟩)
(.accept ⟨923, of_decide_eq_true rfl⟩)))
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨950, of_decide_eq_true rfl⟩)
(.accept ⟨951, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨979, of_decide_eq_true rfl⟩)
(.accept ⟨980, of_decide_eq_true rfl⟩))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.accept ⟨898, of_decide_eq_true rfl⟩)
(.accept ⟨928, of_decide_eq_true rfl⟩))
(.split ⟨116, of_decide_eq_true rfl⟩
(.accept ⟨955, of_decide_eq_true rfl⟩)
(.accept ⟨985, of_decide_eq_true rfl⟩)))))
(.reject ⟨1041, of_decide_eq_true rfl⟩)))
(.reject ⟨540, of_decide_eq_true rfl⟩))
(.reject ⟨323, of_decide_eq_true rfl⟩)))
(.reject ⟨430, of_decide_eq_true rfl⟩))
(.reject ⟨429, of_decide_eq_true rfl⟩)))
(.reject ⟨428, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked428 : Certificate.checkMask projection candidates clauses 105153283010668890487197472735891047824301915451985472169724072494469159833520333824566541923 24445109464687802165611217921047935960157980307924965738763526753747415401855797849907872152 cert428 = true := by
  decide +kernel
/-- The coverage subtree at node 426; `checked426` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert426 : Certificate 306 1228 1807 := .split ⟨1, of_decide_eq_true rfl⟩ cert427 cert428
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked426 : Certificate.checkMask projection candidates clauses 105153283010668890487197472735891047824301915451985472169724072494469159833520333824566541921 24445109464687802165611217921047935960157980307924965738763526753747415401855797849907872152 cert426 = true := by
  exact Certificate.checkMask_split projection candidates clauses 105153283010668890487197472735891047824301915451985472169724072494469159833520333824566541921 24445109464687802165611217921047935960157980307924965738763526753747415401855797849907872152 105153283010668890487197472735891047824301915451985472169724072494469159833520333824566541923 24445109464687802165611217921047935960157980307924965738763526753747415401855797849907872154 ⟨1, of_decide_eq_true rfl⟩ cert427 cert428 (by decide +kernel) checked427 checked428
/-- The coverage subtree at node 429; `checked429` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert429 : Certificate 306 1228 1807 := (.split ⟨215, of_decide_eq_true rfl⟩
(.reject ⟨5, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨6, of_decide_eq_true rfl⟩)
(.split ⟨280, of_decide_eq_true rfl⟩
(.reject ⟨7, of_decide_eq_true rfl⟩)
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨274, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨90, of_decide_eq_true rfl⟩)
(.accept ⟨91, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨189, of_decide_eq_true rfl⟩)
(.accept ⟨190, of_decide_eq_true rfl⟩)))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨288, of_decide_eq_true rfl⟩)
(.accept ⟨289, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨389, of_decide_eq_true rfl⟩)
(.accept ⟨390, of_decide_eq_true rfl⟩))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨274, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.accept ⟨96, of_decide_eq_true rfl⟩)
(.accept ⟨195, of_decide_eq_true rfl⟩))
(.split ⟨17, of_decide_eq_true rfl⟩
(.accept ⟨294, of_decide_eq_true rfl⟩)
(.accept ⟨395, of_decide_eq_true rfl⟩)))))
(.split ⟨274, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨470, of_decide_eq_true rfl⟩)
(.accept ⟨471, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨551, of_decide_eq_true rfl⟩)
(.accept ⟨552, of_decide_eq_true rfl⟩)))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.accept ⟨476, of_decide_eq_true rfl⟩)
(.accept ⟨557, of_decide_eq_true rfl⟩))))
(.reject ⟨430, of_decide_eq_true rfl⟩)))
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨274, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨92, of_decide_eq_true rfl⟩)
(.accept ⟨93, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨191, of_decide_eq_true rfl⟩)
(.accept ⟨192, of_decide_eq_true rfl⟩)))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨290, of_decide_eq_true rfl⟩)
(.accept ⟨291, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨391, of_decide_eq_true rfl⟩)
(.accept ⟨392, of_decide_eq_true rfl⟩))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨274, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.accept ⟨97, of_decide_eq_true rfl⟩)
(.accept ⟨196, of_decide_eq_true rfl⟩))
(.split ⟨17, of_decide_eq_true rfl⟩
(.accept ⟨295, of_decide_eq_true rfl⟩)
(.accept ⟨396, of_decide_eq_true rfl⟩)))))
(.split ⟨274, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨472, of_decide_eq_true rfl⟩)
(.accept ⟨473, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨553, of_decide_eq_true rfl⟩)
(.accept ⟨554, of_decide_eq_true rfl⟩)))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.accept ⟨477, of_decide_eq_true rfl⟩)
(.accept ⟨558, of_decide_eq_true rfl⟩))))
(.reject ⟨430, of_decide_eq_true rfl⟩)))
(.reject ⟨540, of_decide_eq_true rfl⟩))
(.reject ⟨323, of_decide_eq_true rfl⟩)))
(.reject ⟨1041, of_decide_eq_true rfl⟩))
(.reject ⟨997, of_decide_eq_true rfl⟩))
(.reject ⟨428, of_decide_eq_true rfl⟩)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked429 : Certificate.checkMask projection candidates clauses 105153283010668890487197472735891047824301915451985472169724072494469159833520333824566541929 24445109464687802165611217921047935960157980307924965738763526753747415401855797849907872144 cert429 = true := by
  decide +kernel
/-- The coverage subtree at node 425; `checked425` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert425 : Certificate 306 1228 1807 := .split ⟨3, of_decide_eq_true rfl⟩ cert426 cert429
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked425 : Certificate.checkMask projection candidates clauses 105153283010668890487197472735891047824301915451985472169724072494469159833520333824566541921 24445109464687802165611217921047935960157980307924965738763526753747415401855797849907872144 cert425 = true := by
  exact Certificate.checkMask_split projection candidates clauses 105153283010668890487197472735891047824301915451985472169724072494469159833520333824566541921 24445109464687802165611217921047935960157980307924965738763526753747415401855797849907872144 105153283010668890487197472735891047824301915451985472169724072494469159833520333824566541929 24445109464687802165611217921047935960157980307924965738763526753747415401855797849907872152 ⟨3, of_decide_eq_true rfl⟩ cert426 cert429 (by decide +kernel) checked426 checked429
/-- The coverage subtree at node 430; `checked430` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert430 : Certificate 306 1228 1807 := (.reject ⟨1181, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked430 : Certificate.checkMask projection candidates clauses 105153283010668890487197472735891047824301915451985472170388686492361617769972237354706714209 24445109464687802165611217921047935960157980307924965738098912755854957465403894319767699856 cert430 = true := by
  decide +kernel
/-- The coverage subtree at node 424; `checked424` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert424 : Certificate 306 1228 1807 := .split ⟨119, of_decide_eq_true rfl⟩ cert425 cert430
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked424 : Certificate.checkMask projection candidates clauses 105153283010668890487197472735891047824301915451985472169724072494469159833520333824566541921 24445109464687802165611217921047935960157980307924965738098912755854957465403894319767699856 cert424 = true := by
  exact Certificate.checkMask_split projection candidates clauses 105153283010668890487197472735891047824301915451985472169724072494469159833520333824566541921 24445109464687802165611217921047935960157980307924965738098912755854957465403894319767699856 105153283010668890487197472735891047824301915451985472170388686492361617769972237354706714209 24445109464687802165611217921047935960157980307924965738763526753747415401855797849907872144 ⟨119, of_decide_eq_true rfl⟩ cert425 cert430 (by decide +kernel) checked425 checked430
/-- The coverage subtree at node 431; `checked431` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert431 : Certificate 306 1228 1807 := (.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨396, of_decide_eq_true rfl⟩)
(.split ⟨274, of_decide_eq_true rfl⟩
(.reject ⟨397, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨401, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨402, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨215, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨321, of_decide_eq_true rfl⟩)
(.accept ⟨322, of_decide_eq_true rfl⟩))
(.reject ⟨997, of_decide_eq_true rfl⟩))
(.reject ⟨391, of_decide_eq_true rfl⟩))
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨793, of_decide_eq_true rfl⟩)
(.accept ⟨794, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨804, of_decide_eq_true rfl⟩)
(.accept ⟨805, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨845, of_decide_eq_true rfl⟩)
(.accept ⟨846, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨857, of_decide_eq_true rfl⟩)
(.accept ⟨858, of_decide_eq_true rfl⟩)))))
(.reject ⟨1042, of_decide_eq_true rfl⟩))
(.reject ⟨540, of_decide_eq_true rfl⟩))
(.reject ⟨429, of_decide_eq_true rfl⟩)))
(.reject ⟨323, of_decide_eq_true rfl⟩)))
(.reject ⟨7, of_decide_eq_true rfl⟩))
(.reject ⟨399, of_decide_eq_true rfl⟩))
(.reject ⟨398, of_decide_eq_true rfl⟩))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked431 : Certificate.checkMask projection candidates clauses 105153283010668890487197472735891047824301915451985472169724072494473995536798792341265366625 24445109464687802165611217921047935960157980307924965738098912755850121762125435803068875152 cert431 = true := by
  decide +kernel
/-- The coverage subtree at node 423; `checked423` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert423 : Certificate 306 1228 1807 := .split ⟨82, of_decide_eq_true rfl⟩ cert424 cert431
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked423 : Certificate.checkMask projection candidates clauses 105153283010668890487197472735891047824301915451985472169724072494469159833520333824566541921 24445109464687802165611217921047935960157980307924965738098912755850121762125435803068875152 cert423 = true := by
  exact Certificate.checkMask_split projection candidates clauses 105153283010668890487197472735891047824301915451985472169724072494469159833520333824566541921 24445109464687802165611217921047935960157980307924965738098912755850121762125435803068875152 105153283010668890487197472735891047824301915451985472169724072494473995536798792341265366625 24445109464687802165611217921047935960157980307924965738098912755854957465403894319767699856 ⟨82, of_decide_eq_true rfl⟩ cert424 cert431 (by decide +kernel) checked424 checked431
/-- The coverage subtree at node 432; `checked432` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert432 : Certificate 306 1228 1807 := (.reject ⟨919, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked432 : Certificate.checkMask projection candidates clauses 105153407341477992933858011581453084529511940566023171506653432610463383123394586957910425185 24444985133878699718950679075485899254947955193887266401169552639855898472251182669724991888 cert432 = true := by
  decide +kernel
/-- The coverage subtree at node 422; `checked422` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert422 : Certificate 306 1228 1807 := .split ⟨286, of_decide_eq_true rfl⟩ cert423 cert432
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked422 : Certificate.checkMask projection candidates clauses 105153283010668890487197472735891047824301915451985472169724072494469159833520333824566541921 24444985133878699718950679075485899254947955193887266401169552639855898472251182669724991888 cert422 = true := by
  exact Certificate.checkMask_split projection candidates clauses 105153283010668890487197472735891047824301915451985472169724072494469159833520333824566541921 24444985133878699718950679075485899254947955193887266401169552639855898472251182669724991888 105153407341477992933858011581453084529511940566023171506653432610463383123394586957910425185 24445109464687802165611217921047935960157980307924965738098912755850121762125435803068875152 ⟨286, of_decide_eq_true rfl⟩ cert423 cert432 (by decide +kernel) checked423 checked432
/-- The coverage subtree at node 433; `checked433` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert433 : Certificate 306 1228 1807 := (.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1204, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.reject ⟨1206, of_decide_eq_true rfl⟩)
(.split ⟨274, of_decide_eq_true rfl⟩
(.reject ⟨1210, of_decide_eq_true rfl⟩)
(.split ⟨280, of_decide_eq_true rfl⟩
(.reject ⟨1211, of_decide_eq_true rfl⟩)
(.split ⟨82, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨286, of_decide_eq_true rfl⟩
(.reject ⟨1212, of_decide_eq_true rfl⟩)
(.split ⟨298, of_decide_eq_true rfl⟩
(.reject ⟨1213, of_decide_eq_true rfl⟩)
(.split ⟨228, of_decide_eq_true rfl⟩
(.reject ⟨1431, of_decide_eq_true rfl⟩)
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨215, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨988, of_decide_eq_true rfl⟩)
(.accept ⟨989, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨997, of_decide_eq_true rfl⟩)
(.accept ⟨998, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1006, of_decide_eq_true rfl⟩)
(.accept ⟨1007, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1015, of_decide_eq_true rfl⟩)
(.accept ⟨1016, of_decide_eq_true rfl⟩))))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1042, of_decide_eq_true rfl⟩)
(.accept ⟨1043, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1052, of_decide_eq_true rfl⟩)
(.accept ⟨1053, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1062, of_decide_eq_true rfl⟩)
(.accept ⟨1063, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1072, of_decide_eq_true rfl⟩)
(.accept ⟨1073, of_decide_eq_true rfl⟩)))))
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1102, of_decide_eq_true rfl⟩)
(.accept ⟨1103, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1111, of_decide_eq_true rfl⟩)
(.accept ⟨1112, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1120, of_decide_eq_true rfl⟩)
(.accept ⟨1121, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1129, of_decide_eq_true rfl⟩)
(.accept ⟨1130, of_decide_eq_true rfl⟩))))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1156, of_decide_eq_true rfl⟩)
(.accept ⟨1157, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1166, of_decide_eq_true rfl⟩)
(.accept ⟨1167, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1176, of_decide_eq_true rfl⟩)
(.accept ⟨1177, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1186, of_decide_eq_true rfl⟩)
(.accept ⟨1187, of_decide_eq_true rfl⟩))))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨994, of_decide_eq_true rfl⟩)
(.accept ⟨1003, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨1012, of_decide_eq_true rfl⟩)
(.accept ⟨1021, of_decide_eq_true rfl⟩)))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨1049, of_decide_eq_true rfl⟩)
(.accept ⟨1059, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨1069, of_decide_eq_true rfl⟩)
(.accept ⟨1079, of_decide_eq_true rfl⟩))))
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨1108, of_decide_eq_true rfl⟩)
(.accept ⟨1117, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨1126, of_decide_eq_true rfl⟩)
(.accept ⟨1135, of_decide_eq_true rfl⟩)))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨1163, of_decide_eq_true rfl⟩)
(.accept ⟨1173, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨1183, of_decide_eq_true rfl⟩)
(.accept ⟨1193, of_decide_eq_true rfl⟩)))))))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1024, of_decide_eq_true rfl⟩)
(.accept ⟨1025, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1082, of_decide_eq_true rfl⟩)
(.accept ⟨1083, of_decide_eq_true rfl⟩)))
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1138, of_decide_eq_true rfl⟩)
(.accept ⟨1139, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1196, of_decide_eq_true rfl⟩)
(.accept ⟨1197, of_decide_eq_true rfl⟩))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.accept ⟨1030, of_decide_eq_true rfl⟩)
(.accept ⟨1089, of_decide_eq_true rfl⟩))
(.split ⟨116, of_decide_eq_true rfl⟩
(.accept ⟨1144, of_decide_eq_true rfl⟩)
(.accept ⟨1203, of_decide_eq_true rfl⟩)))))
(.reject ⟨1042, of_decide_eq_true rfl⟩))
(.reject ⟨1041, of_decide_eq_true rfl⟩)))
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨215, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨990, of_decide_eq_true rfl⟩)
(.accept ⟨991, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨999, of_decide_eq_true rfl⟩)
(.accept ⟨1000, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1008, of_decide_eq_true rfl⟩)
(.accept ⟨1009, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1017, of_decide_eq_true rfl⟩)
(.accept ⟨1018, of_decide_eq_true rfl⟩))))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1044, of_decide_eq_true rfl⟩)
(.accept ⟨1045, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1054, of_decide_eq_true rfl⟩)
(.accept ⟨1055, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1064, of_decide_eq_true rfl⟩)
(.accept ⟨1065, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1074, of_decide_eq_true rfl⟩)
(.accept ⟨1075, of_decide_eq_true rfl⟩)))))
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1104, of_decide_eq_true rfl⟩)
(.accept ⟨1105, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1113, of_decide_eq_true rfl⟩)
(.accept ⟨1114, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1122, of_decide_eq_true rfl⟩)
(.accept ⟨1123, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1131, of_decide_eq_true rfl⟩)
(.accept ⟨1132, of_decide_eq_true rfl⟩))))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1158, of_decide_eq_true rfl⟩)
(.accept ⟨1159, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1168, of_decide_eq_true rfl⟩)
(.accept ⟨1169, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1178, of_decide_eq_true rfl⟩)
(.accept ⟨1179, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1188, of_decide_eq_true rfl⟩)
(.accept ⟨1189, of_decide_eq_true rfl⟩))))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨995, of_decide_eq_true rfl⟩)
(.accept ⟨1004, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨1013, of_decide_eq_true rfl⟩)
(.accept ⟨1022, of_decide_eq_true rfl⟩)))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨1050, of_decide_eq_true rfl⟩)
(.accept ⟨1060, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨1070, of_decide_eq_true rfl⟩)
(.accept ⟨1080, of_decide_eq_true rfl⟩))))
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨1109, of_decide_eq_true rfl⟩)
(.accept ⟨1118, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨1127, of_decide_eq_true rfl⟩)
(.accept ⟨1136, of_decide_eq_true rfl⟩)))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨1164, of_decide_eq_true rfl⟩)
(.accept ⟨1174, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨1184, of_decide_eq_true rfl⟩)
(.accept ⟨1194, of_decide_eq_true rfl⟩)))))))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1026, of_decide_eq_true rfl⟩)
(.accept ⟨1027, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1084, of_decide_eq_true rfl⟩)
(.accept ⟨1085, of_decide_eq_true rfl⟩)))
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1140, of_decide_eq_true rfl⟩)
(.accept ⟨1141, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1198, of_decide_eq_true rfl⟩)
(.accept ⟨1199, of_decide_eq_true rfl⟩))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.accept ⟨1031, of_decide_eq_true rfl⟩)
(.accept ⟨1090, of_decide_eq_true rfl⟩))
(.split ⟨116, of_decide_eq_true rfl⟩
(.accept ⟨1145, of_decide_eq_true rfl⟩)
(.accept ⟨1204, of_decide_eq_true rfl⟩)))))
(.reject ⟨1042, of_decide_eq_true rfl⟩))
(.reject ⟨1041, of_decide_eq_true rfl⟩)))
(.reject ⟨540, of_decide_eq_true rfl⟩))
(.reject ⟨323, of_decide_eq_true rfl⟩)))
(.split ⟨215, of_decide_eq_true rfl⟩
(.reject ⟨5, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨6, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1033, of_decide_eq_true rfl⟩)
(.accept ⟨1034, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1092, of_decide_eq_true rfl⟩)
(.accept ⟨1093, of_decide_eq_true rfl⟩)))
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1147, of_decide_eq_true rfl⟩)
(.accept ⟨1148, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1206, of_decide_eq_true rfl⟩)
(.accept ⟨1207, of_decide_eq_true rfl⟩))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.accept ⟨1039, of_decide_eq_true rfl⟩)
(.accept ⟨1099, of_decide_eq_true rfl⟩))
(.split ⟨116, of_decide_eq_true rfl⟩
(.accept ⟨1153, of_decide_eq_true rfl⟩)
(.accept ⟨1213, of_decide_eq_true rfl⟩)))))
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1035, of_decide_eq_true rfl⟩)
(.accept ⟨1036, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1094, of_decide_eq_true rfl⟩)
(.accept ⟨1095, of_decide_eq_true rfl⟩)))
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1149, of_decide_eq_true rfl⟩)
(.accept ⟨1150, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1208, of_decide_eq_true rfl⟩)
(.accept ⟨1209, of_decide_eq_true rfl⟩))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.accept ⟨1040, of_decide_eq_true rfl⟩)
(.accept ⟨1100, of_decide_eq_true rfl⟩))
(.split ⟨116, of_decide_eq_true rfl⟩
(.accept ⟨1154, of_decide_eq_true rfl⟩)
(.accept ⟨1214, of_decide_eq_true rfl⟩)))))
(.reject ⟨540, of_decide_eq_true rfl⟩))
(.reject ⟨323, of_decide_eq_true rfl⟩)))
(.reject ⟨1041, of_decide_eq_true rfl⟩))))))))
(.reject ⟨1181, of_decide_eq_true rfl⟩))
(.reject ⟨399, of_decide_eq_true rfl⟩))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked433 : Certificate.checkMask projection candidates clauses 105153283010668890543736578808799346370967435475758864676203557194488966493411732265930374753 24444985133878699662411573002577600708282435170113873894690067939836091812359784228361159056 cert433 = true := by
  decide +kernel
/-- The coverage subtree at node 421; `checked421` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert421 : Certificate 306 1228 1807 := .split ⟨245, of_decide_eq_true rfl⟩ cert422 cert433
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked421 : Certificate.checkMask projection candidates clauses 105153283010668890487197472735891047824301915451985472169724072494469159833520333824566541921 24444985133878699662411573002577600708282435170113873894690067939836091812359784228361159056 cert421 = true := by
  exact Certificate.checkMask_split projection candidates clauses 105153283010668890487197472735891047824301915451985472169724072494469159833520333824566541921 24444985133878699662411573002577600708282435170113873894690067939836091812359784228361159056 105153283010668890543736578808799346370967435475758864676203557194488966493411732265930374753 24444985133878699718950679075485899254947955193887266401169552639855898472251182669724991888 ⟨245, of_decide_eq_true rfl⟩ cert422 cert433 (by decide +kernel) checked422 checked433
/-- The coverage subtree at node 434; `checked434` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert434 : Certificate 306 1228 1807 := (.reject ⟨204, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked434 : Certificate.checkMask projection candidates clauses 105153283010668890487197472735891047824301915451985472169724072494469159833520351416752586337 24444985133878699662411573002577600708282435170113873894690067939836091812359766636175114640 cert434 = true := by
  decide +kernel
/-- The coverage subtree at node 420; `checked420` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert420 : Certificate 306 1228 1807 := .split ⟨44, of_decide_eq_true rfl⟩ cert421 cert434
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked420 : Certificate.checkMask projection candidates clauses 105153283010668890487197472735891047824301915451985472169724072494469159833520333824566541921 24444985133878699662411573002577600708282435170113873894690067939836091812359766636175114640 cert420 = true := by
  exact Certificate.checkMask_split projection candidates clauses 105153283010668890487197472735891047824301915451985472169724072494469159833520333824566541921 24444985133878699662411573002577600708282435170113873894690067939836091812359766636175114640 105153283010668890487197472735891047824301915451985472169724072494469159833520351416752586337 24444985133878699662411573002577600708282435170113873894690067939836091812359784228361159056 ⟨44, of_decide_eq_true rfl⟩ cert421 cert434 (by decide +kernel) checked421 checked434
/-- The coverage subtree at node 435; `checked435` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert435 : Certificate 306 1228 1807 := (.reject ⟨247, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked435 : Certificate.checkMask projection candidates clauses 105153283010668890487197472735891047824301915463403453711371751542935447589116294915628514913 24444985133878699662411573002577600708282435158695892353042388891369804056763805545113141648 cert435 = true := by
  decide +kernel
/-- The coverage subtree at node 419; `checked419` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert419 : Certificate 306 1228 1807 := .split ⟨153, of_decide_eq_true rfl⟩ cert420 cert435
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked419 : Certificate.checkMask projection candidates clauses 105153283010668890487197472735891047824301915451985472169724072494469159833520333824566541921 24444985133878699662411573002577600708282435158695892353042388891369804056763805545113141648 cert419 = true := by
  exact Certificate.checkMask_split projection candidates clauses 105153283010668890487197472735891047824301915451985472169724072494469159833520333824566541921 24444985133878699662411573002577600708282435158695892353042388891369804056763805545113141648 105153283010668890487197472735891047824301915463403453711371751542935447589116294915628514913 24444985133878699662411573002577600708282435170113873894690067939836091812359766636175114640 ⟨153, of_decide_eq_true rfl⟩ cert420 cert435 (by decide +kernel) checked420 checked435
/-- The coverage subtree at node 436; `checked436` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert436 : Certificate 306 1228 1807 := (.reject ⟨254, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked436 : Certificate.checkMask projection candidates clauses 105153283010668890487197472735891047824301915451985472169724072495707099872805714099465666145 24444985133878699662411573002577600708282435158695892353042388890131864017478425270214017424 cert436 = true := by
  decide +kernel
/-- The coverage subtree at node 418; `checked418` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert418 : Certificate 306 1228 1807 := .split ⟨90, of_decide_eq_true rfl⟩ cert419 cert436
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked418 : Certificate.checkMask projection candidates clauses 105153283010668890487197472735891047824301915451985472169724072494469159833520333824566541921 24444985133878699662411573002577600708282435158695892353042388890131864017478425270214017424 cert418 = true := by
  exact Certificate.checkMask_split projection candidates clauses 105153283010668890487197472735891047824301915451985472169724072494469159833520333824566541921 24444985133878699662411573002577600708282435158695892353042388890131864017478425270214017424 105153283010668890487197472735891047824301915451985472169724072495707099872805714099465666145 24444985133878699662411573002577600708282435158695892353042388891369804056763805545113141648 ⟨90, of_decide_eq_true rfl⟩ cert419 cert436 (by decide +kernel) checked419 checked436
/-- The coverage subtree at node 437; `checked437` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert437 : Certificate 306 1228 1807 := (.split ⟨3, of_decide_eq_true rfl⟩
(.reject ⟨279, of_decide_eq_true rfl⟩)
(.split ⟨215, of_decide_eq_true rfl⟩
(.reject ⟨5, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨6, of_decide_eq_true rfl⟩)
(.split ⟨280, of_decide_eq_true rfl⟩
(.reject ⟨7, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨280, of_decide_eq_true rfl⟩)
(.split ⟨245, of_decide_eq_true rfl⟩
(.reject ⟨283, of_decide_eq_true rfl⟩)
(.split ⟨292, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨297, of_decide_eq_true rfl⟩
(.reject ⟨285, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨400, of_decide_eq_true rfl⟩)
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨997, of_decide_eq_true rfl⟩)
(.split ⟨274, of_decide_eq_true rfl⟩
(.reject ⟨427, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.reject ⟨1206, of_decide_eq_true rfl⟩)
(.split ⟨286, of_decide_eq_true rfl⟩
(.reject ⟨1212, of_decide_eq_true rfl⟩)
(.split ⟨298, of_decide_eq_true rfl⟩
(.reject ⟨1213, of_decide_eq_true rfl⟩)
(.split ⟨227, of_decide_eq_true rfl⟩
(.reject ⟨1428, of_decide_eq_true rfl⟩)
(.split ⟨228, of_decide_eq_true rfl⟩
(.reject ⟨1431, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨90, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨153, of_decide_eq_true rfl⟩
(.split ⟨82, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1216, of_decide_eq_true rfl⟩)
(.accept ⟨1217, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1218, of_decide_eq_true rfl⟩)
(.accept ⟨1219, of_decide_eq_true rfl⟩))
(.reject ⟨540, of_decide_eq_true rfl⟩))
(.reject ⟨323, of_decide_eq_true rfl⟩)))
(.reject ⟨1181, of_decide_eq_true rfl⟩))
(.reject ⟨390, of_decide_eq_true rfl⟩))
(.reject ⟨159, of_decide_eq_true rfl⟩))
(.reject ⟨235, of_decide_eq_true rfl⟩))
(.reject ⟨234, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.split ⟨82, of_decide_eq_true rfl⟩
(.accept ⟨1223, of_decide_eq_true rfl⟩)
(.reject ⟨401, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.split ⟨82, of_decide_eq_true rfl⟩
(.accept ⟨1224, of_decide_eq_true rfl⟩)
(.accept ⟨1226, of_decide_eq_true rfl⟩))
(.reject ⟨540, of_decide_eq_true rfl⟩))
(.reject ⟨323, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨1041, of_decide_eq_true rfl⟩)))))))))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked437 : Certificate.checkMask projection candidates clauses 105153283010668890487197472735891047824301915451985472169724072494469159833529341023821282913 24444985133878699662411573002577600708282435158695892353042388890131864017469418070959276432 cert437 = true := by
  decide +kernel
/-- The coverage subtree at node 417; `checked417` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert417 : Certificate 306 1228 1807 := .split ⟨53, of_decide_eq_true rfl⟩ cert418 cert437
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked417 : Certificate.checkMask projection candidates clauses 105153283010668890487197472735891047824301915451985472169724072494469159833520333824566541921 24444985133878699662411573002577600708282435158695892353042388890131864017469418070959276432 cert417 = true := by
  exact Certificate.checkMask_split projection candidates clauses 105153283010668890487197472735891047824301915451985472169724072494469159833520333824566541921 24444985133878699662411573002577600708282435158695892353042388890131864017469418070959276432 105153283010668890487197472735891047824301915451985472169724072494469159833529341023821282913 24444985133878699662411573002577600708282435158695892353042388890131864017478425270214017424 ⟨53, of_decide_eq_true rfl⟩ cert418 cert437 (by decide +kernel) checked418 checked437
/-- The coverage subtree at node 438; `checked438` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert438 : Certificate 306 1228 1807 := (.reject ⟨1243, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked438 : Certificate.checkMask projection candidates clauses 105153283010668919435219782064939903717048167623962435487220238904610169697916335802848951905 24444985133878670714389263673528744815536182986718929035546222479990854153073416092676866448 cert438 = true := by
  decide +kernel
/-- The coverage subtree at node 416; `checked416` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert416 : Certificate 306 1228 1807 := .split ⟨254, of_decide_eq_true rfl⟩ cert417 cert438
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked416 : Certificate.checkMask projection candidates clauses 105153283010668890487197472735891047824301915451985472169724072494469159833520333824566541921 24444985133878670714389263673528744815536182986718929035546222479990854153073416092676866448 cert416 = true := by
  exact Certificate.checkMask_split projection candidates clauses 105153283010668890487197472735891047824301915451985472169724072494469159833520333824566541921 24444985133878670714389263673528744815536182986718929035546222479990854153073416092676866448 105153283010668919435219782064939903717048167623962435487220238904610169697916335802848951905 24444985133878699662411573002577600708282435158695892353042388890131864017469418070959276432 ⟨254, of_decide_eq_true rfl⟩ cert417 cert438 (by decide +kernel) checked417 checked438
/-- The coverage subtree at node 439; `checked439` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert439 : Certificate 306 1228 1807 := (.reject ⟨1043, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked439 : Certificate.checkMask projection candidates clauses 105153283010668890487197472841203339492859102149903499853394504813364255234069445078877519457 24444985133878670714389263568216453146978996288800901351875790161095758752524304838365888912 cert439 = true := by
  decide +kernel
/-- The coverage subtree at node 415; `checked415` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert415 : Certificate 306 1228 1807 := .split ⟨216, of_decide_eq_true rfl⟩ cert416 cert439
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked415 : Certificate.checkMask projection candidates clauses 105153283010668890487197472735891047824301915451985472169724072494469159833520333824566541921 24444985133878670714389263568216453146978996288800901351875790161095758752524304838365888912 cert415 = true := by
  exact Certificate.checkMask_split projection candidates clauses 105153283010668890487197472735891047824301915451985472169724072494469159833520333824566541921 24444985133878670714389263568216453146978996288800901351875790161095758752524304838365888912 105153283010668890487197472841203339492859102149903499853394504813364255234069445078877519457 24444985133878670714389263673528744815536182986718929035546222479990854153073416092676866448 ⟨216, of_decide_eq_true rfl⟩ cert416 cert439 (by decide +kernel) checked416 checked439
/-- The coverage subtree at node 440; `checked440` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert440 : Certificate 306 1228 1807 := (.reject ⟨960, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked440 : Certificate.checkMask projection candidates clauses 105153283010668890487197472735891072932708856998708527512881765325134824242942111680704593505 24444985133878670714389263568216428038572054742077846008718097330430094343102526982227837328 cert440 = true := by
  decide +kernel
/-- The coverage subtree at node 414; `checked414` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert414 : Certificate 306 1228 1807 := .split ⟨194, of_decide_eq_true rfl⟩ cert415 cert440
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked414 : Certificate.checkMask projection candidates clauses 105153283010668890487197472735891047824301915451985472169724072494469159833520333824566541921 24444985133878670714389263568216428038572054742077846008718097330430094343102526982227837328 cert414 = true := by
  exact Certificate.checkMask_split projection candidates clauses 105153283010668890487197472735891047824301915451985472169724072494469159833520333824566541921 24444985133878670714389263568216428038572054742077846008718097330430094343102526982227837328 105153283010668890487197472735891072932708856998708527512881765325134824242942111680704593505 24444985133878670714389263568216453146978996288800901351875790161095758752524304838365888912 ⟨194, of_decide_eq_true rfl⟩ cert415 cert440 (by decide +kernel) checked415 checked440
/-- The coverage subtree at node 441; `checked441` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert441 : Certificate 306 1228 1807 := (.reject ⟨211, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked441 : Certificate.checkMask projection candidates clauses 105153283010669816823911371265454436392181984955248298329601397618981475494192397129603661409 24444985133877744377675365038653039470691985238815019848840772205917778682430463677190717840 cert441 = true := by
  decide +kernel
/-- The coverage subtree at node 413; `checked413` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert413 : Certificate 306 1228 1807 := .split ⟨259, of_decide_eq_true rfl⟩ cert414 cert441
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked413 : Certificate.checkMask projection candidates clauses 105153283010668890487197472735891047824301915451985472169724072494469159833520333824566541921 24444985133877744377675365038653039470691985238815019848840772205917778682430463677190717840 cert413 = true := by
  exact Certificate.checkMask_split projection candidates clauses 105153283010668890487197472735891047824301915451985472169724072494469159833520333824566541921 24444985133877744377675365038653039470691985238815019848840772205917778682430463677190717840 105153283010669816823911371265454436392181984955248298329601397618981475494192397129603661409 24444985133878670714389263568216428038572054742077846008718097330430094343102526982227837328 ⟨259, of_decide_eq_true rfl⟩ cert414 cert441 (by decide +kernel) checked414 checked441
/-- The coverage subtree at node 442; `checked442` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert442 : Certificate 306 1228 1807 := (.reject ⟨250, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked442 : Certificate.checkMask projection candidates clauses 105153283010668890487197472735891047824301915451985472169724072494469159833808564200718253665 24444985133877744377675365038653039470691985238815019848840772205917778682142233301039006096 cert442 = true := by
  decide +kernel
/-- The coverage subtree at node 412; `checked412` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert412 : Certificate 306 1228 1807 := .split ⟨58, of_decide_eq_true rfl⟩ cert413 cert442
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked412 : Certificate.checkMask projection candidates clauses 105153283010668890487197472735891047824301915451985472169724072494469159833520333824566541921 24444985133877744377675365038653039470691985238815019848840772205917778682142233301039006096 cert412 = true := by
  exact Certificate.checkMask_split projection candidates clauses 105153283010668890487197472735891047824301915451985472169724072494469159833520333824566541921 24444985133877744377675365038653039470691985238815019848840772205917778682142233301039006096 105153283010668890487197472735891047824301915451985472169724072494469159833808564200718253665 24444985133877744377675365038653039470691985238815019848840772205917778682430463677190717840 ⟨58, of_decide_eq_true rfl⟩ cert413 cert442 (by decide +kernel) checked413 checked442
/-- The coverage subtree at node 443; `checked443` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert443 : Certificate 306 1228 1807 := (.reject ⟨13, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked443 : Certificate.checkMask projection candidates clauses 105153283010668890487197472735891047824301915451985472169724072494469159833520333824566541937 24444985133877744377675365038653039470691985238815019848840772205917778682142233301039006080 cert443 = true := by
  decide +kernel
/-- The coverage subtree at node 411; `checked411` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert411 : Certificate 306 1228 1807 := .split ⟨4, of_decide_eq_true rfl⟩ cert412 cert443
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked411 : Certificate.checkMask projection candidates clauses 105153283010668890487197472735891047824301915451985472169724072494469159833520333824566541921 24444985133877744377675365038653039470691985238815019848840772205917778682142233301039006080 cert411 = true := by
  exact Certificate.checkMask_split projection candidates clauses 105153283010668890487197472735891047824301915451985472169724072494469159833520333824566541921 24444985133877744377675365038653039470691985238815019848840772205917778682142233301039006080 105153283010668890487197472735891047824301915451985472169724072494469159833520333824566541937 24444985133877744377675365038653039470691985238815019848840772205917778682142233301039006096 ⟨4, of_decide_eq_true rfl⟩ cert412 cert443 (by decide +kernel) checked412 checked443
/-- The coverage subtree at node 444; `checked444` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert444 : Certificate 306 1228 1807 := (.reject ⟨106, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked444 : Certificate.checkMask projection candidates clauses 105153283010668890487197472735891047824301915451985472169724072494469159833520333824600096353 24444985133877744377675365038653039470691985238815019848840772205917778682142233301005451648 cert444 = true := by
  decide +kernel
/-- The coverage subtree at node 410; `checked410` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert410 : Certificate 306 1228 1807 := .split ⟨25, of_decide_eq_true rfl⟩ cert411 cert444
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked410 : Certificate.checkMask projection candidates clauses 105153283010668890487197472735891047824301915451985472169724072494469159833520333824566541921 24444985133877744377675365038653039470691985238815019848840772205917778682142233301005451648 cert410 = true := by
  exact Certificate.checkMask_split projection candidates clauses 105153283010668890487197472735891047824301915451985472169724072494469159833520333824566541921 24444985133877744377675365038653039470691985238815019848840772205917778682142233301005451648 105153283010668890487197472735891047824301915451985472169724072494469159833520333824600096353 24444985133877744377675365038653039470691985238815019848840772205917778682142233301039006080 ⟨25, of_decide_eq_true rfl⟩ cert411 cert444 (by decide +kernel) checked411 checked444
/-- The coverage subtree at node 451; `checked451` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert451 : Certificate 306 1228 1807 := (.reject ⟨415, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked451 : Certificate.checkMask projection candidates clauses 105153283010668890487197472735891047824301915451985493947795555434530821489495209457732075105 24444985133878670714389263568216428038572054753495805772294293440072660486332465949451567492 cert451 = true := by
  decide +kernel
/-- The coverage subtree at node 453; `checked453` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert453 : Certificate 306 1228 1807 := (.reject ⟨140, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked453 : Certificate.checkMask projection candidates clauses 105153283010669816823911371265454436392181984955248320107672880559043137150167272762769194593 24444985133877773325697674367701895363438237422209942929913134725701354690056404622696857988 cert453 = true := by
  decide +kernel
/-- The coverage subtree at node 456; `checked456` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert456 : Certificate 306 1228 1807 := (.reject ⟨186, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked456 : Certificate.checkMask projection candidates clauses 105153283010669845771933680594503292284928237127225283425169046969184147014563274741051604577 24444985255294550141783431971119408647161916915383407053175688393798620434341920469773533572 cert456 = true := by
  decide +kernel
/-- The coverage subtree at node 458; `checked458` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert458 : Certificate 306 1228 1807 := (.reject ⟨211, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked458 : Certificate.checkMask projection candidates clauses 105153283010669845771933680594503292284928237127225283425169046969184147014563274741085159009 24444985255294550141783431971119408647161916915383407053175688393798620434630150845891690884 cert458 = true := by
  decide +kernel
/-- The coverage subtree at node 461; `checked461` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert461 : Certificate 306 1228 1807 := (.reject ⟨687, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked461 : Certificate.checkMask projection candidates clauses 105153283010669845771933680594503292284928237127225283425169046969184147014851505117236870753 24444985255294550141783431971119408647161916915383407053175730226268427965912169860945756548 cert461 = true := by
  decide +kernel
/-- The coverage subtree at node 463; `checked463` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert463 : Certificate 306 1228 1807 := (.reject ⟨688, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked463 : Certificate.checkMask projection candidates clauses 105153283010669845771933680594503292284928237127225283425169087534003354318192353011739442785 24444985255294550141783431971119433755568858462106462396333382492114885071993099822581236100 cert463 = true := by
  decide +kernel
/-- The coverage subtree at node 465; `checked465` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert465 : Certificate 306 1228 1807 := (.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨286, of_decide_eq_true rfl⟩
(.split ⟨216, of_decide_eq_true rfl⟩
(.split ⟨82, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨215, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨274, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨4, of_decide_eq_true rfl⟩)
(.accept ⟨5, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨13, of_decide_eq_true rfl⟩)
(.accept ⟨14, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨22, of_decide_eq_true rfl⟩)
(.accept ⟨23, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨31, of_decide_eq_true rfl⟩)
(.accept ⟨32, of_decide_eq_true rfl⟩))))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨40, of_decide_eq_true rfl⟩)
(.accept ⟨41, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨49, of_decide_eq_true rfl⟩)
(.accept ⟨50, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨58, of_decide_eq_true rfl⟩)
(.accept ⟨59, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨67, of_decide_eq_true rfl⟩)
(.accept ⟨68, of_decide_eq_true rfl⟩)))))
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨103, of_decide_eq_true rfl⟩)
(.accept ⟨104, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨112, of_decide_eq_true rfl⟩)
(.accept ⟨113, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨121, of_decide_eq_true rfl⟩)
(.accept ⟨122, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨130, of_decide_eq_true rfl⟩)
(.accept ⟨131, of_decide_eq_true rfl⟩))))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨139, of_decide_eq_true rfl⟩)
(.accept ⟨140, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨148, of_decide_eq_true rfl⟩)
(.accept ⟨149, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨157, of_decide_eq_true rfl⟩)
(.accept ⟨158, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨166, of_decide_eq_true rfl⟩)
(.accept ⟨167, of_decide_eq_true rfl⟩))))))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨202, of_decide_eq_true rfl⟩)
(.accept ⟨203, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨211, of_decide_eq_true rfl⟩)
(.accept ⟨212, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨220, of_decide_eq_true rfl⟩)
(.accept ⟨221, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨229, of_decide_eq_true rfl⟩)
(.accept ⟨230, of_decide_eq_true rfl⟩))))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨238, of_decide_eq_true rfl⟩)
(.accept ⟨239, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨247, of_decide_eq_true rfl⟩)
(.accept ⟨248, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨256, of_decide_eq_true rfl⟩)
(.accept ⟨257, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨265, of_decide_eq_true rfl⟩)
(.accept ⟨266, of_decide_eq_true rfl⟩)))))
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨301, of_decide_eq_true rfl⟩)
(.accept ⟨302, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨310, of_decide_eq_true rfl⟩)
(.accept ⟨311, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨319, of_decide_eq_true rfl⟩)
(.accept ⟨320, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨330, of_decide_eq_true rfl⟩)
(.accept ⟨331, of_decide_eq_true rfl⟩))))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨339, of_decide_eq_true rfl⟩)
(.accept ⟨340, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨348, of_decide_eq_true rfl⟩)
(.accept ⟨349, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨357, of_decide_eq_true rfl⟩)
(.accept ⟨358, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨366, of_decide_eq_true rfl⟩)
(.accept ⟨367, of_decide_eq_true rfl⟩)))))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨274, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨8, of_decide_eq_true rfl⟩)
(.accept ⟨17, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨26, of_decide_eq_true rfl⟩)
(.accept ⟨35, of_decide_eq_true rfl⟩)))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨44, of_decide_eq_true rfl⟩)
(.accept ⟨53, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨62, of_decide_eq_true rfl⟩)
(.accept ⟨71, of_decide_eq_true rfl⟩))))
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨107, of_decide_eq_true rfl⟩)
(.accept ⟨116, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨125, of_decide_eq_true rfl⟩)
(.accept ⟨134, of_decide_eq_true rfl⟩)))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨143, of_decide_eq_true rfl⟩)
(.accept ⟨152, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨161, of_decide_eq_true rfl⟩)
(.accept ⟨170, of_decide_eq_true rfl⟩)))))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨206, of_decide_eq_true rfl⟩)
(.accept ⟨215, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨224, of_decide_eq_true rfl⟩)
(.accept ⟨233, of_decide_eq_true rfl⟩)))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨242, of_decide_eq_true rfl⟩)
(.accept ⟨251, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨260, of_decide_eq_true rfl⟩)
(.accept ⟨269, of_decide_eq_true rfl⟩))))
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨305, of_decide_eq_true rfl⟩)
(.accept ⟨314, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨325, of_decide_eq_true rfl⟩)
(.accept ⟨334, of_decide_eq_true rfl⟩)))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨343, of_decide_eq_true rfl⟩)
(.accept ⟨352, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨361, of_decide_eq_true rfl⟩)
(.accept ⟨370, of_decide_eq_true rfl⟩))))))))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨274, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨76, of_decide_eq_true rfl⟩)
(.accept ⟨77, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨85, of_decide_eq_true rfl⟩)
(.accept ⟨86, of_decide_eq_true rfl⟩)))
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨175, of_decide_eq_true rfl⟩)
(.accept ⟨176, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨184, of_decide_eq_true rfl⟩)
(.accept ⟨185, of_decide_eq_true rfl⟩))))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨274, of_decide_eq_true rfl⟩)
(.accept ⟨275, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨283, of_decide_eq_true rfl⟩)
(.accept ⟨284, of_decide_eq_true rfl⟩)))
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨375, of_decide_eq_true rfl⟩)
(.accept ⟨376, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨384, of_decide_eq_true rfl⟩)
(.accept ⟨385, of_decide_eq_true rfl⟩)))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨274, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.accept ⟨80, of_decide_eq_true rfl⟩)
(.accept ⟨89, of_decide_eq_true rfl⟩))
(.split ⟨280, of_decide_eq_true rfl⟩
(.accept ⟨179, of_decide_eq_true rfl⟩)
(.accept ⟨188, of_decide_eq_true rfl⟩)))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.accept ⟨278, of_decide_eq_true rfl⟩)
(.accept ⟨287, of_decide_eq_true rfl⟩))
(.split ⟨280, of_decide_eq_true rfl⟩
(.accept ⟨379, of_decide_eq_true rfl⟩)
(.accept ⟨388, of_decide_eq_true rfl⟩))))))
(.reject ⟨1042, of_decide_eq_true rfl⟩))
(.reject ⟨1041, of_decide_eq_true rfl⟩)))
(.split ⟨274, of_decide_eq_true rfl⟩
(.split ⟨215, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨402, of_decide_eq_true rfl⟩)
(.accept ⟨403, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨411, of_decide_eq_true rfl⟩)
(.accept ⟨412, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨483, of_decide_eq_true rfl⟩)
(.accept ⟨484, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨492, of_decide_eq_true rfl⟩)
(.accept ⟨493, of_decide_eq_true rfl⟩))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨406, of_decide_eq_true rfl⟩)
(.accept ⟨415, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨487, of_decide_eq_true rfl⟩)
(.accept ⟨496, of_decide_eq_true rfl⟩)))))
(.reject ⟨429, of_decide_eq_true rfl⟩))
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨420, of_decide_eq_true rfl⟩)
(.accept ⟨421, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨429, of_decide_eq_true rfl⟩)
(.accept ⟨430, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨438, of_decide_eq_true rfl⟩)
(.accept ⟨439, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨447, of_decide_eq_true rfl⟩)
(.accept ⟨448, of_decide_eq_true rfl⟩))))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨501, of_decide_eq_true rfl⟩)
(.accept ⟨502, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨510, of_decide_eq_true rfl⟩)
(.accept ⟨511, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨519, of_decide_eq_true rfl⟩)
(.accept ⟨520, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨528, of_decide_eq_true rfl⟩)
(.accept ⟨529, of_decide_eq_true rfl⟩)))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨424, of_decide_eq_true rfl⟩)
(.accept ⟨433, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨442, of_decide_eq_true rfl⟩)
(.accept ⟨451, of_decide_eq_true rfl⟩)))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨505, of_decide_eq_true rfl⟩)
(.accept ⟨514, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨523, of_decide_eq_true rfl⟩)
(.accept ⟨532, of_decide_eq_true rfl⟩)))))))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨456, of_decide_eq_true rfl⟩)
(.accept ⟨457, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨465, of_decide_eq_true rfl⟩)
(.accept ⟨466, of_decide_eq_true rfl⟩)))
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨537, of_decide_eq_true rfl⟩)
(.accept ⟨538, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨546, of_decide_eq_true rfl⟩)
(.accept ⟨547, of_decide_eq_true rfl⟩))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨280, of_decide_eq_true rfl⟩
(.accept ⟨460, of_decide_eq_true rfl⟩)
(.accept ⟨469, of_decide_eq_true rfl⟩))
(.split ⟨280, of_decide_eq_true rfl⟩
(.accept ⟨541, of_decide_eq_true rfl⟩)
(.accept ⟨550, of_decide_eq_true rfl⟩)))))
(.reject ⟨1042, of_decide_eq_true rfl⟩))
(.reject ⟨1041, of_decide_eq_true rfl⟩)))
(.reject ⟨430, of_decide_eq_true rfl⟩)))
(.reject ⟨997, of_decide_eq_true rfl⟩))
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨215, of_decide_eq_true rfl⟩
(.split ⟨274, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨564, of_decide_eq_true rfl⟩)
(.accept ⟨565, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨573, of_decide_eq_true rfl⟩)
(.accept ⟨574, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨591, of_decide_eq_true rfl⟩)
(.accept ⟨592, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨601, of_decide_eq_true rfl⟩)
(.accept ⟨602, of_decide_eq_true rfl⟩))))
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨621, of_decide_eq_true rfl⟩)
(.accept ⟨622, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨630, of_decide_eq_true rfl⟩)
(.accept ⟨631, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨648, of_decide_eq_true rfl⟩)
(.accept ⟨649, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨658, of_decide_eq_true rfl⟩)
(.accept ⟨659, of_decide_eq_true rfl⟩)))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨568, of_decide_eq_true rfl⟩)
(.accept ⟨577, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨596, of_decide_eq_true rfl⟩)
(.accept ⟨606, of_decide_eq_true rfl⟩)))
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨625, of_decide_eq_true rfl⟩)
(.accept ⟨634, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨653, of_decide_eq_true rfl⟩)
(.accept ⟨663, of_decide_eq_true rfl⟩))))))
(.reject ⟨427, of_decide_eq_true rfl⟩))
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨678, of_decide_eq_true rfl⟩)
(.accept ⟨679, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨687, of_decide_eq_true rfl⟩)
(.accept ⟨688, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨696, of_decide_eq_true rfl⟩)
(.accept ⟨697, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨705, of_decide_eq_true rfl⟩)
(.accept ⟨706, of_decide_eq_true rfl⟩))))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨723, of_decide_eq_true rfl⟩)
(.accept ⟨724, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨733, of_decide_eq_true rfl⟩)
(.accept ⟨734, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨743, of_decide_eq_true rfl⟩)
(.accept ⟨744, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨753, of_decide_eq_true rfl⟩)
(.accept ⟨754, of_decide_eq_true rfl⟩)))))
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨773, of_decide_eq_true rfl⟩)
(.accept ⟨774, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨782, of_decide_eq_true rfl⟩)
(.accept ⟨783, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨791, of_decide_eq_true rfl⟩)
(.accept ⟨792, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨802, of_decide_eq_true rfl⟩)
(.accept ⟨803, of_decide_eq_true rfl⟩))))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨822, of_decide_eq_true rfl⟩)
(.accept ⟨823, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨832, of_decide_eq_true rfl⟩)
(.accept ⟨833, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨842, of_decide_eq_true rfl⟩)
(.accept ⟨843, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨854, of_decide_eq_true rfl⟩)
(.accept ⟨855, of_decide_eq_true rfl⟩))))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨682, of_decide_eq_true rfl⟩)
(.accept ⟨691, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨700, of_decide_eq_true rfl⟩)
(.accept ⟨709, of_decide_eq_true rfl⟩)))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨728, of_decide_eq_true rfl⟩)
(.accept ⟨738, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨748, of_decide_eq_true rfl⟩)
(.accept ⟨758, of_decide_eq_true rfl⟩))))
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨777, of_decide_eq_true rfl⟩)
(.accept ⟨786, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨797, of_decide_eq_true rfl⟩)
(.accept ⟨808, of_decide_eq_true rfl⟩)))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨827, of_decide_eq_true rfl⟩)
(.accept ⟨837, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨849, of_decide_eq_true rfl⟩)
(.accept ⟨862, of_decide_eq_true rfl⟩))))))))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨274, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨582, of_decide_eq_true rfl⟩)
(.accept ⟨583, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨611, of_decide_eq_true rfl⟩)
(.accept ⟨612, of_decide_eq_true rfl⟩)))
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨639, of_decide_eq_true rfl⟩)
(.accept ⟨640, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨668, of_decide_eq_true rfl⟩)
(.accept ⟨669, of_decide_eq_true rfl⟩))))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨714, of_decide_eq_true rfl⟩)
(.accept ⟨715, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨763, of_decide_eq_true rfl⟩)
(.accept ⟨764, of_decide_eq_true rfl⟩)))
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨813, of_decide_eq_true rfl⟩)
(.accept ⟨814, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨867, of_decide_eq_true rfl⟩)
(.accept ⟨868, of_decide_eq_true rfl⟩)))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨274, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.accept ⟨586, of_decide_eq_true rfl⟩)
(.accept ⟨616, of_decide_eq_true rfl⟩))
(.split ⟨116, of_decide_eq_true rfl⟩
(.accept ⟨643, of_decide_eq_true rfl⟩)
(.accept ⟨673, of_decide_eq_true rfl⟩)))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.accept ⟨718, of_decide_eq_true rfl⟩)
(.accept ⟨768, of_decide_eq_true rfl⟩))
(.split ⟨116, of_decide_eq_true rfl⟩
(.accept ⟨817, of_decide_eq_true rfl⟩)
(.accept ⟨872, of_decide_eq_true rfl⟩))))))
(.reject ⟨1042, of_decide_eq_true rfl⟩))
(.reject ⟨1041, of_decide_eq_true rfl⟩)))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨274, of_decide_eq_true rfl⟩
(.split ⟨215, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨877, of_decide_eq_true rfl⟩)
(.accept ⟨878, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨886, of_decide_eq_true rfl⟩)
(.accept ⟨887, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨904, of_decide_eq_true rfl⟩)
(.accept ⟨905, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨914, of_decide_eq_true rfl⟩)
(.accept ⟨915, of_decide_eq_true rfl⟩))))
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨934, of_decide_eq_true rfl⟩)
(.accept ⟨935, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨943, of_decide_eq_true rfl⟩)
(.accept ⟨944, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨961, of_decide_eq_true rfl⟩)
(.accept ⟨962, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨971, of_decide_eq_true rfl⟩)
(.accept ⟨972, of_decide_eq_true rfl⟩)))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨881, of_decide_eq_true rfl⟩)
(.accept ⟨890, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨909, of_decide_eq_true rfl⟩)
(.accept ⟨919, of_decide_eq_true rfl⟩)))
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨938, of_decide_eq_true rfl⟩)
(.accept ⟨947, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨966, of_decide_eq_true rfl⟩)
(.accept ⟨976, of_decide_eq_true rfl⟩))))))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨895, of_decide_eq_true rfl⟩)
(.accept ⟨896, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨924, of_decide_eq_true rfl⟩)
(.accept ⟨925, of_decide_eq_true rfl⟩)))
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨952, of_decide_eq_true rfl⟩)
(.accept ⟨953, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨981, of_decide_eq_true rfl⟩)
(.accept ⟨982, of_decide_eq_true rfl⟩))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.accept ⟨899, of_decide_eq_true rfl⟩)
(.accept ⟨929, of_decide_eq_true rfl⟩))
(.split ⟨116, of_decide_eq_true rfl⟩
(.accept ⟨956, of_decide_eq_true rfl⟩)
(.accept ⟨986, of_decide_eq_true rfl⟩)))))
(.reject ⟨1041, of_decide_eq_true rfl⟩)))
(.reject ⟨430, of_decide_eq_true rfl⟩))
(.reject ⟨429, of_decide_eq_true rfl⟩)))
(.reject ⟨428, of_decide_eq_true rfl⟩)))
(.split ⟨215, of_decide_eq_true rfl⟩
(.reject ⟨5, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨6, of_decide_eq_true rfl⟩)
(.split ⟨280, of_decide_eq_true rfl⟩
(.reject ⟨7, of_decide_eq_true rfl⟩)
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨274, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨94, of_decide_eq_true rfl⟩)
(.accept ⟨95, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨193, of_decide_eq_true rfl⟩)
(.accept ⟨194, of_decide_eq_true rfl⟩)))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨292, of_decide_eq_true rfl⟩)
(.accept ⟨293, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨393, of_decide_eq_true rfl⟩)
(.accept ⟨394, of_decide_eq_true rfl⟩))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨274, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.accept ⟨98, of_decide_eq_true rfl⟩)
(.accept ⟨197, of_decide_eq_true rfl⟩))
(.split ⟨17, of_decide_eq_true rfl⟩
(.accept ⟨296, of_decide_eq_true rfl⟩)
(.accept ⟨397, of_decide_eq_true rfl⟩)))))
(.split ⟨274, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨474, of_decide_eq_true rfl⟩)
(.accept ⟨475, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨555, of_decide_eq_true rfl⟩)
(.accept ⟨556, of_decide_eq_true rfl⟩)))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.accept ⟨478, of_decide_eq_true rfl⟩)
(.accept ⟨559, of_decide_eq_true rfl⟩))))
(.reject ⟨430, of_decide_eq_true rfl⟩)))
(.reject ⟨1041, of_decide_eq_true rfl⟩))
(.reject ⟨997, of_decide_eq_true rfl⟩))
(.reject ⟨428, of_decide_eq_true rfl⟩))))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨10, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨12, of_decide_eq_true rfl⟩)
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨215, of_decide_eq_true rfl⟩
(.split ⟨274, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨593, of_decide_eq_true rfl⟩)
(.accept ⟨603, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨650, of_decide_eq_true rfl⟩)
(.accept ⟨660, of_decide_eq_true rfl⟩)))
(.reject ⟨427, of_decide_eq_true rfl⟩))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨725, of_decide_eq_true rfl⟩)
(.accept ⟨735, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨745, of_decide_eq_true rfl⟩)
(.accept ⟨755, of_decide_eq_true rfl⟩)))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨824, of_decide_eq_true rfl⟩)
(.accept ⟨834, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨844, of_decide_eq_true rfl⟩)
(.accept ⟨856, of_decide_eq_true rfl⟩)))))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨274, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.accept ⟨613, of_decide_eq_true rfl⟩)
(.accept ⟨670, of_decide_eq_true rfl⟩))
(.split ⟨17, of_decide_eq_true rfl⟩
(.accept ⟨765, of_decide_eq_true rfl⟩)
(.accept ⟨869, of_decide_eq_true rfl⟩)))
(.reject ⟨1042, of_decide_eq_true rfl⟩))
(.reject ⟨1041, of_decide_eq_true rfl⟩)))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨274, of_decide_eq_true rfl⟩
(.split ⟨215, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨906, of_decide_eq_true rfl⟩)
(.accept ⟨916, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨963, of_decide_eq_true rfl⟩)
(.accept ⟨973, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.accept ⟨926, of_decide_eq_true rfl⟩)
(.accept ⟨983, of_decide_eq_true rfl⟩))
(.reject ⟨1041, of_decide_eq_true rfl⟩)))
(.reject ⟨430, of_decide_eq_true rfl⟩))
(.reject ⟨429, of_decide_eq_true rfl⟩)))
(.reject ⟨7, of_decide_eq_true rfl⟩))
(.reject ⟨428, of_decide_eq_true rfl⟩)))
(.reject ⟨11, of_decide_eq_true rfl⟩)))
(.reject ⟨8, of_decide_eq_true rfl⟩)))
(.reject ⟨1181, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨393, of_decide_eq_true rfl⟩)
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨391, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.reject ⟨394, of_decide_eq_true rfl⟩)
(.split ⟨133, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨10, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨396, of_decide_eq_true rfl⟩)
(.split ⟨274, of_decide_eq_true rfl⟩
(.reject ⟨397, of_decide_eq_true rfl⟩)
(.split ⟨280, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨402, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨215, of_decide_eq_true rfl⟩
(.accept ⟨859, of_decide_eq_true rfl⟩)
(.reject ⟨1041, of_decide_eq_true rfl⟩))
(.reject ⟨429, of_decide_eq_true rfl⟩)))
(.reject ⟨7, of_decide_eq_true rfl⟩))
(.reject ⟨399, of_decide_eq_true rfl⟩))))
(.reject ⟨11, of_decide_eq_true rfl⟩)))
(.reject ⟨8, of_decide_eq_true rfl⟩))))))
(.reject ⟨1045, of_decide_eq_true rfl⟩))
(.reject ⟨919, of_decide_eq_true rfl⟩))
(.reject ⟨283, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked465 : Certificate.checkMask projection candidates clauses 105153283010669845771933680594503317393335178673948338768326780364669018727614130867877494369 24444985255294550198322538044027707193827436939156799559655174361469027322462720407807017348 cert465 = true := by
  decide +kernel
/-- The coverage subtree at node 466; `checked466` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert466 : Certificate 306 1228 1807 := (.split ⟨82, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1204, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.reject ⟨1206, of_decide_eq_true rfl⟩)
(.split ⟨274, of_decide_eq_true rfl⟩
(.reject ⟨1210, of_decide_eq_true rfl⟩)
(.split ⟨280, of_decide_eq_true rfl⟩
(.reject ⟨1211, of_decide_eq_true rfl⟩)
(.split ⟨286, of_decide_eq_true rfl⟩
(.reject ⟨1212, of_decide_eq_true rfl⟩)
(.split ⟨298, of_decide_eq_true rfl⟩
(.reject ⟨1213, of_decide_eq_true rfl⟩)
(.split ⟨228, of_decide_eq_true rfl⟩
(.reject ⟨1431, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨216, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨215, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨992, of_decide_eq_true rfl⟩)
(.accept ⟨993, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1001, of_decide_eq_true rfl⟩)
(.accept ⟨1002, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1010, of_decide_eq_true rfl⟩)
(.accept ⟨1011, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1019, of_decide_eq_true rfl⟩)
(.accept ⟨1020, of_decide_eq_true rfl⟩))))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1046, of_decide_eq_true rfl⟩)
(.accept ⟨1047, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1056, of_decide_eq_true rfl⟩)
(.accept ⟨1057, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1066, of_decide_eq_true rfl⟩)
(.accept ⟨1067, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1076, of_decide_eq_true rfl⟩)
(.accept ⟨1077, of_decide_eq_true rfl⟩)))))
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1106, of_decide_eq_true rfl⟩)
(.accept ⟨1107, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1115, of_decide_eq_true rfl⟩)
(.accept ⟨1116, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1124, of_decide_eq_true rfl⟩)
(.accept ⟨1125, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1133, of_decide_eq_true rfl⟩)
(.accept ⟨1134, of_decide_eq_true rfl⟩))))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1160, of_decide_eq_true rfl⟩)
(.accept ⟨1161, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1170, of_decide_eq_true rfl⟩)
(.accept ⟨1171, of_decide_eq_true rfl⟩)))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1180, of_decide_eq_true rfl⟩)
(.accept ⟨1181, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1190, of_decide_eq_true rfl⟩)
(.accept ⟨1191, of_decide_eq_true rfl⟩))))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨996, of_decide_eq_true rfl⟩)
(.accept ⟨1005, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨1014, of_decide_eq_true rfl⟩)
(.accept ⟨1023, of_decide_eq_true rfl⟩)))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨1051, of_decide_eq_true rfl⟩)
(.accept ⟨1061, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨1071, of_decide_eq_true rfl⟩)
(.accept ⟨1081, of_decide_eq_true rfl⟩))))
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨1110, of_decide_eq_true rfl⟩)
(.accept ⟨1119, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨1128, of_decide_eq_true rfl⟩)
(.accept ⟨1137, of_decide_eq_true rfl⟩)))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨1165, of_decide_eq_true rfl⟩)
(.accept ⟨1175, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨1185, of_decide_eq_true rfl⟩)
(.accept ⟨1195, of_decide_eq_true rfl⟩)))))))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1028, of_decide_eq_true rfl⟩)
(.accept ⟨1029, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1086, of_decide_eq_true rfl⟩)
(.accept ⟨1087, of_decide_eq_true rfl⟩)))
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1142, of_decide_eq_true rfl⟩)
(.accept ⟨1143, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1200, of_decide_eq_true rfl⟩)
(.accept ⟨1201, of_decide_eq_true rfl⟩))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.accept ⟨1032, of_decide_eq_true rfl⟩)
(.accept ⟨1091, of_decide_eq_true rfl⟩))
(.split ⟨116, of_decide_eq_true rfl⟩
(.accept ⟨1146, of_decide_eq_true rfl⟩)
(.accept ⟨1205, of_decide_eq_true rfl⟩)))))
(.reject ⟨1042, of_decide_eq_true rfl⟩))
(.reject ⟨1041, of_decide_eq_true rfl⟩)))
(.split ⟨215, of_decide_eq_true rfl⟩
(.reject ⟨5, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨6, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1037, of_decide_eq_true rfl⟩)
(.accept ⟨1038, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1096, of_decide_eq_true rfl⟩)
(.accept ⟨1097, of_decide_eq_true rfl⟩)))
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1151, of_decide_eq_true rfl⟩)
(.accept ⟨1152, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1210, of_decide_eq_true rfl⟩)
(.accept ⟨1211, of_decide_eq_true rfl⟩))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.accept ⟨1041, of_decide_eq_true rfl⟩)
(.accept ⟨1101, of_decide_eq_true rfl⟩))
(.split ⟨116, of_decide_eq_true rfl⟩
(.accept ⟨1155, of_decide_eq_true rfl⟩)
(.accept ⟨1215, of_decide_eq_true rfl⟩)))))
(.reject ⟨1041, of_decide_eq_true rfl⟩)))))
(.split ⟨133, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨10, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨215, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨1048, of_decide_eq_true rfl⟩)
(.accept ⟨1058, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨1068, of_decide_eq_true rfl⟩)
(.accept ⟨1078, of_decide_eq_true rfl⟩)))
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨1162, of_decide_eq_true rfl⟩)
(.accept ⟨1172, of_decide_eq_true rfl⟩))
(.split ⟨94, of_decide_eq_true rfl⟩
(.accept ⟨1182, of_decide_eq_true rfl⟩)
(.accept ⟨1192, of_decide_eq_true rfl⟩))))
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨275, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.accept ⟨1088, of_decide_eq_true rfl⟩)
(.accept ⟨1202, of_decide_eq_true rfl⟩))
(.reject ⟨1042, of_decide_eq_true rfl⟩))
(.reject ⟨1041, of_decide_eq_true rfl⟩)))
(.split ⟨215, of_decide_eq_true rfl⟩
(.reject ⟨5, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨6, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.accept ⟨1098, of_decide_eq_true rfl⟩)
(.accept ⟨1212, of_decide_eq_true rfl⟩))
(.reject ⟨1041, of_decide_eq_true rfl⟩)))))
(.reject ⟨11, of_decide_eq_true rfl⟩)))
(.reject ⟨8, of_decide_eq_true rfl⟩)))
(.reject ⟨1045, of_decide_eq_true rfl⟩))
(.split ⟨3, of_decide_eq_true rfl⟩
(.reject ⟨279, of_decide_eq_true rfl⟩)
(.split ⟨215, of_decide_eq_true rfl⟩
(.reject ⟨5, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨6, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨280, of_decide_eq_true rfl⟩)
(.split ⟨292, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨297, of_decide_eq_true rfl⟩
(.reject ⟨285, of_decide_eq_true rfl⟩)
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨400, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨227, of_decide_eq_true rfl⟩
(.reject ⟨1428, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨216, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.accept ⟨1220, of_decide_eq_true rfl⟩)
(.accept ⟨1221, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.accept ⟨1225, of_decide_eq_true rfl⟩)))
(.reject ⟨1043, of_decide_eq_true rfl⟩))
(.split ⟨133, of_decide_eq_true rfl⟩
(.split ⟨107, of_decide_eq_true rfl⟩
(.accept ⟨1222, of_decide_eq_true rfl⟩)
(.reject ⟨11, of_decide_eq_true rfl⟩))
(.reject ⟨8, of_decide_eq_true rfl⟩))))
(.reject ⟨1041, of_decide_eq_true rfl⟩)))))))))))))))))
(.reject ⟨1181, of_decide_eq_true rfl⟩))
(.reject ⟨395, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked466 : Certificate.checkMask projection candidates clauses 105153283010669845828472786667411615940000698697721731274806265064688825387505529309241327201 24444985255294550141783431971119408647161916915383407053175689661449220662571321966443184516 cert466 = true := by
  decide +kernel
/-- The coverage subtree at node 464; `checked464` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert464 : Certificate 306 1228 1807 := .split ⟨245, of_decide_eq_true rfl⟩ cert465 cert466
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked464 : Certificate.checkMask projection candidates clauses 105153283010669845771933680594503317393335178673948338768326780364669018727614130867877494369 24444985255294550141783431971119408647161916915383407053175689661449220662571321966443184516 cert464 = true := by
  exact Certificate.checkMask_split projection candidates clauses 105153283010669845771933680594503317393335178673948338768326780364669018727614130867877494369 24444985255294550141783431971119408647161916915383407053175689661449220662571321966443184516 105153283010669845828472786667411615940000698697721731274806265064688825387505529309241327201 24444985255294550198322538044027707193827436939156799559655174361469027322462720407807017348 ⟨245, of_decide_eq_true rfl⟩ cert465 cert466 (by decide +kernel) checked465 checked466
/-- The coverage subtree at node 462; `checked462` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert462 : Certificate 306 1228 1807 := .split ⟨194, of_decide_eq_true rfl⟩ cert463 cert464
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked462 : Certificate.checkMask projection candidates clauses 105153283010669845771933680594503292284928237127225283425169087534003354318192353011739442785 24444985255294550141783431971119408647161916915383407053175689661449220662571321966443184516 cert462 = true := by
  exact Certificate.checkMask_split projection candidates clauses 105153283010669845771933680594503292284928237127225283425169087534003354318192353011739442785 24444985255294550141783431971119408647161916915383407053175689661449220662571321966443184516 105153283010669845771933680594503317393335178673948338768326780364669018727614130867877494369 24444985255294550141783431971119433755568858462106462396333382492114885071993099822581236100 ⟨194, of_decide_eq_true rfl⟩ cert463 cert464 (by decide +kernel) checked463 checked464
/-- The coverage subtree at node 460; `checked460` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert460 : Certificate 306 1228 1807 := .split ⟨105, of_decide_eq_true rfl⟩ cert461 cert462
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked460 : Certificate.checkMask projection candidates clauses 105153283010669845771933680594503292284928237127225283425169046969184147014851505117236870753 24444985255294550141783431971119408647161916915383407053175689661449220662571321966443184516 cert460 = true := by
  exact Certificate.checkMask_split projection candidates clauses 105153283010669845771933680594503292284928237127225283425169046969184147014851505117236870753 24444985255294550141783431971119408647161916915383407053175689661449220662571321966443184516 105153283010669845771933680594503292284928237127225283425169087534003354318192353011739442785 24444985255294550141783431971119408647161916915383407053175730226268427965912169860945756548 ⟨105, of_decide_eq_true rfl⟩ cert461 cert462 (by decide +kernel) checked461 checked462
/-- The coverage subtree at node 467; `checked467` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert467 : Certificate 306 1228 1807 := (.reject ⟨541, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked467 : Certificate.checkMask projection candidates clauses 105153283010669845771933680594503292284928237127225283425169048236834747243080906613940076129 24444985255294550141783431971119408647161916915383407053175688393798620434341920469739979140 cert467 = true := by
  decide +kernel
/-- The coverage subtree at node 459; `checked459` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert459 : Certificate 306 1228 1807 := .split ⟨100, of_decide_eq_true rfl⟩ cert460 cert467
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked459 : Certificate.checkMask projection candidates clauses 105153283010669845771933680594503292284928237127225283425169046969184147014851505117236870753 24444985255294550141783431971119408647161916915383407053175688393798620434341920469739979140 cert459 = true := by
  exact Certificate.checkMask_split projection candidates clauses 105153283010669845771933680594503292284928237127225283425169046969184147014851505117236870753 24444985255294550141783431971119408647161916915383407053175688393798620434341920469739979140 105153283010669845771933680594503292284928237127225283425169048236834747243080906613940076129 24444985255294550141783431971119408647161916915383407053175689661449220662571321966443184516 ⟨100, of_decide_eq_true rfl⟩ cert460 cert467 (by decide +kernel) checked460 checked467
/-- The coverage subtree at node 457; `checked457` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert457 : Certificate 306 1228 1807 := .split ⟨58, of_decide_eq_true rfl⟩ cert458 cert459
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked457 : Certificate.checkMask projection candidates clauses 105153283010669845771933680594503292284928237127225283425169046969184147014563274741085159009 24444985255294550141783431971119408647161916915383407053175688393798620434341920469739979140 cert457 = true := by
  exact Certificate.checkMask_split projection candidates clauses 105153283010669845771933680594503292284928237127225283425169046969184147014563274741085159009 24444985255294550141783431971119408647161916915383407053175688393798620434341920469739979140 105153283010669845771933680594503292284928237127225283425169046969184147014851505117236870753 24444985255294550141783431971119408647161916915383407053175688393798620434630150845891690884 ⟨58, of_decide_eq_true rfl⟩ cert458 cert459 (by decide +kernel) checked458 checked459
/-- The coverage subtree at node 455; `checked455` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert455 : Certificate 306 1228 1807 := .split ⟨25, of_decide_eq_true rfl⟩ cert456 cert457
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked455 : Certificate.checkMask projection candidates clauses 105153283010669845771933680594503292284928237127225283425169046969184147014563274741051604577 24444985255294550141783431971119408647161916915383407053175688393798620434341920469739979140 cert455 = true := by
  exact Certificate.checkMask_split projection candidates clauses 105153283010669845771933680594503292284928237127225283425169046969184147014563274741051604577 24444985255294550141783431971119408647161916915383407053175688393798620434341920469739979140 105153283010669845771933680594503292284928237127225283425169046969184147014563274741085159009 24444985255294550141783431971119408647161916915383407053175688393798620434341920469773533572 ⟨25, of_decide_eq_true rfl⟩ cert456 cert457 (by decide +kernel) checked456 checked457
/-- The coverage subtree at node 468; `checked468` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert468 : Certificate 306 1228 1807 := (.reject ⟨163, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked468 : Certificate.checkMask projection candidates clauses 105153283132086651536041747526969661461398168792375710865927767047422422623244792566377135713 24444985133877744377675365038653039470691985250232979612416968315560344825660402644414448004 cert468 = true := by
  decide +kernel
/-- The coverage subtree at node 454; `checked454` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert454 : Certificate 306 1228 1807 := .split ⟨276, of_decide_eq_true rfl⟩ cert455 cert468
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked454 : Certificate.checkMask projection candidates clauses 105153283010669845771933680594503292284928237127225283425169046969184147014563274741051604577 24444985133877744377675365038653039470691985250232979612416968315560344825660402644414448004 cert454 = true := by
  exact Certificate.checkMask_split projection candidates clauses 105153283010669845771933680594503292284928237127225283425169046969184147014563274741051604577 24444985133877744377675365038653039470691985250232979612416968315560344825660402644414448004 105153283132086651536041747526969661461398168792375710865927767047422422623244792566377135713 24444985255294550141783431971119408647161916915383407053175688393798620434341920469739979140 ⟨276, of_decide_eq_true rfl⟩ cert455 cert468 (by decide +kernel) checked455 checked468
/-- The coverage subtree at node 452; `checked452` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert452 : Certificate 306 1228 1807 := .split ⟨254, of_decide_eq_true rfl⟩ cert453 cert454
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked452 : Certificate.checkMask projection candidates clauses 105153283010669816823911371265454436392181984955248320107672880559043137150167272762769194593 24444985133877744377675365038653039470691985250232979612416968315560344825660402644414448004 cert452 = true := by
  exact Certificate.checkMask_split projection candidates clauses 105153283010669816823911371265454436392181984955248320107672880559043137150167272762769194593 24444985133877744377675365038653039470691985250232979612416968315560344825660402644414448004 105153283010669845771933680594503292284928237127225283425169046969184147014563274741051604577 24444985133877773325697674367701895363438237422209942929913134725701354690056404622696857988 ⟨254, of_decide_eq_true rfl⟩ cert453 cert454 (by decide +kernel) checked453 checked454
/-- The coverage subtree at node 450; `checked450` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert450 : Certificate 306 1228 1807 := .split ⟨259, of_decide_eq_true rfl⟩ cert451 cert452
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked450 : Certificate.checkMask projection candidates clauses 105153283010668890487197472735891047824301915451985493947795555434530821489495209457732075105 24444985133877744377675365038653039470691985250232979612416968315560344825660402644414448004 cert450 = true := by
  exact Certificate.checkMask_split projection candidates clauses 105153283010668890487197472735891047824301915451985493947795555434530821489495209457732075105 24444985133877744377675365038653039470691985250232979612416968315560344825660402644414448004 105153283010669816823911371265454436392181984955248320107672880559043137150167272762769194593 24444985133878670714389263568216428038572054753495805772294293440072660486332465949451567492 ⟨259, of_decide_eq_true rfl⟩ cert451 cert452 (by decide +kernel) checked451 checked452
/-- The coverage subtree at node 469; `checked469` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert469 : Certificate 306 1228 1807 := (.reject ⟨204, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked469 : Certificate.checkMask projection candidates clauses 105153283010668890487197472735891047824301915451985493947795555434530821489495227049918119521 24444985133877744377675365038653039470691985250232979612416968315560344825660385052228403588 cert469 = true := by
  decide +kernel
/-- The coverage subtree at node 449; `checked449` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert449 : Certificate 306 1228 1807 := .split ⟨44, of_decide_eq_true rfl⟩ cert450 cert469
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked449 : Certificate.checkMask projection candidates clauses 105153283010668890487197472735891047824301915451985493947795555434530821489495209457732075105 24444985133877744377675365038653039470691985250232979612416968315560344825660385052228403588 cert449 = true := by
  exact Certificate.checkMask_split projection candidates clauses 105153283010668890487197472735891047824301915451985493947795555434530821489495209457732075105 24444985133877744377675365038653039470691985250232979612416968315560344825660385052228403588 105153283010668890487197472735891047824301915451985493947795555434530821489495227049918119521 24444985133877744377675365038653039470691985250232979612416968315560344825660402644414448004 ⟨44, of_decide_eq_true rfl⟩ cert450 cert469 (by decide +kernel) checked450 checked469
/-- The coverage subtree at node 470; `checked470` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert470 : Certificate 306 1228 1807 := (.reject ⟨247, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked470 : Certificate.checkMask projection candidates clauses 105153283010668890487197472735891047824301915463403475489443234482997109245091170548794048097 24444985133877744377675365038653039470691985238814998070769289267094057070064423961166430596 cert470 = true := by
  decide +kernel
/-- The coverage subtree at node 448; `checked448` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert448 : Certificate 306 1228 1807 := .split ⟨153, of_decide_eq_true rfl⟩ cert449 cert470
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked448 : Certificate.checkMask projection candidates clauses 105153283010668890487197472735891047824301915451985493947795555434530821489495209457732075105 24444985133877744377675365038653039470691985238814998070769289267094057070064423961166430596 cert448 = true := by
  exact Certificate.checkMask_split projection candidates clauses 105153283010668890487197472735891047824301915451985493947795555434530821489495209457732075105 24444985133877744377675365038653039470691985238814998070769289267094057070064423961166430596 105153283010668890487197472735891047824301915463403475489443234482997109245091170548794048097 24444985133877744377675365038653039470691985250232979612416968315560344825660385052228403588 ⟨153, of_decide_eq_true rfl⟩ cert449 cert470 (by decide +kernel) checked449 checked470
/-- The coverage subtree at node 471; `checked471` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert471 : Certificate 306 1228 1807 := (.reject ⟨233, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked471 : Certificate.checkMask projection candidates clauses 105153283010668890487197472735891047824301915451985493947795555435768761528780589732631199329 24444985133877744377675365038653039470691985238814998070769289265856117030779043686267306372 cert471 = true := by
  decide +kernel
/-- The coverage subtree at node 447; `checked447` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert447 : Certificate 306 1228 1807 := .split ⟨90, of_decide_eq_true rfl⟩ cert448 cert471
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked447 : Certificate.checkMask projection candidates clauses 105153283010668890487197472735891047824301915451985493947795555434530821489495209457732075105 24444985133877744377675365038653039470691985238814998070769289265856117030779043686267306372 cert447 = true := by
  exact Certificate.checkMask_split projection candidates clauses 105153283010668890487197472735891047824301915451985493947795555434530821489495209457732075105 24444985133877744377675365038653039470691985238814998070769289265856117030779043686267306372 105153283010668890487197472735891047824301915451985493947795555435768761528780589732631199329 24444985133877744377675365038653039470691985238814998070769289267094057070064423961166430596 ⟨90, of_decide_eq_true rfl⟩ cert448 cert471 (by decide +kernel) checked448 checked471
/-- The coverage subtree at node 472; `checked472` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert472 : Certificate 306 1228 1807 := (.reject ⟨185, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked472 : Certificate.checkMask projection candidates clauses 105153283010668890487197472735891047824301915451985493947795555434530821494106895476159463009 24444985133877744377675365038653039470691985238814998070769289265856117026167357667839918468 cert472 = true := by
  decide +kernel
/-- The coverage subtree at node 446; `checked446` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert446 : Certificate 306 1228 1807 := .split ⟨62, of_decide_eq_true rfl⟩ cert447 cert472
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked446 : Certificate.checkMask projection candidates clauses 105153283010668890487197472735891047824301915451985493947795555434530821489495209457732075105 24444985133877744377675365038653039470691985238814998070769289265856117026167357667839918468 cert446 = true := by
  exact Certificate.checkMask_split projection candidates clauses 105153283010668890487197472735891047824301915451985493947795555434530821489495209457732075105 24444985133877744377675365038653039470691985238814998070769289265856117026167357667839918468 105153283010668890487197472735891047824301915451985493947795555434530821494106895476159463009 24444985133877744377675365038653039470691985238814998070769289265856117030779043686267306372 ⟨62, of_decide_eq_true rfl⟩ cert447 cert472 (by decide +kernel) checked447 checked472
/-- The coverage subtree at node 473; `checked473` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert473 : Certificate 306 1228 1807 := (.reject ⟨184, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked473 : Certificate.checkMask projection candidates clauses 105153283010668890487197472735891047824301915451985493947795555434530821489495209457732075109 24444985133877744377675365038653039470691985238814998070769289265856117026167357667839918464 cert473 = true := by
  decide +kernel
/-- The coverage subtree at node 445; `checked445` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert445 : Certificate 306 1228 1807 := .split ⟨2, of_decide_eq_true rfl⟩ cert446 cert473
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked445 : Certificate.checkMask projection candidates clauses 105153283010668890487197472735891047824301915451985493947795555434530821489495209457732075105 24444985133877744377675365038653039470691985238814998070769289265856117026167357667839918464 cert445 = true := by
  exact Certificate.checkMask_split projection candidates clauses 105153283010668890487197472735891047824301915451985493947795555434530821489495209457732075105 24444985133877744377675365038653039470691985238814998070769289265856117026167357667839918464 105153283010668890487197472735891047824301915451985493947795555434530821489495209457732075109 24444985133877744377675365038653039470691985238814998070769289265856117026167357667839918468 ⟨2, of_decide_eq_true rfl⟩ cert446 cert473 (by decide +kernel) checked446 checked473
/-- The coverage subtree at node 409; `checked409` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert409 : Certificate 306 1228 1807 := .split ⟨134, of_decide_eq_true rfl⟩ cert410 cert445
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked409 : Certificate.checkMask projection candidates clauses 105153283010668890487197472735891047824301915451985472169724072494469159833520333824566541921 24444985133877744377675365038653039470691985238814998070769289265856117026167357667839918464 cert409 = true := by
  exact Certificate.checkMask_split projection candidates clauses 105153283010668890487197472735891047824301915451985472169724072494469159833520333824566541921 24444985133877744377675365038653039470691985238814998070769289265856117026167357667839918464 105153283010668890487197472735891047824301915451985493947795555434530821489495209457732075105 24444985133877744377675365038653039470691985238815019848840772205917778682142233301005451648 ⟨134, of_decide_eq_true rfl⟩ cert410 cert445 (by decide +kernel) checked410 checked445
/-- The coverage subtree at node 407; `checked407` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert407 : Certificate 306 1228 1807 := .split ⟨305, of_decide_eq_true rfl⟩ cert408 cert409
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked407 : Certificate.checkMask projection candidates clauses 39968131767965335726607210706790946670654926854675512149367578115128958241093559226697825889 24444985133877744377675365038653039470691985238814998070769289265856117026167357667839918464 cert407 = true := by
  exact Certificate.checkMask_split projection candidates clauses 39968131767965335726607210706790946670654926854675512149367578115128958241093559226697825889 24444985133877744377675365038653039470691985238814998070769289265856117026167357667839918464 105153283010668890487197472735891047824301915451985472169724072494469159833520333824566541921 89630136376581299138265627067753140624338973836124958091125783645196318618594132265708634496 ⟨305, of_decide_eq_true rfl⟩ cert408 cert409 (by decide +kernel) checked408 checked409
/-- The coverage subtree at node 405; `checked405` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert405 : Certificate 306 1228 1807 := .split ⟨117, of_decide_eq_true rfl⟩ cert406 cert407
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked405 : Certificate.checkMask projection candidates clauses 39968131767965335726607210706790946670654926854675512149201424615655843756980583344162782817 24444985133877744377675365038653039470691985238814998070769289265856117026167357667839918464 cert405 = true := by
  exact Certificate.checkMask_split projection candidates clauses 39968131767965335726607210706790946670654926854675512149201424615655843756980583344162782817 24444985133877744377675365038653039470691985238814998070769289265856117026167357667839918464 39968131767965335726607210706790946670654926854675512149367578115128958241093559226697825889 24444985133877744377675365038653039470691985238814998070935442765329231510280333550374961536 ⟨117, of_decide_eq_true rfl⟩ cert406 cert407 (by decide +kernel) checked406 checked407
/-- The coverage subtree at node 403; `checked403` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert403 : Certificate 306 1228 1807 := .split ⟨304, of_decide_eq_true rfl⟩ cert404 cert405
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked403 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896093831432556020532139023177425985742960767196045228424801 24444985133877744377675365038653039470691985238814998070769289265856117026167357667839918464 cert403 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312079692240896093831432556020532139023177425985742960767196045228424801 24444985133877744377675365038653039470691985238814998070769289265856117026167357667839918464 39968131767965335726607210706790946670654926854675512149201424615655843756980583344162782817 57037560755229521757970496053203090047515479537469978080947536455526217822380744966774276480 ⟨304, of_decide_eq_true rfl⟩ cert404 cert405 (by decide +kernel) checked404 checked405
/-- The coverage subtree at node 474; `checked474` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert474 : Certificate 306 1228 1807 := (.reject ⟨89, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked474 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896093831432556020532139023177425985742960767196045232619105 24444985133877744377675365038653039470691985238814998070769289265856117026167357667835724160 cert474 = true := by
  decide +kernel
/-- The coverage subtree at node 402; `checked402` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert402 : Certificate 306 1228 1807 := .split ⟨22, of_decide_eq_true rfl⟩ cert403 cert474
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked402 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896093831432556020532139023177425985742960767196045228424801 24444985133877744377675365038653039470691985238814998070769289265856117026167357667835724160 cert402 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312079692240896093831432556020532139023177425985742960767196045228424801 24444985133877744377675365038653039470691985238814998070769289265856117026167357667835724160 7375556146613558346312079692240896093831432556020532139023177425985742960767196045232619105 24444985133877744377675365038653039470691985238814998070769289265856117026167357667839918464 ⟨22, of_decide_eq_true rfl⟩ cert403 cert474 (by decide +kernel) checked403 checked474
/-- The coverage subtree at node 475; `checked475` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert475 : Certificate 306 1228 1807 := (.reject ⟨1453, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked475 : Certificate.checkMask projection candidates clauses 23671843957289447036459645199515921382243179705348022144112301020820793358873889694695603809 8148697323201855687527799531378014182280238089487508065680165671021066628060664018368545152 cert475 = true := by
  decide +kernel
/-- The coverage subtree at node 401; `checked401` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert401 : Certificate 306 1228 1807 := .split ⟨303, of_decide_eq_true rfl⟩ cert402 cert475
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked401 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896093831432556020532139023177425985742960767196045228424801 8148697323201855687527799531378014182280238089487508065680165671021066628060664018368545152 cert401 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312079692240896093831432556020532139023177425985742960767196045228424801 8148697323201855687527799531378014182280238089487508065680165671021066628060664018368545152 23671843957289447036459645199515921382243179705348022144112301020820793358873889694695603809 24444985133877744377675365038653039470691985238814998070769289265856117026167357667835724160 ⟨303, of_decide_eq_true rfl⟩ cert402 cert475 (by decide +kernel) checked402 checked475
/-- The coverage subtree at node 476; `checked476` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert476 : Certificate 306 1228 1807 := (.reject ⟨1396, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked476 : Certificate.checkMask projection candidates clauses 7375571687964696152144647047936150681982685695275244556139347440485020872001477686896410209 8148681781850717881695232175682759594128984950232795648563995656521788716826382376700559744 cert476 = true := by
  decide +kernel
/-- The coverage subtree at node 400; `checked400` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert400 : Certificate 306 1228 1807 := .split ⟨283, of_decide_eq_true rfl⟩ cert401 cert476
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked400 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896093831432556020532139023177425985742960767196045228424801 8148681781850717881695232175682759594128984950232795648563995656521788716826382376700559744 cert400 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312079692240896093831432556020532139023177425985742960767196045228424801 8148681781850717881695232175682759594128984950232795648563995656521788716826382376700559744 7375571687964696152144647047936150681982685695275244556139347440485020872001477686896410209 8148697323201855687527799531378014182280238089487508065680165671021066628060664018368545152 ⟨283, of_decide_eq_true rfl⟩ cert401 cert476 (by decide +kernel) checked401 checked476
/-- The coverage subtree at node 477; `checked477` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert477 : Certificate 306 1228 1807 := (.reject ⟨1398, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked477 : Certificate.checkMask projection candidates clauses 7375587229315833957977214403631405270133938834529956973255517454984298783235759328564395617 8148650699148442270030097464292250417826478671723370814331655627523232894357819093364588928 cert477 = true := by
  decide +kernel
/-- The coverage subtree at node 399; `checked399` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert399 : Certificate 306 1228 1807 := .split ⟨284, of_decide_eq_true rfl⟩ cert400 cert477
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked399 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896093831432556020532139023177425985742960767196045228424801 8148650699148442270030097464292250417826478671723370814331655627523232894357819093364588928 cert399 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312079692240896093831432556020532139023177425985742960767196045228424801 8148650699148442270030097464292250417826478671723370814331655627523232894357819093364588928 7375587229315833957977214403631405270133938834529956973255517454984298783235759328564395617 8148681781850717881695232175682759594128984950232795648563995656521788716826382376700559744 ⟨284, of_decide_eq_true rfl⟩ cert400 cert477 (by decide +kernel) checked400 checked477
/-- The coverage subtree at node 478; `checked478` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert478 : Certificate 306 1228 1807 := (.reject ⟨638, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked478 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896093831432556020532144340089409125406452382424286349803105 8148650699148442270030097464292250417826478671723370809014743644383569402742590852243210624 cert478 = true := by
  decide +kernel
/-- The coverage subtree at node 398; `checked398` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert398 : Certificate 306 1228 1807 := .split ⟨122, of_decide_eq_true rfl⟩ cert399 cert478
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked398 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896093831432556020532139023177425985742960767196045228424801 8148650699148442270030097464292250417826478671723370809014743644383569402742590852243210624 cert398 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312079692240896093831432556020532139023177425985742960767196045228424801 8148650699148442270030097464292250417826478671723370809014743644383569402742590852243210624 7375556146613558346312079692240896093831432556020532144340089409125406452382424286349803105 8148650699148442270030097464292250417826478671723370814331655627523232894357819093364588928 ⟨122, of_decide_eq_true rfl⟩ cert399 cert478 (by decide +kernel) checked399 checked478
/-- The coverage subtree at node 479; `checked479` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert479 : Certificate 306 1228 1807 := (.reject ⟨1391, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked479 : Certificate.checkMask projection candidates clauses 7375563917289127249228363370088523387907059125647888347581262433235381916384336866062417505 8148642928472873367113813786444623123750852102096014600456658637133930447125450031409217920 cert479 = true := by
  decide +kernel
/-- The coverage subtree at node 397; `checked397` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert397 : Certificate 306 1228 1807 := .split ⟨282, of_decide_eq_true rfl⟩ cert398 cert479
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked397 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896093831432556020532139023177425985742960767196045228424801 8148642928472873367113813786444623123750852102096014600456658637133930447125450031409217920 cert397 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312079692240896093831432556020532139023177425985742960767196045228424801 8148642928472873367113813786444623123750852102096014600456658637133930447125450031409217920 7375563917289127249228363370088523387907059125647888347581262433235381916384336866062417505 8148650699148442270030097464292250417826478671723370809014743644383569402742590852243210624 ⟨282, of_decide_eq_true rfl⟩ cert398 cert479 (by decide +kernel) checked398 checked479
/-- The coverage subtree at node 480; `checked480` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert480 : Certificate 306 1228 1807 := (.reject ⟨1376, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked480 : Certificate.checkMask projection candidates clauses 7375557117948004459176615151971849505590885877223951665092938051891947830219338647832673889 8148641957138427254249278326713669711991398780892595074386898011227725577673307428804968832 cert480 = true := by
  decide +kernel
/-- The coverage subtree at node 396; `checked396` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert396 : Certificate 306 1228 1807 := .split ⟨279, of_decide_eq_true rfl⟩ cert397 cert480
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked396 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896093831432556020532139023177425985742960767196045228424801 8148641957138427254249278326713669711991398780892595074386898011227725577673307428804968832 cert396 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312079692240896093831432556020532139023177425985742960767196045228424801 8148641957138427254249278326713669711991398780892595074386898011227725577673307428804968832 7375557117948004459176615151971849505590885877223951665092938051891947830219338647832673889 8148642928472873367113813786444623123750852102096014600456658637133930447125450031409217920 ⟨279, of_decide_eq_true rfl⟩ cert397 cert480 (by decide +kernel) checked397 checked480
/-- The coverage subtree at node 481; `checked481` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert481 : Certificate 306 1228 1807 := (.reject ⟨1303, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked481 : Certificate.checkMask projection candidates clauses 7375556146613558346312093172214229669151329889528075648838514244557954231053436597033549409 8148641957138427254249264846740336136671501447385051564571561192655514307387066876999844224 cert481 = true := by
  decide +kernel
/-- The coverage subtree at node 395; `checked395` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert395 : Certificate 306 1228 1807 := .split ⟨223, of_decide_eq_true rfl⟩ cert396 cert481
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked395 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896093831432556020532139023177425985742960767196045228424801 8148641957138427254249264846740336136671501447385051564571561192655514307387066876999844224 cert395 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312079692240896093831432556020532139023177425985742960767196045228424801 8148641957138427254249264846740336136671501447385051564571561192655514307387066876999844224 7375556146613558346312093172214229669151329889528075648838514244557954231053436597033549409 8148641957138427254249278326713669711991398780892595074386898011227725577673307428804968832 ⟨223, of_decide_eq_true rfl⟩ cert396 cert481 (by decide +kernel) checked396 checked481
/-- The coverage subtree at node 482; `checked482` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert482 : Certificate 306 1228 1807 := (.reject ⟨1301, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked482 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896093831432556020532139023177425985742960767196045295533665 8148641957138427254249264846740336136671501447385051564571561192655514307387066876932735360 cert482 = true := by
  decide +kernel
/-- The coverage subtree at node 394; `checked394` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert394 : Certificate 306 1228 1807 := .split ⟨26, of_decide_eq_true rfl⟩ cert395 cert482
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked394 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896093831432556020532139023177425985742960767196045228424801 8148641957138427254249264846740336136671501447385051564571561192655514307387066876932735360 cert394 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312079692240896093831432556020532139023177425985742960767196045228424801 8148641957138427254249264846740336136671501447385051564571561192655514307387066876932735360 7375556146613558346312079692240896093831432556020532139023177425985742960767196045295533665 8148641957138427254249264846740336136671501447385051564571561192655514307387066876999844224 ⟨26, of_decide_eq_true rfl⟩ cert395 cert482 (by decide +kernel) checked395 checked482
/-- The coverage subtree at node 483; `checked483` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert483 : Certificate 306 1228 1807 := (.reject ⟨863, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked483 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896094022994498628768246317970804379531608719538435501375073 8148641957138427254249264846740336136479939504776815457276767814261725659434724486659785088 cert483 = true := by
  decide +kernel
/-- The coverage subtree at node 393; `checked393` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert393 : Certificate 306 1228 1807 := .split ⟨177, of_decide_eq_true rfl⟩ cert394 cert483
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked393 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896093831432556020532139023177425985742960767196045228424801 8148641957138427254249264846740336136479939504776815457276767814261725659434724486659785088 cert393 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312079692240896093831432556020532139023177425985742960767196045228424801 8148641957138427254249264846740336136479939504776815457276767814261725659434724486659785088 7375556146613558346312079692240896094022994498628768246317970804379531608719538435501375073 8148641957138427254249264846740336136671501447385051564571561192655514307387066876932735360 ⟨177, of_decide_eq_true rfl⟩ cert394 cert483 (by decide +kernel) checked394 checked483
/-- The coverage subtree at node 484; `checked484` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert484 : Certificate 306 1228 1807 := (.reject ⟨1240, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked484 : Certificate.checkMask projection candidates clauses 7375556146613572820323234356765324040204558642009013797771260631056247892965197034369629793 8148641957138412780238110182215908190106813418788333798528684609191220727236723497518580096 cert484 = true := by
  decide +kernel
/-- The coverage subtree at node 392; `checked392` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert392 : Certificate 306 1228 1807 := .split ⟨253, of_decide_eq_true rfl⟩ cert393 cert484
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked392 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896093831432556020532139023177425985742960767196045228424801 8148641957138412780238110182215908190106813418788333798528684609191220727236723497518580096 cert392 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312079692240896093831432556020532139023177425985742960767196045228424801 8148641957138412780238110182215908190106813418788333798528684609191220727236723497518580096 7375556146613572820323234356765324040204558642009013797771260631056247892965197034369629793 8148641957138427254249264846740336136479939504776815457276767814261725659434724486659785088 ⟨253, of_decide_eq_true rfl⟩ cert393 cert484 (by decide +kernel) checked393 checked484
/-- The coverage subtree at node 485; `checked485` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert485 : Certificate 306 1228 1807 := (.reject ⟨256, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked485 : Certificate.checkMask projection candidates clauses 7375556146613558346312083062234229487661406889397418016477011630628795778338756183179705953 8148641957138412780238106812222574796276839085411447921074850404548167909665163359567298944 cert485 = true := by
  decide +kernel
/-- The coverage subtree at node 391; `checked391` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert391 : Certificate 306 1228 1807 := .split ⟨221, of_decide_eq_true rfl⟩ cert392 cert485
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked391 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896093831432556020532139023177425985742960767196045228424801 8148641957138412780238106812222574796276839085411447921074850404548167909665163359567298944 cert391 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312079692240896093831432556020532139023177425985742960767196045228424801 8148641957138412780238106812222574796276839085411447921074850404548167909665163359567298944 7375556146613558346312083062234229487661406889397418016477011630628795778338756183179705953 8148641957138412780238110182215908190106813418788333798528684609191220727236723497518580096 ⟨221, of_decide_eq_true rfl⟩ cert392 cert485 (by decide +kernel) checked392 checked485
/-- The coverage subtree at node 486; `checked486` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert486 : Certificate 306 1228 1807 := (.reject ⟨1250, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked486 : Certificate.checkMask projection candidates clauses 7375556146613789930490554324631743235801449931836238678992508707113821875935211871487704673 8148641957138181196059632179831727654306821709595741381105519123420088994497147533308019072 cert486 = true := by
  decide +kernel
/-- The coverage subtree at node 390; `checked390` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert390 : Certificate 306 1228 1807 := .split ⟨257, of_decide_eq_true rfl⟩ cert391 cert486
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked390 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896093831432556020532139023177425985742960767196045228424801 8148641957138181196059632179831727654306821709595741381105519123420088994497147533308019072 cert390 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312079692240896093831432556020532139023177425985742960767196045228424801 8148641957138181196059632179831727654306821709595741381105519123420088994497147533308019072 7375556146613789930490554324631743235801449931836238678992508707113821875935211871487704673 8148641957138412780238106812222574796276839085411447921074850404548167909665163359567298944 ⟨257, of_decide_eq_true rfl⟩ cert391 cert486 (by decide +kernel) checked391 checked486
/-- The coverage subtree at node 487; `checked487` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert487 : Certificate 306 1228 1807 := (.reject ⟨1234, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked487 : Certificate.checkMask projection candidates clauses 7375556146613559250937776858773672840479752936394812242694932626302649519029571107049750113 8148641957138180291433935013298950907658501329221461277433763923103182436234772471486693760 cert487 = true := by
  decide +kernel
/-- The coverage subtree at node 389; `checked389` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert389 : Certificate 306 1228 1807 := .split ⟨249, of_decide_eq_true rfl⟩ cert390 cert487
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked389 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896093831432556020532139023177425985742960767196045228424801 8148641957138180291433935013298950907658501329221461277433763923103182436234772471486693760 cert389 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312079692240896093831432556020532139023177425985742960767196045228424801 8148641957138180291433935013298950907658501329221461277433763923103182436234772471486693760 7375556146613559250937776858773672840479752936394812242694932626302649519029571107049750113 8148641957138181196059632179831727654306821709595741381105519123420088994497147533308019072 ⟨249, of_decide_eq_true rfl⟩ cert390 cert487 (by decide +kernel) checked390 checked487
/-- The coverage subtree at node 488; `checked488` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert488 : Certificate 306 1228 1807 := (.reject ⟨1230, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked488 : Certificate.checkMask projection candidates clauses 7375556146613558798624928275507284467155592746207672190859055026144196239898383576139087457 8148641957138179839121086430032562534334341139034321225597886322944729157103584940576031104 cert488 = true := by
  decide +kernel
/-- The coverage subtree at node 388; `checked388` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert388 : Certificate 306 1228 1807 := .split ⟨248, of_decide_eq_true rfl⟩ cert389 cert488
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked388 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896093831432556020532139023177425985742960767196045228424801 8148641957138179839121086430032562534334341139034321225597886322944729157103584940576031104 cert388 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312079692240896093831432556020532139023177425985742960767196045228424801 8148641957138179839121086430032562534334341139034321225597886322944729157103584940576031104 7375556146613558798624928275507284467155592746207672190859055026144196239898383576139087457 8148641957138180291433935013298950907658501329221461277433763923103182436234772471486693760 ⟨248, of_decide_eq_true rfl⟩ cert389 cert488 (by decide +kernel) checked389 checked488
/-- The coverage subtree at node 489; `checked489` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert489 : Certificate 306 1228 1807 := (.reject ⟨1226, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked489 : Certificate.checkMask projection candidates clauses 7375556146613558572468503983874090280493512651114102164941116226064969600332789810683756129 8148641957138179612964662138399368347672261043940751199679947522865502517537991175120699776 cert489 = true := by
  decide +kernel
/-- The coverage subtree at node 387; `checked387` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert387 : Certificate 306 1228 1807 := .split ⟨247, of_decide_eq_true rfl⟩ cert388 cert489
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked387 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896093831432556020532139023177425985742960767196045228424801 8148641957138179612964662138399368347672261043940751199679947522865502517537991175120699776 cert387 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312079692240896093831432556020532139023177425985742960767196045228424801 8148641957138179612964662138399368347672261043940751199679947522865502517537991175120699776 7375556146613558572468503983874090280493512651114102164941116226064969600332789810683756129 8148641957138179839121086430032562534334341139034321225597886322944729157103584940576031104 ⟨247, of_decide_eq_true rfl⟩ cert388 cert489 (by decide +kernel) checked388 checked489
/-- The coverage subtree at node 490; `checked490` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert490 : Certificate 306 1228 1807 := (.reject ⟨1180, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked490 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896486150291017688079878760016376464893967164411324230581857 8148641957138179612964662138399367955353402582273203459943108572386351511140775896118542720 cert490 = true := by
  decide +kernel
/-- The coverage subtree at node 386; `checked386` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert386 : Certificate 306 1228 1807 := .split ⟨188, of_decide_eq_true rfl⟩ cert387 cert490
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked386 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896093831432556020532139023177425985742960767196045228424801 8148641957138179612964662138399367955353402582273203459943108572386351511140775896118542720 cert386 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312079692240896093831432556020532139023177425985742960767196045228424801 8148641957138179612964662138399367955353402582273203459943108572386351511140775896118542720 7375556146613558346312079692240896486150291017688079878760016376464893967164411324230581857 8148641957138179612964662138399368347672261043940751199679947522865502517537991175120699776 ⟨188, of_decide_eq_true rfl⟩ cert387 cert490 (by decide +kernel) checked387 checked490
/-- The coverage subtree at node 491; `checked491` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert491 : Certificate 306 1228 1807 := (.reject ⟨1163, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked491 : Certificate.checkMask projection candidates clauses 7375556146613558346367293663015220604130910602918748342642786297763106053208496239018819169 8148641957138179612909448167625043445053924535374987256323499700608988418699475702328148352 cert491 = true := by
  decide +kernel
/-- The coverage subtree at node 385; `checked385` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert385 : Certificate 306 1228 1807 := .split ⟨235, of_decide_eq_true rfl⟩ cert386 cert491
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked385 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896093831432556020532139023177425985742960767196045228424801 8148641957138179612909448167625043445053924535374987256323499700608988418699475702328148352 cert385 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312079692240896093831432556020532139023177425985742960767196045228424801 8148641957138179612909448167625043445053924535374987256323499700608988418699475702328148352 7375556146613558346367293663015220604130910602918748342642786297763106053208496239018819169 8148641957138179612964662138399367955353402582273203459943108572386351511140775896118542720 ⟨235, of_decide_eq_true rfl⟩ cert386 cert491 (by decide +kernel) checked386 checked491
/-- The coverage subtree at node 492; `checked492` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert492 : Certificate 306 1228 1807 := (.reject ⟨994, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked492 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692242503031875691546296074101115518588588265163760978838063726177 8148641957138179612909448167623436507009665545099445294231158538006466215705692909492846976 cert492 = true := by
  decide +kernel
/-- The coverage subtree at node 384; `checked384` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert384 : Certificate 306 1228 1807 := .split ⟨200, of_decide_eq_true rfl⟩ cert385 cert492
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked384 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896093831432556020532139023177425985742960767196045228424801 8148641957138179612909448167623436507009665545099445294231158538006466215705692909492846976 cert384 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312079692240896093831432556020532139023177425985742960767196045228424801 8148641957138179612909448167623436507009665545099445294231158538006466215705692909492846976 7375556146613558346312079692242503031875691546296074101115518588588265163760978838063726177 8148641957138179612909448167625043445053924535374987256323499700608988418699475702328148352 ⟨200, of_decide_eq_true rfl⟩ cert385 cert492 (by decide +kernel) checked385 checked492
/-- The coverage subtree at node 493; `checked493` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert493 : Certificate 306 1228 1807 := (.reject ⟨967, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked493 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240996527459198742912753511653948748648400598454307469780631137 8148641957138179612909448167623336073381899358207223921600387215343808578018581484940640640 cert493 = true := by
  decide +kernel
/-- The coverage subtree at node 383; `checked383` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert383 : Certificate 306 1228 1807 := .split ⟨196, of_decide_eq_true rfl⟩ cert384 cert493
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked383 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896093831432556020532139023177425985742960767196045228424801 8148641957138179612909448167623336073381899358207223921600387215343808578018581484940640640 cert383 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312079692240896093831432556020532139023177425985742960767196045228424801 8148641957138179612909448167623336073381899358207223921600387215343808578018581484940640640 7375556146613558346312079692240996527459198742912753511653948748648400598454307469780631137 8148641957138179612909448167623436507009665545099445294231158538006466215705692909492846976 ⟨196, of_decide_eq_true rfl⟩ cert384 cert493 (by decide +kernel) checked384 checked493
/-- The coverage subtree at node 381; `checked381` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert381 : Certificate 306 1228 1807 := .split ⟨185, of_decide_eq_true rfl⟩ cert382 cert383
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked381 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557175849084967544135353155169 8148641957138179612909448167623336073381899358207223921600387215343808578018581484940640640 cert381 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557175849084967544135353155169 8148641957138179612909448167623336073381899358207223921600387215343808578018581484940640640 7375556146613558346312079692240896093831432556020532139023177425985742960767196045228424801 8148641957138179612909448167623336122421756665915667389067492084153702453818233394815910272 ⟨185, of_decide_eq_true rfl⟩ cert382 cert383 (by decide +kernel) checked382 checked383
/-- The coverage subtree at node 379; `checked379` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert379 : Certificate 306 1228 1807 := .split ⟨84, of_decide_eq_true rfl⟩ cert380 cert381
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked379 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557856353 8148641957138179612909448167623336073381899358207223921600387215343808578018581484940640640 cert379 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557856353 8148641957138179612909448167623336073381899358207223921600387215343808578018581484940640640 7375556146613558346312079692240896044791575248312088671556072557175849084967544135353155169 8148641957138179612909448167623336073381899358207223921600387215363151391132415551735939456 ⟨84, of_decide_eq_true rfl⟩ cert380 cert381 (by decide +kernel) checked380 checked381
/-- The coverage subtree at node 494; `checked494` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert494 : Certificate 306 1228 1807 := (.reject ⟨894, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked494 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896069311503902166310405289624991561453209753536023495491169 8148641957138179612909448167623336048861970704353002187866834780938861640118755530003005824 cert494 = true := by
  decide +kernel
/-- The coverage subtree at node 378; `checked378` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert378 : Certificate 306 1228 1807 := .split ⟨184, of_decide_eq_true rfl⟩ cert379 cert494
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked378 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557856353 8148641957138179612909448167623336048861970704353002187866834780938861640118755530003005824 cert378 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557856353 8148641957138179612909448167623336048861970704353002187866834780938861640118755530003005824 7375556146613558346312079692240896069311503902166310405289624991561453209753536023495491169 8148641957138179612909448167623336073381899358207223921600387215343808578018581484940640640 ⟨184, of_decide_eq_true rfl⟩ cert379 cert494 (by decide +kernel) checked379 checked494
/-- The coverage subtree at node 495; `checked495` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert495 : Certificate 306 1228 1807 := (.reject ⟨832, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked495 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791581094318637995167745371895837136985788692288028257 8148641957138179612909448167623336048861964858346452864255161966199530774986676906272833920 cert495 = true := by
  decide +kernel
/-- The coverage subtree at node 377; `checked377` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert377 : Certificate 306 1228 1807 := .split ⟨162, of_decide_eq_true rfl⟩ cert378 cert495
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked377 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557856353 8148641957138179612909448167623336048861964858346452864255161966199530774986676906272833920 cert377 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557856353 8148641957138179612909448167623336048861964858346452864255161966199530774986676906272833920 7375556146613558346312079692240896044791581094318637995167745371895837136985788692288028257 8148641957138179612909448167623336048861970704353002187866834780938861640118755530003005824 ⟨162, of_decide_eq_true rfl⟩ cert378 cert495 (by decide +kernel) checked378 checked495
/-- The coverage subtree at node 496; `checked496` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert496 : Certificate 306 1228 1807 := (.reject ⟨825, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked496 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575613687498004281802108077714450924464982540992097 8148641957138179612909448167623336048861964492971043531529432415278322595915921992289698176 cert496 = true := by
  decide +kernel
/-- The coverage subtree at node 376; `checked376` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert376 : Certificate 306 1228 1807 := .split ⟨158, of_decide_eq_true rfl⟩ cert377 cert496
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked376 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557856353 8148641957138179612909448167623336048861964492971043531529432415278322595915921992289698176 cert376 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557856353 8148641957138179612909448167623336048861964492971043531529432415278322595915921992289698176 7375556146613558346312079692240896044791575613687498004281802108077714450924464982540992097 8148641957138179612909448167623336048861964858346452864255161966199530774986676906272833920 ⟨158, of_decide_eq_true rfl⟩ cert377 cert496 (by decide +kernel) checked377 checked496
/-- The coverage subtree at node 497; `checked497` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert497 : Certificate 306 1228 1807 := (.reject ⟨809, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked497 : Certificate.checkMask projection candidates clauses 7375556632280781402744347422106372750671301908913798434590952870109608706579781369859980897 8148641471470956556477180437757859342982237832369333768494552102325220161189850690987573632 cert497 = true := by
  decide +kernel
/-- The coverage subtree at node 375; `checked375` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert375 : Certificate 306 1228 1807 := .split ⟨278, of_decide_eq_true rfl⟩ cert376 cert497
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked375 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557856353 8148641471470956556477180437757859342982237832369333768494552102325220161189850690987573632 cert375 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557856353 8148641471470956556477180437757859342982237832369333768494552102325220161189850690987573632 7375556632280781402744347422106372750671301908913798434590952870109608706579781369859980897 8148641957138179612909448167623336048861964492971043531529432415278322595915921992289698176 ⟨278, of_decide_eq_true rfl⟩ cert376 cert497 (by decide +kernel) checked376 checked497
/-- The coverage subtree at node 373; `checked373` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert373 : Certificate 306 1228 1807 := .split ⟨19, of_decide_eq_true rfl⟩ cert374 cert375
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked373 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557332065 8148641471470956556477180437757859342982237832369333768494552102325220161189850690987573632 cert373 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557332065 8148641471470956556477180437757859342982237832369333768494552102325220161189850690987573632 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557856353 8148641471470956556477180437757859342982237832369333768494552102325220161189850690988097920 ⟨19, of_decide_eq_true rfl⟩ cert374 cert375 (by decide +kernel) checked374 checked375
/-- The coverage subtree at node 371; `checked371` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert371 : Certificate 306 1228 1807 := .split ⟨18, of_decide_eq_true rfl⟩ cert372 cert373
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked371 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557069921 8148641471470956556477180437757859342982237832369333768494552102325220161189850690987573632 cert371 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557069921 8148641471470956556477180437757859342982237832369333768494552102325220161189850690987573632 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557332065 8148641471470956556477180437757859342982237832369333768494552102325220161189850690987835776 ⟨18, of_decide_eq_true rfl⟩ cert372 cert373 (by decide +kernel) checked372 checked373
/-- The coverage subtree at node 498; `checked498` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert498 : Certificate 306 1228 1807 := (.reject ⟨221, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked498 : Certificate.checkMask projection candidates clauses 7375556146617263693167673810494450316311853261363393311065373055205768914541963288705547873 8148641471467251209621586319504305071461959819318029128985251604275957518501597470839095680 cert498 = true := by
  decide +kernel
/-- The coverage subtree at node 370; `checked370` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert370 : Certificate 306 1228 1807 := .split ⟨261, of_decide_eq_true rfl⟩ cert371 cert498
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked370 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557069921 8148641471467251209621586319504305071461959819318029128985251604275957518501597470839095680 cert370 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557069921 8148641471467251209621586319504305071461959819318029128985251604275957518501597470839095680 7375556146617263693167673810494450316311853261363393311065373055205768914541963288705547873 8148641471470956556477180437757859342982237832369333768494552102325220161189850690987573632 ⟨261, of_decide_eq_true rfl⟩ cert371 cert498 (by decide +kernel) checked371 checked498
/-- The coverage subtree at node 499; `checked499` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert499 : Certificate 306 1228 1807 := (.reject ⟨78, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked499 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068558118497 8148641471467251209621586319504305071461959819318029128985251604275957518501597470838047104 cert499 = true := by
  decide +kernel
/-- The coverage subtree at node 369; `checked369` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert369 : Certificate 306 1228 1807 := .split ⟨20, of_decide_eq_true rfl⟩ cert370 cert499
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked369 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557069921 8148641471467251209621586319504305071461959819318029128985251604275957518501597470838047104 cert369 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557069921 8148641471467251209621586319504305071461959819318029128985251604275957518501597470838047104 7375556146613558346312079692240896044791575248312088671556072557156506271853710068558118497 8148641471467251209621586319504305071461959819318029128985251604275957518501597470839095680 ⟨20, of_decide_eq_true rfl⟩ cert370 cert499 (by decide +kernel) checked370 checked499
/-- The coverage subtree at node 500; `checked500` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert500 : Certificate 306 1228 1807 := (.reject ⟨167, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked500 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853712267580325473 8148641471467251209621586319504305071461959819318029128985251604275957518501595271814791552 cert500 = true := by
  decide +kernel
/-- The coverage subtree at node 368; `checked368` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert368 : Certificate 306 1228 1807 := .split ⟨41, of_decide_eq_true rfl⟩ cert369 cert500
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked368 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557069921 8148641471467251209621586319504305071461959819318029128985251604275957518501595271814791552 cert368 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557069921 8148641471467251209621586319504305071461959819318029128985251604275957518501595271814791552 7375556146613558346312079692240896044791575248312088671556072557156506271853712267580325473 8148641471467251209621586319504305071461959819318029128985251604275957518501597470838047104 ⟨41, of_decide_eq_true rfl⟩ cert369 cert500 (by decide +kernel) checked369 checked500
/-- The coverage subtree at node 501; `checked501` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert501 : Certificate 306 1228 1807 := (.reject ⟨263, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked501 : Certificate.checkMask projection candidates clauses 15523700051951502691385862445878408688997448822975833674100634354574031470907056893290659425 497566129306864547803565866792427256086244654284126440689806858432319448248447081202048 cert501 = true := by
  decide +kernel
/-- The coverage subtree at node 367; `checked367` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert367 : Certificate 306 1228 1807 := .split ⟨302, of_decide_eq_true rfl⟩ cert368 cert501
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked367 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557069921 497566129306864547803565866792427256086244654284126440689806858432319448248447081202048 cert367 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557069921 497566129306864547803565866792427256086244654284126440689806858432319448248447081202048 15523700051951502691385862445878408688997448822975833674100634354574031470907056893290659425 8148641471467251209621586319504305071461959819318029128985251604275957518501595271814791552 ⟨302, of_decide_eq_true rfl⟩ cert368 cert501 (by decide +kernel) checked368 checked501
/-- The coverage subtree at node 502; `checked502` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert502 : Certificate 306 1228 1807 := (.reject ⟨718, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked502 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312175783842004317403152895753212601219202657 497566129306864547803565866792427256086244654197014154758046611785695548745914419069312 cert502 = true := by
  decide +kernel
/-- The coverage subtree at node 366; `checked366` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert366 : Certificate 306 1228 1807 := .split ⟨136, of_decide_eq_true rfl⟩ cert367 cert502
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked366 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557069921 497566129306864547803565866792427256086244654197014154758046611785695548745914419069312 cert366 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557069921 497566129306864547803565866792427256086244654197014154758046611785695548745914419069312 7375556146613558346312079692240896044791575248312175783842004317403152895753212601219202657 497566129306864547803565866792427256086244654284126440689806858432319448248447081202048 ⟨136, of_decide_eq_true rfl⟩ cert367 cert502 (by decide +kernel) checked367 checked502
/-- The coverage subtree at node 503; `checked503` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert503 : Certificate 306 1228 1807 := (.reject ⟨656, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked503 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312089011838439478094969735228317500325281377 497566129306864547803565866792427256086244654196673872391125673322232174138482650857856 cert503 = true := by
  decide +kernel
/-- The coverage subtree at node 365; `checked365` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert365 : Certificate 306 1228 1807 := .split ⟨128, of_decide_eq_true rfl⟩ cert366 cert503
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked365 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557069921 497566129306864547803565866792427256086244654196673872391125673322232174138482650857856 cert365 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557069921 497566129306864547803565866792427256086244654196673872391125673322232174138482650857856 7375556146613558346312079692240896044791575248312089011838439478094969735228317500325281377 497566129306864547803565866792427256086244654197014154758046611785695548745914419069312 ⟨128, of_decide_eq_true rfl⟩ cert366 cert503 (by decide +kernel) checked366 checked503
/-- The coverage subtree at node 504; `checked504` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert504 : Certificate 306 1228 1807 := (.reject ⟨641, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked504 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088682189896523435833255084166550799826529 497566129306864547803565866792427256086244654196663238567159393995248943682000408101248 cert504 = true := by
  decide +kernel
/-- The coverage subtree at node 364; `checked364` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert364 : Certificate 306 1228 1807 := .split ⟨123, of_decide_eq_true rfl⟩ cert365 cert504
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked364 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557069921 497566129306864547803565866792427256086244654196663238567159393995248943682000408101248 cert364 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557069921 497566129306864547803565866792427256086244654196663238567159393995248943682000408101248 7375556146613558346312079692240896044791575248312088682189896523435833255084166550799826529 497566129306864547803565866792427256086244654196673872391125673322232174138482650857856 ⟨123, of_decide_eq_true rfl⟩ cert365 cert504 (by decide +kernel) checked365 checked504
/-- The coverage subtree at node 505; `checked505` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert505 : Certificate 306 1228 1807 := (.reject ⟨630, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked505 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088671888379556102735240079661833627156065 497566129306864547803565866792427256086244654196662906260160447766280717730235338015104 cert505 = true := by
  decide +kernel
/-- The coverage subtree at node 363; `checked363` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert363 : Certificate 306 1228 1807 := .split ⟨118, of_decide_eq_true rfl⟩ cert364 cert505
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked363 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557069921 497566129306864547803565866792427256086244654196662906260160447766280717730235338015104 cert363 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557069921 497566129306864547803565866792427256086244654196662906260160447766280717730235338015104 7375556146613558346312079692240896044791575248312088671888379556102735240079661833627156065 497566129306864547803565866792427256086244654196663238567159393995248943682000408101248 ⟨118, of_decide_eq_true rfl⟩ cert364 cert505 (by decide +kernel) checked364 checked505
/-- The coverage subtree at node 506; `checked506` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert506 : Certificate 306 1228 1807 := (.reject ⟨572, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked506 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088671556092839566109923524134015808355937 497566129306864547803565866792427256086244654196662906239878038162629047306288086729088 cert506 = true := by
  decide +kernel
/-- The coverage subtree at node 362; `checked362` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert362 : Certificate 306 1228 1807 := .split ⟨104, of_decide_eq_true rfl⟩ cert363 cert506
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked362 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557069921 497566129306864547803565866792427256086244654196662906239878038162629047306288086729088 cert362 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557069921 497566129306864547803565866792427256086244654196662906239878038162629047306288086729088 7375556146613558346312079692240896044791575248312088671556092839566109923524134015808355937 497566129306864547803565866792427256086244654196662906260160447766280717730235338015104 ⟨104, of_decide_eq_true rfl⟩ cert363 cert506 (by decide +kernel) checked363 checked506
/-- The coverage subtree at node 507; `checked507` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert507 : Certificate 306 1228 1807 := (.reject ⟨545, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked507 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088671556075092457706728312513061963480673 497566129306864547803565866792427256086244654196662906237342736962172588503294680318336 cert507 = true := by
  decide +kernel
/-- The coverage subtree at node 361; `checked361` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert361 : Certificate 306 1228 1807 := .split ⟨101, of_decide_eq_true rfl⟩ cert362 cert507
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked361 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557069921 497566129306864547803565866792427256086244654196662906237342736962172588503294680318336 cert361 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557069921 497566129306864547803565866792427256086244654196662906237342736962172588503294680318336 7375556146613558346312079692240896044791575248312088671556075092457706728312513061963480673 497566129306864547803565866792427256086244654196662906239878038162629047306288086729088 ⟨101, of_decide_eq_true rfl⟩ cert362 cert507 (by decide +kernel) checked362 checked507
/-- The coverage subtree at node 508; `checked508` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert508 : Certificate 306 1228 1807 := (.reject ⟨536, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked508 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072715612831300382385255644970593 497566129306864547803565866792427256086244654196662906237184280637144059828107592417664 cert508 = true := by
  decide +kernel
/-- The coverage subtree at node 360; `checked360` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert360 : Certificate 306 1228 1807 := .split ⟨97, of_decide_eq_true rfl⟩ cert361 cert508
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked360 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557069921 497566129306864547803565866792427256086244654196662906237184280637144059828107592417664 cert360 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557069921 497566129306864547803565866792427256086244654196662906237184280637144059828107592417664 7375556146613558346312079692240896044791575248312088671556072715612831300382385255644970593 497566129306864547803565866792427256086244654196662906237342736962172588503294680318336 ⟨97, of_decide_eq_true rfl⟩ cert361 cert508 (by decide +kernel) checked361 checked508
/-- The coverage subtree at node 509; `checked509` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert509 : Certificate 306 1228 1807 := (.reject ⟨218, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked509 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072636384668786118047662101020257 497566129306864547803565866792427256086244654196662906237105052474629795490514048467328 cert509 = true := by
  decide +kernel
/-- The coverage subtree at node 359; `checked359` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert359 : Certificate 306 1228 1807 := .split ⟨96, of_decide_eq_true rfl⟩ cert360 cert509
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked359 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557069921 497566129306864547803565866792427256086244654196662906237105052474629795490514048467328 cert359 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557069921 497566129306864547803565866792427256086244654196662906237105052474629795490514048467328 7375556146613558346312079692240896044791575248312088671556072636384668786118047662101020257 497566129306864547803565866792427256086244654196662906237184280637144059828107592417664 ⟨96, of_decide_eq_true rfl⟩ cert360 cert509 (by decide +kernel) checked360 checked509
/-- The coverage subtree at node 510; `checked510` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert510 : Certificate 306 1228 1807 := (.reject ⟨525, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked510 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072596770587528985878865329045089 497566129306864547803565866792427256086244654196662906237065438393372663321717276492160 cert510 = true := by
  decide +kernel
/-- The coverage subtree at node 358; `checked358` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert358 : Certificate 306 1228 1807 := .split ⟨95, of_decide_eq_true rfl⟩ cert359 cert510
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked358 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557069921 497566129306864547803565866792427256086244654196662906237065438393372663321717276492160 cert358 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557069921 497566129306864547803565866792427256086244654196662906237065438393372663321717276492160 7375556146613558346312079692240896044791575248312088671556072596770587528985878865329045089 497566129306864547803565866792427256086244654196662906237105052474629795490514048467328 ⟨95, of_decide_eq_true rfl⟩ cert359 cert510 (by decide +kernel) checked359 checked510
/-- The coverage subtree at node 511; `checked511` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert511 : Certificate 306 1228 1807 := (.reject ⟨523, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked511 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072567060026586136752267750063713 497566129306864547803565866792427256086244654196662906237055534873058380279518083498368 cert511 = true := by
  decide +kernel
/-- The coverage subtree at node 357; `checked357` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert357 : Certificate 306 1228 1807 := .split ⟨93, of_decide_eq_true rfl⟩ cert358 cert511
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked357 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557069921 497566129306864547803565866792427256086244654196662906237055534873058380279518083498368 cert357 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557069921 497566129306864547803565866792427256086244654196662906237055534873058380279518083498368 7375556146613558346312079692240896044791575248312088671556072567060026586136752267750063713 497566129306864547803565866792427256086244654196662906237065438393372663321717276492160 ⟨93, of_decide_eq_true rfl⟩ cert358 cert511 (by decide +kernel) checked358 checked511
/-- The coverage subtree at node 512; `checked512` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert512 : Certificate 306 1228 1807 := (.reject ⟨484, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked512 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557195191898081378202147667553 497566129306864547803565866792427256086244654196662906237055496187432152611384492900736 cert512 = true := by
  decide +kernel
/-- The coverage subtree at node 356; `checked356` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert356 : Certificate 306 1228 1807 := .split ⟨85, of_decide_eq_true rfl⟩ cert357 cert512
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked356 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557069921 497566129306864547803565866792427256086244654196662906237055496187432152611384492900736 cert356 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557069921 497566129306864547803565866792427256086244654196662906237055496187432152611384492900736 7375556146613558346312079692240896044791575248312088671556072557195191898081378202147667553 497566129306864547803565866792427256086244654196662906237055534873058380279518083498368 ⟨85, of_decide_eq_true rfl⟩ cert357 cert512 (by decide +kernel) checked357 checked512
/-- The coverage subtree at node 513; `checked513` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert513 : Certificate 306 1228 1807 := (.reject ⟨476, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked513 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088674214528548726338017661324189117759073 497566129306864547803565866792427256086244654196660247781063926355686344997263932211584 cert513 = true := by
  decide +kernel
/-- The coverage subtree at node 355; `checked355` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert355 : Certificate 306 1228 1807 := .split ⟨121, of_decide_eq_true rfl⟩ cert356 cert513
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked355 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557069921 497566129306864547803565866792427256086244654196660247781063926355686344997263932211584 cert355 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557069921 497566129306864547803565866792427256086244654196660247781063926355686344997263932211584 7375556146613558346312079692240896044791575248312088674214528548726338017661324189117759073 497566129306864547803565866792427256086244654196662906237055496187432152611384492900736 ⟨121, of_decide_eq_true rfl⟩ cert356 cert513 (by decide +kernel) checked356 checked513
/-- The coverage subtree at node 514; `checked514` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert514 : Certificate 306 1228 1807 := (.reject ⟨409, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked514 : Certificate.checkMask projection candidates clauses 7375556146613558346312081377237562741706562415000531610282989659478032680639490137532710497 497566129306864547801880870125730341099077965753721520863961604829277559217194956571008 cert514 = true := by
  decide +kernel
/-- The coverage subtree at node 354; `checked354` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert354 : Certificate 306 1228 1807 := .split ⟨220, of_decide_eq_true rfl⟩ cert355 cert514
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked354 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557069921 497566129306864547801880870125730341099077965753721520863961604829277559217194956571008 cert354 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557069921 497566129306864547801880870125730341099077965753721520863961604829277559217194956571008 7375556146613558346312081377237562741706562415000531610282989659478032680639490137532710497 497566129306864547803565866792427256086244654196660247781063926355686344997263932211584 ⟨220, of_decide_eq_true rfl⟩ cert355 cert514 (by decide +kernel) checked355 checked514
/-- The coverage subtree at node 515; `checked515` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert515 : Certificate 306 1228 1807 := (.reject ⟨382, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked515 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156510994220192938202283617 497566129306864547801880870125730341099077965753721520863961604824555192734325311357312 cert515 = true := by
  decide +kernel
/-- The coverage subtree at node 353; `checked353` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert353 : Certificate 306 1228 1807 := .split ⟨72, of_decide_eq_true rfl⟩ cert354 cert515
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked353 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557069921 497566129306864547801880870125730341099077965753721520863961604824555192734325311357312 cert353 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557069921 497566129306864547801880870125730341099077965753721520863961604824555192734325311357312 7375556146613558346312079692240896044791575248312088671556072557156510994220192938202283617 497566129306864547801880870125730341099077965753721520863961604829277559217194956571008 ⟨72, of_decide_eq_true rfl⟩ cert354 cert515 (by decide +kernel) checked354 checked515
/-- The coverage subtree at node 516; `checked516` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert516 : Certificate 306 1228 1807 := (.reject ⟨367, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked516 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692241096912047107622096531416817615202481821547227932917661482593 497566129306864547801880869924863085566704181310976259321316279509279818511476206944640 cert516 = true := by
  decide +kernel
/-- The coverage subtree at node 352; `checked352` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert352 : Certificate 306 1228 1807 := .split ⟨197, of_decide_eq_true rfl⟩ cert353 cert516
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked352 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557069921 497566129306864547801880869924863085566704181310976259321316279509279818511476206944640 cert352 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557069921 497566129306864547801880869924863085566704181310976259321316279509279818511476206944640 7375556146613558346312079692241096912047107622096531416817615202481821547227932917661482593 497566129306864547801880870125730341099077965753721520863961604824555192734325311357312 ⟨197, of_decide_eq_true rfl⟩ cert353 cert516 (by decide +kernel) checked353 checked516
/-- The coverage subtree at node 517; `checked517` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert517 : Certificate 306 1228 1807 := (.reject ⟨316, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked517 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506273006631573163916897 497566129306864547801880869924863085566704181310976259321316279509278665589971600097664 cert517 = true := by
  decide +kernel
/-- The coverage subtree at node 351; `checked351` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert351 : Certificate 306 1228 1807 := .split ⟨60, of_decide_eq_true rfl⟩ cert352 cert517
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked351 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557069921 497566129306864547801880869924863085566704181310976259321316279509278665589971600097664 cert351 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557069921 497566129306864547801880869924863085566704181310976259321316279509278665589971600097664 7375556146613558346312079692240896044791575248312088671556072557156506273006631573163916897 497566129306864547801880869924863085566704181310976259321316279509279818511476206944640 ⟨60, of_decide_eq_true rfl⟩ cert352 cert517 (by decide +kernel) checked352 checked517
/-- The coverage subtree at node 518; `checked518` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert518 : Certificate 306 1228 1807 := (.reject ⟨164, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked518 : Certificate.checkMask projection candidates clauses 7376053469849968132954235074489042865631675704462886019273513021133399431350722601932602977 242892897077905646498621778042245466248030513628541880852302616119168577438224564608 cert518 = true := by
  decide +kernel
/-- The coverage subtree at node 350; `checked350` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert350 : Certificate 306 1228 1807 := .split ⟨288, of_decide_eq_true rfl⟩ cert351 cert518
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked350 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557069921 242892897077905646498621778042245466248030513628541880852302616119168577438224564608 cert350 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557069921 242892897077905646498621778042245466248030513628541880852302616119168577438224564608 7376053469849968132954235074489042865631675704462886019273513021133399431350722601932602977 497566129306864547801880869924863085566704181310976259321316279509278665589971600097664 ⟨288, of_decide_eq_true rfl⟩ cert351 cert518 (by decide +kernel) checked351 checked518
/-- The coverage subtree at node 519; `checked519` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert519 : Certificate 306 1228 1807 := (.reject ⟨27, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked519 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557070049 242892897077905646498621778042245466248030513628541880852302616119168577438224564480 cert519 = true := by
  decide +kernel
/-- The coverage subtree at node 349; `checked349` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert349 : Certificate 306 1228 1807 := .split ⟨7, of_decide_eq_true rfl⟩ cert350 cert519
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked349 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557069921 242892897077905646498621778042245466248030513628541880852302616119168577438224564480 cert349 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557069921 242892897077905646498621778042245466248030513628541880852302616119168577438224564480 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557070049 242892897077905646498621778042245466248030513628541880852302616119168577438224564608 ⟨7, of_decide_eq_true rfl⟩ cert350 cert519 (by decide +kernel) checked350 checked519
/-- The coverage subtree at node 520; `checked520` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert520 : Certificate 306 1228 1807 := (.reject ⟨305, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked520 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557166177678410627101954719329 242892897077905646498621778042245466248030513628541880852292944712611660404826915072 cert520 = true := by
  decide +kernel
/-- The coverage subtree at node 348; `checked348` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert348 : Certificate 306 1228 1807 := .split ⟨83, of_decide_eq_true rfl⟩ cert349 cert520
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked348 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557069921 242892897077905646498621778042245466248030513628541880852292944712611660404826915072 cert348 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557069921 242892897077905646498621778042245466248030513628541880852292944712611660404826915072 7375556146613558346312079692240896044791575248312088671556072557166177678410627101954719329 242892897077905646498621778042245466248030513628541880852302616119168577438224564480 ⟨83, of_decide_eq_true rfl⟩ cert349 cert520 (by decide +kernel) checked349 checked520
/-- The coverage subtree at node 521; `checked521` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert521 : Certificate 306 1228 1807 := (.reject ⟨169, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked521 : Certificate.checkMask projection candidates clauses 7375556146613558346312079693886400602112781290467057854113423062139242137487289931905678945 242892897077905646496976273484924260205875544445984530347310208846978080541478306048 cert521 = true := by
  decide +kernel
/-- The coverage subtree at node 347; `checked347` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert347 : Certificate 306 1228 1807 := .split ⟨210, of_decide_eq_true rfl⟩ cert348 cert521
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked347 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557069921 242892897077905646496976273484924260205875544445984530347310208846978080541478306048 cert347 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557069921 242892897077905646496976273484924260205875544445984530347310208846978080541478306048 7375556146613558346312079693886400602112781290467057854113423062139242137487289931905678945 242892897077905646498621778042245466248030513628541880852292944712611660404826915072 ⟨210, of_decide_eq_true rfl⟩ cert348 cert521 (by decide +kernel) checked348 checked521
/-- The coverage subtree at node 522; `checked522` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert522 : Certificate 306 1228 1807 := (.reject ⟨262, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked522 : Certificate.checkMask projection candidates clauses 7375556389447169874528213557173634397731438578612943553073512713633057489216745719208132193 59285549689512632043535131984396875574689564467090190833657629615044890827243776 cert522 = true := by
  decide +kernel
/-- The coverage subtree at node 346; `checked346` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert346 : Certificate 306 1228 1807 := .split ⟨277, of_decide_eq_true rfl⟩ cert347 cert522
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked346 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557069921 59285549689512632043535131984396875574689564467090190833657629615044890827243776 cert346 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557069921 59285549689512632043535131984396875574689564467090190833657629615044890827243776 7375556389447169874528213557173634397731438578612943553073512713633057489216745719208132193 242892897077905646496976273484924260205875544445984530347310208846978080541478306048 ⟨277, of_decide_eq_true rfl⟩ cert347 cert522 (by decide +kernel) checked347 checked522
/-- The coverage subtree at node 523; `checked523` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert523 : Certificate 306 1228 1807 := (.reject ⟨259, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked523 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088692823720489715160238314623033042583137 59285549689512632043535131984396875574689543199442258275003663154131926341730560 cert523 = true := by
  decide +kernel
/-- The coverage subtree at node 345; `checked345` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert345 : Certificate 306 1228 1807 := .split ⟨124, of_decide_eq_true rfl⟩ cert346 cert523
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked345 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557069921 59285549689512632043535131984396875574689543199442258275003663154131926341730560 cert345 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557069921 59285549689512632043535131984396875574689543199442258275003663154131926341730560 7375556146613558346312079692240896044791575248312088692823720489715160238314623033042583137 59285549689512632043535131984396875574689564467090190833657629615044890827243776 ⟨124, of_decide_eq_true rfl⟩ cert346 cert523 (by decide +kernel) checked346 checked523
/-- The coverage subtree at node 524; `checked524` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert524 : Certificate 306 1228 1807 := (.reject ⟨178, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked524 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156507452445330785968373345 59285549689512632043535131984396875574689543199442258275002482562511208930427136 cert524 = true := by
  decide +kernel
/-- The coverage subtree at node 344; `checked344` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert344 : Certificate 306 1228 1807 := .split ⟨70, of_decide_eq_true rfl⟩ cert345 cert524
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked344 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557069921 59285549689512632043535131984396875574689543199442258275002482562511208930427136 cert344 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557069921 59285549689512632043535131984396875574689543199442258275002482562511208930427136 7375556146613558346312079692240896044791575248312088671556072557156507452445330785968373345 59285549689512632043535131984396875574689543199442258275003663154131926341730560 ⟨70, of_decide_eq_true rfl⟩ cert345 cert524 (by decide +kernel) checked345 checked524
/-- The coverage subtree at node 342; `checked342` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert342 : Certificate 306 1228 1807 := .split ⟨31, of_decide_eq_true rfl⟩ cert343 cert344
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked342 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710066409586273 59285549689512632043535131984396875574689543199442258275002482562511208930427136 cert342 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710066409586273 59285549689512632043535131984396875574689543199442258275002482562511208930427136 7375556146613558346312079692240896044791575248312088671556072557156506271853710068557069921 59285549689512632043535131984396875574689543199442258275002482562511211077910784 ⟨31, of_decide_eq_true rfl⟩ cert343 cert344 (by decide +kernel) checked343 checked344
/-- The coverage subtree at node 525; `checked525` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert525 : Certificate 306 1228 1807 := (.reject ⟨90, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked525 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710066426363489 59285549689512632043535131984396875574689543199442258275002482562511208913649920 cert525 = true := by
  decide +kernel
/-- The coverage subtree at node 341; `checked341` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert341 : Certificate 306 1228 1807 := .split ⟨24, of_decide_eq_true rfl⟩ cert342 cert525
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked341 : Certificate.checkMask projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710066409586273 59285549689512632043535131984396875574689543199442258275002482562511208913649920 cert341 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312079692240896044791575248312088671556072557156506271853710066409586273 59285549689512632043535131984396875574689543199442258275002482562511208913649920 7375556146613558346312079692240896044791575248312088671556072557156506271853710066426363489 59285549689512632043535131984396875574689543199442258275002482562511208930427136 ⟨24, of_decide_eq_true rfl⟩ cert342 cert525 (by decide +kernel) checked342 checked525
/-- The coverage subtree at node 339; `checked339` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert339 : Certificate 306 1228 1807 := .split ⟨224, of_decide_eq_true rfl⟩ cert340 cert341
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked339 : Certificate.checkMask projection candidates clauses 7375556146613558346312052732294228894151780581297001651925398920012083731281228962799337057 59285549689512632043535131984396875574689543199442258275002482562511208913649920 cert339 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312052732294228894151780581297001651925398920012083731281228962799337057 59285549689512632043535131984396875574689543199442258275002482562511208913649920 7375556146613558346312079692240896044791575248312088671556072557156506271853710066409586273 59285549689539591990202282624191542589776562830115895419425023134992312523899136 ⟨224, of_decide_eq_true rfl⟩ cert340 cert341 (by decide +kernel) checked340 checked341
/-- The coverage subtree at node 526; `checked526` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert526 : Certificate 306 1228 1807 := (.reject ⟨82, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked526 : Certificate.checkMask projection candidates clauses 7375556146613558346312052732294228894151780581297045208068364800135407043230980229130403425 59285549689512632043535131984396875574645987056476378151679170612759942582583552 cert526 = true := by
  decide +kernel
/-- The coverage subtree at node 338; `checked338` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert338 : Certificate 306 1228 1807 := .split ⟨135, of_decide_eq_true rfl⟩ cert339 cert526
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked338 : Certificate.checkMask projection candidates clauses 7375556146613558346312052732294228894151780581297001651925398920012083731281228962799337057 59285549689512632043535131984396875574645987056476378151679170612759942582583552 cert338 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312052732294228894151780581297001651925398920012083731281228962799337057 59285549689512632043535131984396875574645987056476378151679170612759942582583552 7375556146613558346312052732294228894151780581297045208068364800135407043230980229130403425 59285549689512632043535131984396875574689543199442258275002482562511208913649920 ⟨135, of_decide_eq_true rfl⟩ cert339 cert526 (by decide +kernel) checked339 checked526
/-- The coverage subtree at node 527; `checked527` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert527 : Certificate 306 1228 1807 := (.reject ⟨72, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked527 : Certificate.checkMask projection candidates clauses 7375556146613558346312052732294228894151780581297001651925398920012083731281228962799402593 59285549689512632043535131984396875574645987056476378151679170612759942582518016 cert527 = true := by
  decide +kernel
/-- The coverage subtree at node 337; `checked337` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert337 : Certificate 306 1228 1807 := .split ⟨16, of_decide_eq_true rfl⟩ cert338 cert527
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked337 : Certificate.checkMask projection candidates clauses 7375556146613558346312052732294228894151780581297001651925398920012083731281228962799337057 59285549689512632043535131984396875574645987056476378151679170612759942582518016 cert337 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312052732294228894151780581297001651925398920012083731281228962799337057 59285549689512632043535131984396875574645987056476378151679170612759942582518016 7375556146613558346312052732294228894151780581297001651925398920012083731281228962799402593 59285549689512632043535131984396875574645987056476378151679170612759942582583552 ⟨16, of_decide_eq_true rfl⟩ cert338 cert527 (by decide +kernel) checked338 checked527
/-- The coverage subtree at node 528; `checked528` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert528 : Certificate 306 1228 1807 := (.reject ⟨36, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked528 : Certificate.checkMask projection candidates clauses 7375556146613558346312052732294228894151780581297001651925398920012083731281228962799337313 59285549689512632043535131984396875574645987056476378151679170612759942582517760 cert528 = true := by
  decide +kernel
/-- The coverage subtree at node 336; `checked336` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert336 : Certificate 306 1228 1807 := .split ⟨8, of_decide_eq_true rfl⟩ cert337 cert528
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked336 : Certificate.checkMask projection candidates clauses 7375556146613558346312052732294228894151780581297001651925398920012083731281228962799337057 59285549689512632043535131984396875574645987056476378151679170612759942582517760 cert336 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312052732294228894151780581297001651925398920012083731281228962799337057 59285549689512632043535131984396875574645987056476378151679170612759942582517760 7375556146613558346312052732294228894151780581297001651925398920012083731281228962799337313 59285549689512632043535131984396875574645987056476378151679170612759942582518016 ⟨8, of_decide_eq_true rfl⟩ cert337 cert528 (by decide +kernel) checked337 checked528
/-- The coverage subtree at node 529; `checked529` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert529 : Certificate 306 1228 1807 := (.reject ⟨65, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked529 : Certificate.checkMask projection candidates clauses 7375556146613558346312059472280895681811729248050773406833067329298189366424349238701899361 59285549689505892056868344324448208820874232148807968865573535469639666679955456 cert529 = true := by
  decide +kernel
/-- The coverage subtree at node 335; `checked335` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert335 : Certificate 306 1228 1807 := .split ⟨222, of_decide_eq_true rfl⟩ cert336 cert529
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked335 : Certificate.checkMask projection candidates clauses 7375556146613558346312052732294228894151780581297001651925398920012083731281228962799337057 59285549689505892056868344324448208820874232148807968865573535469639666679955456 cert335 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312052732294228894151780581297001651925398920012083731281228962799337057 59285549689505892056868344324448208820874232148807968865573535469639666679955456 7375556146613558346312059472280895681811729248050773406833067329298189366424349238701899361 59285549689512632043535131984396875574645987056476378151679170612759942582517760 ⟨222, of_decide_eq_true rfl⟩ cert336 cert529 (by decide +kernel) checked336 checked529
/-- The coverage subtree at node 333; `checked333` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert333 : Certificate 306 1228 1807 := .split ⟨125, of_decide_eq_true rfl⟩ cert334 cert335
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked333 : Certificate.checkMask projection candidates clauses 7375556146613558346312052732294228894151780581297001609390103054894775798359403033828310625 59285549689505892056868344324448208820874232148807968865573535469639666679955456 cert333 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312052732294228894151780581297001609390103054894775798359403033828310625 59285549689505892056868344324448208820874232148807968865573535469639666679955456 7375556146613558346312052732294228894151780581297001651925398920012083731281228962799337057 59285549689505892056868344324448208820874274684103833982881468391465595650981888 ⟨125, of_decide_eq_true rfl⟩ cert334 cert335 (by decide +kernel) checked334 checked335
/-- The coverage subtree at node 530; `checked530` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert530 : Certificate 306 1228 1807 := (.reject ⟨63, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked530 : Certificate.checkMask projection candidates clauses 7375556146613558346312052732294228894151780581297001609390103054894775798359403042418245217 59285549689505892056868344324448208820874232148807968865573535469639658090020864 cert530 = true := by
  decide +kernel
/-- The coverage subtree at node 332; `checked332` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert332 : Certificate 306 1228 1807 := .split ⟨33, of_decide_eq_true rfl⟩ cert333 cert530
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked332 : Certificate.checkMask projection candidates clauses 7375556146613558346312052732294228894151780581297001609390103054894775798359403033828310625 59285549689505892056868344324448208820874232148807968865573535469639658090020864 cert332 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312052732294228894151780581297001609390103054894775798359403033828310625 59285549689505892056868344324448208820874232148807968865573535469639658090020864 7375556146613558346312052732294228894151780581297001609390103054894775798359403042418245217 59285549689505892056868344324448208820874232148807968865573535469639666679955456 ⟨33, of_decide_eq_true rfl⟩ cert333 cert530 (by decide +kernel) checked333 checked530
/-- The coverage subtree at node 531; `checked531` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert531 : Certificate 306 1228 1807 := (.reject ⟨47, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked531 : Certificate.checkMask projection candidates clauses 7375556146613558346312052732294228894151780581297001609390103054894775798359403033828327009 59285549689505892056868344324448208820874232148807968865573535469639658090004480 cert531 = true := by
  decide +kernel
/-- The coverage subtree at node 331; `checked331` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert331 : Certificate 306 1228 1807 := .split ⟨14, of_decide_eq_true rfl⟩ cert332 cert531
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked331 : Certificate.checkMask projection candidates clauses 7375556146613558346312052732294228894151780581297001609390103054894775798359403033828310625 59285549689505892056868344324448208820874232148807968865573535469639658090004480 cert331 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312052732294228894151780581297001609390103054894775798359403033828310625 59285549689505892056868344324448208820874232148807968865573535469639658090004480 7375556146613558346312052732294228894151780581297001609390103054894775798359403033828327009 59285549689505892056868344324448208820874232148807968865573535469639658090020864 ⟨14, of_decide_eq_true rfl⟩ cert332 cert531 (by decide +kernel) checked332 checked531
/-- The coverage subtree at node 532; `checked532` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert532 : Certificate 306 1228 1807 := (.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨18, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨101, of_decide_eq_true rfl⟩
(.reject ⟨736, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.reject ⟨545, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨19, of_decide_eq_true rfl⟩)
(.split ⟨197, of_decide_eq_true rfl⟩
(.reject ⟨23, of_decide_eq_true rfl⟩)
(.split ⟨200, of_decide_eq_true rfl⟩
(.reject ⟨24, of_decide_eq_true rfl⟩)
(.split ⟨302, of_decide_eq_true rfl⟩
(.reject ⟨25, of_decide_eq_true rfl⟩)
(.split ⟨83, of_decide_eq_true rfl⟩
(.reject ⟨27, of_decide_eq_true rfl⟩)
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨77, of_decide_eq_true rfl⟩)
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨78, of_decide_eq_true rfl⟩)
(.split ⟨223, of_decide_eq_true rfl⟩
(.reject ⟨108, of_decide_eq_true rfl⟩)
(.split ⟨247, of_decide_eq_true rfl⟩
(.reject ⟨171, of_decide_eq_true rfl⟩)
(.split ⟨153, of_decide_eq_true rfl⟩
(.reject ⟨190, of_decide_eq_true rfl⟩)
(.split ⟨90, of_decide_eq_true rfl⟩
(.reject ⟨247, of_decide_eq_true rfl⟩)
(.split ⟨136, of_decide_eq_true rfl⟩
(.reject ⟨263, of_decide_eq_true rfl⟩)
(.split ⟨70, of_decide_eq_true rfl⟩
(.reject ⟨305, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨222, of_decide_eq_true rfl⟩
(.reject ⟨178, of_decide_eq_true rfl⟩)
(.split ⟨257, of_decide_eq_true rfl⟩
(.reject ⟨138, of_decide_eq_true rfl⟩)
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨327, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.reject ⟨329, of_decide_eq_true rfl⟩)
(.split ⟨158, of_decide_eq_true rfl⟩
(.reject ⟨334, of_decide_eq_true rfl⟩)
(.split ⟨177, of_decide_eq_true rfl⟩
(.reject ⟨335, of_decide_eq_true rfl⟩)
(.split ⟨278, of_decide_eq_true rfl⟩
(.reject ⟨359, of_decide_eq_true rfl⟩)
(.split ⟨118, of_decide_eq_true rfl⟩
(.reject ⟨445, of_decide_eq_true rfl⟩)
(.split ⟨58, of_decide_eq_true rfl⟩
(.reject ⟨449, of_decide_eq_true rfl⟩)
(.split ⟨277, of_decide_eq_true rfl⟩
(.reject ⟨142, of_decide_eq_true rfl⟩)
(.split ⟨248, of_decide_eq_true rfl⟩
(.reject ⟨230, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨250, of_decide_eq_true rfl⟩)
(.split ⟨134, of_decide_eq_true rfl⟩
(.reject ⟨106, of_decide_eq_true rfl⟩)
(.split ⟨259, of_decide_eq_true rfl⟩
(.reject ⟨415, of_decide_eq_true rfl⟩)
(.split ⟨254, of_decide_eq_true rfl⟩
(.reject ⟨140, of_decide_eq_true rfl⟩)
(.split ⟨85, of_decide_eq_true rfl⟩
(.reject ⟨451, of_decide_eq_true rfl⟩)
(.split ⟨95, of_decide_eq_true rfl⟩
(.reject ⟨452, of_decide_eq_true rfl⟩)
(.split ⟨249, of_decide_eq_true rfl⟩
(.reject ⟨231, of_decide_eq_true rfl⟩)
(.split ⟨97, of_decide_eq_true rfl⟩
(.reject ⟨453, of_decide_eq_true rfl⟩)
(.split ⟨162, of_decide_eq_true rfl⟩
(.reject ⟨458, of_decide_eq_true rfl⟩)
(.split ⟨273, of_decide_eq_true rfl⟩
(.reject ⟨466, of_decide_eq_true rfl⟩)
(.split ⟨283, of_decide_eq_true rfl⟩
(.reject ⟨467, of_decide_eq_true rfl⟩)
(.split ⟨82, of_decide_eq_true rfl⟩
(.reject ⟨509, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨396, of_decide_eq_true rfl⟩)
(.split ⟨274, of_decide_eq_true rfl⟩
(.reject ⟨397, of_decide_eq_true rfl⟩)
(.split ⟨105, of_decide_eq_true rfl⟩
(.reject ⟨401, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨402, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨510, of_decide_eq_true rfl⟩)
(.split ⟨135, of_decide_eq_true rfl⟩
(.reject ⟨525, of_decide_eq_true rfl⟩)
(.split ⟨22, of_decide_eq_true rfl⟩
(.reject ⟨526, of_decide_eq_true rfl⟩)
(.split ⟨303, of_decide_eq_true rfl⟩
(.reject ⟨89, of_decide_eq_true rfl⟩)
(.split ⟨96, of_decide_eq_true rfl⟩
(.reject ⟨527, of_decide_eq_true rfl⟩)
(.split ⟨235, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨279, of_decide_eq_true rfl⟩
(.reject ⟨530, of_decide_eq_true rfl⟩)
(.split ⟨125, of_decide_eq_true rfl⟩
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨546, of_decide_eq_true rfl⟩)
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨550, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨315, of_decide_eq_true rfl⟩)
(.split ⟨100, of_decide_eq_true rfl⟩
(.reject ⟨553, of_decide_eq_true rfl⟩)
(.split ⟨276, of_decide_eq_true rfl⟩
(.reject ⟨542, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨554, of_decide_eq_true rfl⟩)
(.split ⟨184, of_decide_eq_true rfl⟩
(.reject ⟨558, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨572, of_decide_eq_true rfl⟩)
(.split ⟨194, of_decide_eq_true rfl⟩
(.reject ⟨688, of_decide_eq_true rfl⟩)
(.split ⟨128, of_decide_eq_true rfl⟩
(.reject ⟨697, of_decide_eq_true rfl⟩)
(.split ⟨282, of_decide_eq_true rfl⟩
(.reject ⟨659, of_decide_eq_true rfl⟩)
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨788, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨791, of_decide_eq_true rfl⟩)
(.split ⟨169, of_decide_eq_true rfl⟩
(.reject ⟨792, of_decide_eq_true rfl⟩)
(.split ⟨253, of_decide_eq_true rfl⟩
(.reject ⟨863, of_decide_eq_true rfl⟩)
(.split ⟨185, of_decide_eq_true rfl⟩
(.split ⟨210, of_decide_eq_true rfl⟩
(.reject ⟨1014, of_decide_eq_true rfl⟩)
(.split ⟨221, of_decide_eq_true rfl⟩
(.reject ⟨1240, of_decide_eq_true rfl⟩)
(.split ⟨2, of_decide_eq_true rfl⟩
(.reject ⟨1274, of_decide_eq_true rfl⟩)
(.split ⟨288, of_decide_eq_true rfl⟩
(.reject ⟨677, of_decide_eq_true rfl⟩)
(.split ⟨24, of_decide_eq_true rfl⟩
(.reject ⟨1277, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.reject ⟨1281, of_decide_eq_true rfl⟩)
(.split ⟨220, of_decide_eq_true rfl⟩
(.reject ⟨1288, of_decide_eq_true rfl⟩)
(.split ⟨280, of_decide_eq_true rfl⟩
(.reject ⟨1294, of_decide_eq_true rfl⟩)
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨1328, of_decide_eq_true rfl⟩)
(.split ⟨228, of_decide_eq_true rfl⟩
(.reject ⟨1366, of_decide_eq_true rfl⟩)
(.split ⟨284, of_decide_eq_true rfl⟩
(.reject ⟨1396, of_decide_eq_true rfl⟩)
(.split ⟨261, of_decide_eq_true rfl⟩
(.reject ⟨1398, of_decide_eq_true rfl⟩)
(.split ⟨285, of_decide_eq_true rfl⟩
(.reject ⟨1444, of_decide_eq_true rfl⟩)
(.split ⟨264, of_decide_eq_true rfl⟩
(.reject ⟨1400, of_decide_eq_true rfl⟩)
(.split ⟨286, of_decide_eq_true rfl⟩
(.reject ⟨1694, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨304, of_decide_eq_true rfl⟩
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨133, of_decide_eq_true rfl⟩
(.split ⟨224, of_decide_eq_true rfl⟩
(.split ⟨188, of_decide_eq_true rfl⟩
(.reject ⟨386, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨117, of_decide_eq_true rfl⟩
(.split ⟨216, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨84, of_decide_eq_true rfl⟩
(.reject ⟨941, of_decide_eq_true rfl⟩)
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨215, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨1296, of_decide_eq_true rfl⟩)
(.split ⟨245, of_decide_eq_true rfl⟩
(.accept ⟨987, of_decide_eq_true rfl⟩)
(.reject ⟨392, of_decide_eq_true rfl⟩)))
(.reject ⟨1270, of_decide_eq_true rfl⟩))
(.reject ⟨1042, of_decide_eq_true rfl⟩))
(.reject ⟨1268, of_decide_eq_true rfl⟩)))
(.reject ⟨1098, of_decide_eq_true rfl⟩))
(.reject ⟨1086, of_decide_eq_true rfl⟩))
(.reject ⟨1045, of_decide_eq_true rfl⟩))
(.reject ⟨708, of_decide_eq_true rfl⟩))
(.reject ⟨640, of_decide_eq_true rfl⟩))
(.reject ⟨637, of_decide_eq_true rfl⟩))
(.reject ⟨235, of_decide_eq_true rfl⟩))
(.reject ⟨603, of_decide_eq_true rfl⟩)))
(.reject ⟨362, of_decide_eq_true rfl⟩))
(.reject ⟨1, of_decide_eq_true rfl⟩))
(.reject ⟨237, of_decide_eq_true rfl⟩))
(.reject ⟨80, of_decide_eq_true rfl⟩))
(.split ⟨3, of_decide_eq_true rfl⟩
(.reject ⟨279, of_decide_eq_true rfl⟩)
(.split ⟨215, of_decide_eq_true rfl⟩
(.reject ⟨5, of_decide_eq_true rfl⟩)
(.split ⟨245, of_decide_eq_true rfl⟩
(.reject ⟨283, of_decide_eq_true rfl⟩)
(.split ⟨292, of_decide_eq_true rfl⟩
(.reject ⟨284, of_decide_eq_true rfl⟩)
(.split ⟨297, of_decide_eq_true rfl⟩
(.reject ⟨285, of_decide_eq_true rfl⟩)
(.split ⟨107, of_decide_eq_true rfl⟩
(.reject ⟨390, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.reject ⟨400, of_decide_eq_true rfl⟩)
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨603, of_decide_eq_true rfl⟩)
(.split ⟨124, of_decide_eq_true rfl⟩
(.reject ⟨1, of_decide_eq_true rfl⟩)
(.split ⟨121, of_decide_eq_true rfl⟩
(.reject ⟨238, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.reject ⟨240, of_decide_eq_true rfl⟩)
(.accept ⟨1227, of_decide_eq_true rfl⟩))))))
(.reject ⟨392, of_decide_eq_true rfl⟩))))))))))))))))))))))))
(.reject ⟨912, of_decide_eq_true rfl⟩)))))))))))))))))
(.reject ⟨532, of_decide_eq_true rfl⟩)))))))))))))))))))))))))))))))))
(.reject ⟨119, of_decide_eq_true rfl⟩)))))
(.reject ⟨112, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨34, of_decide_eq_true rfl⟩))))))))
(.reject ⟨383, of_decide_eq_true rfl⟩)))
(.reject ⟨389, of_decide_eq_true rfl⟩))
(.reject ⟨631, of_decide_eq_true rfl⟩))
(.reject ⟨74, of_decide_eq_true rfl⟩))
(.reject ⟨75, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked532 : Certificate.checkMask projection candidates clauses 7375556146672843896001558624351097238476228790117875841538911023682978081371454556203957857 77371252457588135714357248 cert532 = true := by
  decide +kernel
/-- The coverage subtree at node 330; `checked330` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert330 : Certificate 306 1228 1807 := .split ⟨265, of_decide_eq_true rfl⟩ cert331 cert532
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked330 : Certificate.checkMask projection candidates clauses 7375556146613558346312052732294228894151780581297001609390103054894775798359403033828310625 77371252457588135714357248 cert330 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346312052732294228894151780581297001609390103054894775798359403033828310625 77371252457588135714357248 7375556146672843896001558624351097238476228790117875841538911023682978081371454556203957857 59285549689505892056868344324448208820874232148807968865573535469639658090004480 ⟨265, of_decide_eq_true rfl⟩ cert331 cert532 (by decide +kernel) checked331 checked532
/-- The coverage subtree at node 328; `checked328` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert328 : Certificate 306 1228 1807 := .split ⟨231, of_decide_eq_true rfl⟩ cert329 cert330
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked328 : Certificate.checkMask projection candidates clauses 7375556146613558346308601859120833612258063203365863096663877500408690605081821771716410977 77371252457588135714357248 cert328 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346308601859120833612258063203365863096663877500408690605081821771716410977 77371252457588135714357248 7375556146613558346312052732294228894151780581297001609390103054894775798359403033828310625 3450873173395281893717377931138512726225554563456445735169397826256896 ⟨231, of_decide_eq_true rfl⟩ cert329 cert330 (by decide +kernel) checked329 checked330
/-- The coverage subtree at node 326; `checked326` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert326 : Certificate 306 1228 1807 := .split ⟨112, of_decide_eq_true rfl⟩ cert327 cert328
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked326 : Certificate.checkMask projection candidates clauses 7375556146613558346308601859120833612258063203365863096658685203550155777453291275387190881 77371252457588135714357248 cert326 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346308601859120833612258063203365863096658685203550155777453291275387190881 77371252457588135714357248 7375556146613558346308601859120833612258063203365863096663877500408690605081821771716410977 5192296935906080086118632043577344 ⟨112, of_decide_eq_true rfl⟩ cert327 cert328 (by decide +kernel) checked327 checked328
/-- The coverage subtree at node 324; `checked324` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert324 : Certificate 306 1228 1807 := .split ⟨178, of_decide_eq_true rfl⟩ cert325 cert326
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked324 : Certificate.checkMask projection candidates clauses 7375556146613558346308601859120833611874939318149390882069098446762578481548606494841290337 77371252457588135714357248 cert324 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613558346308601859120833611874939318149390882069098446762578481548606494841290337 77371252457588135714357248 7375556146613558346308601859120833612258063203365863096658685203550155777453291275387190881 383123885216472214589586756864948548362272916260257792 ⟨178, of_decide_eq_true rfl⟩ cert325 cert326 (by decide +kernel) checked325 checked326
/-- The coverage subtree at node 322; `checked322` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert322 : Certificate 306 1228 1807 := .split ⟨252, of_decide_eq_true rfl⟩ cert323 cert324
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked322 : Certificate.checkMask projection candidates clauses 7375556146613551109303024526858619638688376275155150052695056844227326015449606000270687841 77371252457588135714357248 cert322 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613551109303024526858619638688376275155150052695056844227326015449606000270687841 77371252457588135714357248 7375556146613558346308601859120833611874939318149390882069098446762578481548606494841290337 7237005577332262213973186563042994240829374041602612623718556588630284959744 ⟨252, of_decide_eq_true rfl⟩ cert323 cert324 (by decide +kernel) checked323 checked324
/-- The coverage subtree at node 320; `checked320` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert320 : Certificate 306 1228 1807 := .split ⟨0, of_decide_eq_true rfl⟩ cert321 cert322
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked320 : Certificate.checkMask projection candidates clauses 7375556146613551109303024526858619638688376275155150052695056844227326015449606000270687840 77371252457588135714357248 cert320 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613551109303024526858619638688376275155150052695056844227326015449606000270687840 77371252457588135714357248 7375556146613551109303024526858619638688376275155150052695056844227326015449606000270687841 77371252457588135714357249 ⟨0, of_decide_eq_true rfl⟩ cert321 cert322 (by decide +kernel) checked321 checked322
/-- The coverage subtree at node 318; `checked318` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert318 : Certificate 306 1228 1807 := .split ⟨176, of_decide_eq_true rfl⟩ cert319 cert320
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked318 : Certificate.checkMask projection candidates clauses 7375556146613551109303024526858619638592595303851031999047660155030431691473434805134212704 77371252457588135714357248 cert318 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613551109303024526858619638592595303851031999047660155030431691473434805134212704 77371252457588135714357248 7375556146613551109303024526858619638688376275155150052695056844227326015449606000270687840 95780971304118053647396689274265576433759330850832384 ⟨176, of_decide_eq_true rfl⟩ cert319 cert320 (by decide +kernel) checked319 checked320
/-- The coverage subtree at node 316; `checked316` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert316 : Certificate 306 1228 1807 := .split ⟨239, of_decide_eq_true rfl⟩ cert317 cert318
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked316 : Certificate.checkMask projection candidates clauses 7375556146613551108419600994469427473800946553479572741133918206592622212412631704487902816 77371252457588135714357248 cert316 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613551108419600994469427473800946553479572741133918206592622212412631704487902816 77371252457588135714357248 7375556146613551109303024526858619638592595303851031999047660155030431691473434805134212704 883423532389192164791648750371459257913741948515180731518391236360667136 ⟨239, of_decide_eq_true rfl⟩ cert317 cert318 (by decide +kernel) checked317 checked318
/-- The coverage subtree at node 314; `checked314` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert314 : Certificate 306 1228 1807 := .split ⟨243, of_decide_eq_true rfl⟩ cert315 cert316
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked314 : Certificate.checkMask projection candidates clauses 7375556146613551094284824476242352837134566547536224614514047031587670547439782094146944608 77371252457588135714357248 cert314 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146613551094284824476242352837134566547536224614514047031587670547439782094146944608 77371252457588135714357248 7375556146613551108419600994469427473800946553479572741133918206592622212412631704487902816 14134776518227074636666380005943348126619871175082322917430437746055315456 ⟨243, of_decide_eq_true rfl⟩ cert315 cert316 (by decide +kernel) checked315 checked316
/-- The coverage subtree at node 312; `checked312` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert312 : Certificate 306 1228 1807 := .split ⟨266, of_decide_eq_true rfl⟩ cert313 cert314
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked312 : Certificate.checkMask projection candidates clauses 7375556146494979994905812692128616148485670129894476150216431094011265981415679049395650144 77371252457588135714357248 cert312 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146494979994905812692128616148485670129894476150216431094011265981415679049395650144 77371252457588135714357248 7375556146613551094284824476242352837134566547536224614514047031587670547439782094146944608 118571099379011784113736688648896417641748464297615937653775818481691180465651712 ⟨266, of_decide_eq_true rfl⟩ cert313 cert314 (by decide +kernel) checked313 checked314
/-- The coverage subtree at node 310; `checked310` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert310 : Certificate 306 1228 1807 := .split ⟨66, of_decide_eq_true rfl⟩ cert311 cert312
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked310 : Certificate.checkMask projection candidates clauses 7375556146494979994905812692128616148485670129894476150216431094011265907628702754557443680 77371252457588135714357248 cert310 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146494979994905812692128616148485670129894476150216431094011265907628702754557443680 77371252457588135714357248 7375556146494979994905812692128616148485670129894476150216431094011265981415679049395650144 77371326244564430552563712 ⟨66, of_decide_eq_true rfl⟩ cert311 cert312 (by decide +kernel) checked311 checked312
/-- The coverage subtree at node 308; `checked308` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert308 : Certificate 306 1228 1807 := .split ⟨244, of_decide_eq_true rfl⟩ cert309 cert310
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked308 : Certificate.checkMask projection candidates clauses 7375556146494979966636259655674466875152910118007779896976688744001362577683003533875527264 77371252457588135714357248 cert308 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146494979966636259655674466875152910118007779896976688744001362577683003533875527264 77371252457588135714357248 7375556146494979994905812692128616148485670129894476150216431094011265907628702754557443680 28269553036454149273332760011886696253239742350087274582403287356396273664 ⟨244, of_decide_eq_true rfl⟩ cert309 cert310 (by decide +kernel) checked309 checked310
/-- The coverage subtree at node 306; `checked306` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert306 : Certificate 306 1228 1807 := .split ⟨5, of_decide_eq_true rfl⟩ cert307 cert308
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked306 : Certificate.checkMask projection candidates clauses 7375556146494979966636259655674466875152910118007779896976688744001362577683003533875527232 77371252457588135714357248 cert306 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146494979966636259655674466875152910118007779896976688744001362577683003533875527232 77371252457588135714357248 7375556146494979966636259655674466875152910118007779896976688744001362577683003533875527264 77371252457588135714357280 ⟨5, of_decide_eq_true rfl⟩ cert307 cert308 (by decide +kernel) checked307 checked308
/-- The coverage subtree at node 304; `checked304` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert304 : Certificate 306 1228 1807 := .split ⟨56, of_decide_eq_true rfl⟩ cert305 cert306
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked304 : Certificate.checkMask projection candidates clauses 7375556146494979966636259655674466875152910118007779896976688744001362577610945939837599296 77371252457588135714357248 cert304 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146494979966636259655674466875152910118007779896976688744001362577610945939837599296 77371252457588135714357248 7375556146494979966636259655674466875152910118007779896976688744001362577683003533875527232 77371252529645729752285184 ⟨56, of_decide_eq_true rfl⟩ cert305 cert306 (by decide +kernel) checked305 checked306
/-- The coverage subtree at node 302; `checked302` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert302 : Certificate 306 1228 1807 := .split ⟨6, of_decide_eq_true rfl⟩ cert303 cert304
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked302 : Certificate.checkMask projection candidates clauses 7375556146494979966636259655674466875152910118007779896976688744001362577610945939837599232 77371252457588135714357248 cert302 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146494979966636259655674466875152910118007779896976688744001362577610945939837599232 77371252457588135714357248 7375556146494979966636259655674466875152910118007779896976688744001362577610945939837599296 77371252457588135714357312 ⟨6, of_decide_eq_true rfl⟩ cert303 cert304 (by decide +kernel) checked303 checked304
/-- The coverage subtree at node 300; `checked300` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert300 : Certificate 306 1228 1807 := .split ⟨242, of_decide_eq_true rfl⟩ cert301 cert302
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked300 : Certificate.checkMask projection candidates clauses 7375556146494979959568871396560929556819720115036105833666753156498886745124521134667120128 77371252457588135714357248 cert300 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146494979959568871396560929556819720115036105833666753156498886745124521134667120128 77371252457588135714357248 7375556146494979966636259655674466875152910118007779896976688744001362577610945939837599232 7067388259113537318333190002971674063309935587579847084944012940884836352 ⟨242, of_decide_eq_true rfl⟩ cert301 cert302 (by decide +kernel) checked301 checked302
/-- The coverage subtree at node 298; `checked298` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert298 : Certificate 306 1228 1807 := .split ⟨132, of_decide_eq_true rfl⟩ cert299 cert300
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked298 : Certificate.checkMask projection candidates clauses 7375556146494979959568871396560929556819720115036100389148882421483471331130802226375736832 77371252457588135714357248 cert298 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146494979959568871396560929556819720115036100389148882421483471331130802226375736832 77371252457588135714357248 7375556146494979959568871396560929556819720115036105833666753156498886745124521134667120128 5444517870735092786666451307044005740544 ⟨132, of_decide_eq_true rfl⟩ cert299 cert300 (by decide +kernel) checked299 checked300
/-- The coverage subtree at node 296; `checked296` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert296 : Certificate 306 1228 1807 := .split ⟨241, of_decide_eq_true rfl⟩ cert297 cert298
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked296 : Certificate.checkMask projection candidates clauses 7375556146494979956035177267004160897653125113550263357493914627732233414887589823790497280 77371252457588135714357248 cert296 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146494979956035177267004160897653125113550263357493914627732233414887589823790497280 77371252457588135714357248 7375556146494979959568871396560929556819720115036100389148882421483471331130802226375736832 3533694129556768659166595001485837031654967793828609168700800538299596800 ⟨241, of_decide_eq_true rfl⟩ cert297 cert298 (by decide +kernel) checked297 checked298
/-- The coverage subtree at node 294; `checked294` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert294 : Certificate 306 1228 1807 := .split ⟨64, of_decide_eq_true rfl⟩ cert295 cert296
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked294 : Certificate.checkMask projection candidates clauses 7375556146494979956035177267004160897653125113550263357493914627732233396440845750080945664 77371252457588135714357248 cert294 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146494979956035177267004160897653125113550263357493914627732233396440845750080945664 77371252457588135714357248 7375556146494979956035177267004160897653125113550263357493914627732233414887589823790497280 77371270904332209423908864 ⟨64, of_decide_eq_true rfl⟩ cert295 cert296 (by decide +kernel) checked295 checked296
/-- The coverage subtree at node 292; `checked292` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert292 : Certificate 306 1228 1807 := .split ⟨63, of_decide_eq_true rfl⟩ cert293 cert294
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked292 : Certificate.checkMask projection candidates clauses 7375556146494979956035177267004160897653125113550263357493914627732233387217473713226169856 77371252457588135714357248 cert292 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146494979956035177267004160897653125113550263357493914627732233387217473713226169856 77371252457588135714357248 7375556146494979956035177267004160897653125113550263357493914627732233396440845750080945664 77371261680960172569133056 ⟨63, of_decide_eq_true rfl⟩ cert293 cert294 (by decide +kernel) checked293 checked294
/-- The coverage subtree at node 290; `checked290` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert290 : Certificate 306 1228 1807 := .split ⟨183, of_decide_eq_true rfl⟩ cert291 cert292
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked290 : Certificate.checkMask projection candidates clauses 7375556146494979956035177267004160885393160786623152490627138410529759918267560735757352448 77371252457588135714357248 cert290 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146494979956035177267004160885393160786623152490627138410529759918267560735757352448 77371252457588135714357248 7375556146494979956035177267004160897653125113550263357493914627732233387217473713226169856 12259964326927110866866776217279844721407501113183174656 ⟨183, of_decide_eq_true rfl⟩ cert291 cert292 (by decide +kernel) checked291 checked292
/-- The coverage subtree at node 288; `checked288` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert288 : Certificate 306 1228 1807 := .split ⟨234, of_decide_eq_true rfl⟩ cert289 cert290
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked288 : Certificate.checkMask projection candidates clauses 7375556146494979956007570281616998630243421763174044388817333974641078372046910638862155264 77371252457588135714357248 cert288 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146494979956007570281616998630243421763174044388817333974641078372046910638862155264 77371252457588135714357248 7375556146494979956035177267004160885393160786623152490627138410529759918267560735757352448 27606985387162255149739023449108101809804435966052798678238232609554432 ⟨234, of_decide_eq_true rfl⟩ cert289 cert290 (by decide +kernel) checked289 checked290
/-- The coverage subtree at node 286; `checked286` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert286 : Certificate 306 1228 1807 := .split ⟨260, of_decide_eq_true rfl⟩ cert287 cert288
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked286 : Certificate.checkMask projection candidates clauses 7375556146493127282579773222490221494483282756648392069062683725616447050702784028787916288 77371252457588135714357248 cert286 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146493127282579773222490221494483282756648392069062683725616447050702784028787916288 77371252457588135714357248 7375556146494979956007570281616998630243421763174044388817333974641078372046910638862155264 1852673427797059126777135760139006525652319754650249102002573801714745788596224 ⟨260, of_decide_eq_true rfl⟩ cert287 cert288 (by decide +kernel) checked287 checked288
/-- The coverage subtree at node 284; `checked284` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert284 : Certificate 306 1228 1807 := .split ⟨258, of_decide_eq_true rfl⟩ cert285 cert286
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked284 : Certificate.checkMask projection candidates clauses 7375556146492664114222823957708527210543248005016978989124021163360289220366752376269356544 77371252457588135714357248 cert284 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146492664114222823957708527210543248005016978989124021163360289220366752376269356544 77371252457588135714357248 7375556146493127282579773222490221494483282756648392069062683725616447050702784028787916288 463168356949264781694283940034751631413079938662562333529082793619788232916992 ⟨258, of_decide_eq_true rfl⟩ cert285 cert286 (by decide +kernel) checked285 checked286
/-- The coverage subtree at node 282; `checked282` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert282 : Certificate 306 1228 1807 := .split ⟨131, of_decide_eq_true rfl⟩ cert283 cert284
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked282 : Certificate.checkMask projection candidates clauses 7375556146492664114222823957708527210543248005016976266865085795852581513369892922123664896 77371252457588135714357248 cert282 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146492664114222823957708527210543248005016976266865085795852581513369892922123664896 77371252457588135714357248 7375556146492664114222823957708527210543248005016978989124021163360289220366752376269356544 2722258935367585078959454447589860048896 ⟨131, of_decide_eq_true rfl⟩ cert283 cert284 (by decide +kernel) checked283 checked284
/-- The coverage subtree at node 280; `checked280` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert280 : Certificate 306 1228 1807 := .split ⟨129, of_decide_eq_true rfl⟩ cert281 cert282
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked280 : Certificate.checkMask projection candidates clauses 7375556146492664114222823957708527210543248005016975586300351953975654586620678058587241984 77371252457588135714357248 cert280 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146492664114222823957708527210543248005016975586300351953975654586620678058587241984 77371252457588135714357248 7375556146492664114222823957708527210543248005016976266865085795852581513369892922123664896 680564733841954298179206802999250780160 ⟨129, of_decide_eq_true rfl⟩ cert281 cert282 (by decide +kernel) checked281 checked282
/-- The coverage subtree at node 278; `checked278` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert278 : Certificate 306 1228 1807 := .split ⟨152, of_decide_eq_true rfl⟩ cert279 cert280
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked278 : Certificate.checkMask projection candidates clauses 7375556146492664114222823957708527210543247999307984815476512429742510708822697513056255488 77371252457588135714357248 cert278 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146492664114222823957708527210543247999307984815476512429742510708822697513056255488 77371252457588135714357248 7375556146492664114222823957708527210543248005016975586300351953975654586620678058587241984 5708990770823839524310515130255568681245343744 ⟨152, of_decide_eq_true rfl⟩ cert279 cert280 (by decide +kernel) checked279 checked280
/-- The coverage subtree at node 276; `checked276` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert276 : Certificate 306 1228 1807 := .split ⟨263, of_decide_eq_true rfl⟩ cert277 cert278
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked276 : Certificate.checkMask projection candidates clauses 7375556146477842726800447484694310124462135947102766257439310437545460138069684632462343680 77371252457588135714357248 cert276 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7375556146477842726800447484694310124462135947102766257439310437545460138069684632462343680 77371252457588135714357248 7375556146492664114222823957708527210543247999307984815476512429742510708822697513056255488 14821387422376473014217086081112052205218558037201992274421823210601016308269056 ⟨263, of_decide_eq_true rfl⟩ cert277 cert278 (by decide +kernel) checked277 checked278
/-- The coverage subtree at node 274; `checked274` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert274 : Certificate 306 1228 1807 := .split ⟨294, of_decide_eq_true rfl⟩ cert275 cert276
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked274 : Certificate.checkMask projection candidates clauses 7343727459347616381702503020812913590695706753451736003523120743024297930260882496428228096 77371252457588135714357248 cert274 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7343727459347616381702503020812913590695706753451736003523120743024297930260882496428228096 77371252457588135714357248 7375556146477842726800447484694310124462135947102766257439310437545460138069684632462343680 31828687130226345097944463881396533766429193651030253916189694598533460266390271748472832 ⟨294, of_decide_eq_true rfl⟩ cert275 cert276 (by decide +kernel) checked275 checked276
/-- The coverage subtree at node 272; `checked272` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert272 : Certificate 306 1228 1807 := .split ⟨59, of_decide_eq_true rfl⟩ cert273 cert274
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked272 : Certificate.checkMask projection candidates clauses 7343727459347616381702503020812913590695706753451736003523120743024297929684421744124804608 77371252457588135714357248 cert272 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7343727459347616381702503020812913590695706753451736003523120743024297929684421744124804608 77371252457588135714357248 7343727459347616381702503020812913590695706753451736003523120743024297930260882496428228096 77371253034048888017780736 ⟨59, of_decide_eq_true rfl⟩ cert273 cert274 (by decide +kernel) checked273 checked274
/-- The coverage subtree at node 270; `checked270` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert270 : Certificate 306 1228 1807 := .split ⟨225, of_decide_eq_true rfl⟩ cert271 cert272
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked270 : Certificate.checkMask projection candidates clauses 7343727459347616381702449100919579289416117419421561964261773468735452848539459536904306176 77371252457588135714357248 cert270 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7343727459347616381702449100919579289416117419421561964261773468735452848539459536904306176 77371252457588135714357248 7343727459347616381702503020812913590695706753451736003523120743024297929684421744124804608 53919893334301279589334030174039261347274366216333602550342934855680 ⟨225, of_decide_eq_true rfl⟩ cert271 cert272 (by decide +kernel) checked271 checked272
/-- The coverage subtree at node 268; `checked268` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert268 : Certificate 306 1228 1807 := .split ⟨240, of_decide_eq_true rfl⟩ cert269 cert270
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked268 : Certificate.checkMask projection candidates clauses 7343727459347616379935602036141194959832819918678643448434289571859833890417853335611686400 77371252457588135714357248 cert268 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7343727459347616379935602036141194959832819918678643448434289571859833890417853335611686400 77371252457588135714357248 7343727459347616381702449100919579289416117419421561964261773468735452848539459536904306176 1766847064778384329583297500742918515827483896952990210579194337006977024 ⟨240, of_decide_eq_true rfl⟩ cert269 cert270 (by decide +kernel) checked269 checked270
/-- The coverage subtree at node 266; `checked266` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert266 : Certificate 306 1228 1807 := .split ⟨207, of_decide_eq_true rfl⟩ cert267 cert268
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked266 : Certificate.checkMask projection candidates clauses 7343727459347616379935602035935506890167669163409272300614620758736991907213655852693110272 77371252457588135714357248 cert266 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7343727459347616379935602035935506890167669163409272300614620758736991907213655852693110272 77371252457588135714357248 7343727459347616379935602036141194959832819918678643448434289571859833890417853335611686400 205688069665150755269371147819668813200213235661785618632933376 ⟨207, of_decide_eq_true rfl⟩ cert267 cert268 (by decide +kernel) checked267 checked268
/-- The coverage subtree at node 264; `checked264` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert264 : Certificate 306 1228 1807 := .split ⟨182, of_decide_eq_true rfl⟩ cert265 cert266
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked264 : Certificate.checkMask projection candidates clauses 7343727459347616379935602035935506884037686999945716867181232650135755172738699363958701568 77371252457588135714357248 cert264 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7343727459347616379935602035935506884037686999945716867181232650135755172738699363958701568 77371252457588135714357248 7343727459347616379935602035935506890167669163409272300614620758736991907213655852693110272 6129982163463555433433388108678607986932544624448765952 ⟨182, of_decide_eq_true rfl⟩ cert265 cert266 (by decide +kernel) checked265 checked266
/-- The coverage subtree at node 262; `checked262` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert262 : Certificate 306 1228 1807 := .split ⟨171, of_decide_eq_true rfl⟩ cert263 cert264
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked262 : Certificate.checkMask projection candidates clauses 7343727459347616379935602035935506884034693844592463178004751503598352225114444014110686720 77371252457588135714357248 cert262 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7343727459347616379935602035935506884034693844592463178004751503598352225114444014110686720 77371252457588135714357248 7343727459347616379935602035935506884037686999945716867181232650135755172738699363958701568 2993155353253689176481146614774200081843485562372096 ⟨171, of_decide_eq_true rfl⟩ cert263 cert264 (by decide +kernel) checked263 checked264
/-- The coverage subtree at node 260; `checked260` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert260 : Certificate 306 1228 1807 := .split ⟨165, of_decide_eq_true rfl⟩ cert261 cert262
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked260 : Certificate.checkMask projection candidates clauses 7343727459347616379935602035935506884034647076540068589111368985683705304057815024269311488 77371252457588135714357248 cert260 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7343727459347616379935602035935506884034647076540068589111368985683705304057815024269311488 77371252457588135714357248 7343727459347616379935602035935506884034693844592463178004751503598352225114444014110686720 46768052394588893382517992018173514217125555732480 ⟨165, of_decide_eq_true rfl⟩ cert261 cert262 (by decide +kernel) checked261 checked262
/-- The coverage subtree at node 258; `checked258` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert258 : Certificate 306 1228 1807 := .split ⟨229, of_decide_eq_true rfl⟩ cert259 cert260
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked258 : Certificate.checkMask projection candidates clauses 7343727459347616379934739317642158063561217732057283960929812597062184005738419708741336576 77371252457588135714357248 cert258 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7343727459347616379934739317642158063561217732057283960929812597062184005738419708741336576 77371252457588135714357248 7343727459347616379935602035935506884034647076540068589111368985683705304057815024269311488 862718293348820473429344482784628181556388698892550776983451242332160 ⟨229, of_decide_eq_true rfl⟩ cert259 cert260 (by decide +kernel) checked259 checked260
/-- The coverage subtree at node 256; `checked256` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert256 : Certificate 306 1228 1807 := .split ⟨80, of_decide_eq_true rfl⟩ cert257 cert258
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked256 : Certificate.checkMask projection candidates clauses 7343727459347616379934739317642158063561217732057283960929812597060975079918805079566630400 77371252457588135714357248 cert256 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7343727459347616379934739317642158063561217732057283960929812597060975079918805079566630400 77371252457588135714357248 7343727459347616379934739317642158063561217732057283960929812597062184005738419708741336576 78580178277202764889063424 ⟨80, of_decide_eq_true rfl⟩ cert257 cert258 (by decide +kernel) checked257 checked258
/-- The coverage subtree at node 254; `checked254` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert254 : Certificate 306 1228 1807 := .split ⟨54, of_decide_eq_true rfl⟩ cert255 cert256
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked254 : Certificate.checkMask projection candidates clauses 7343727459347616379934739317642158063561217732057283960929812597060975079900790681057148416 77371252457588135714357248 cert254 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7343727459347616379934739317642158063561217732057283960929812597060975079900790681057148416 77371252457588135714357248 7343727459347616379934739317642158063561217732057283960929812597060975079918805079566630400 77371252475602534223839232 ⟨54, of_decide_eq_true rfl⟩ cert255 cert256 (by decide +kernel) checked255 checked256
/-- The coverage subtree at node 252; `checked252` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert252 : Certificate 306 1228 1807 := .split ⟨126, of_decide_eq_true rfl⟩ cert253 cert254
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked252 : Certificate.checkMask projection candidates clauses 7343727459347616379934739317642158063561217732057283875859220866826359214057138823115095552 77371252457588135714357248 cert252 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7343727459347616379934739317642158063561217732057283875859220866826359214057138823115095552 77371252457588135714357248 7343727459347616379934739317642158063561217732057283960929812597060975079900790681057148416 85070591730311987118301239993656410112 ⟨126, of_decide_eq_true rfl⟩ cert253 cert254 (by decide +kernel) checked253 checked254
/-- The coverage subtree at node 250; `checked250` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert250 : Certificate 306 1228 1807 := .split ⟨140, of_decide_eq_true rfl⟩ cert251 cert252
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked250 : Certificate.checkMask projection candidates clauses 7343727459347616379934739317642158063561217732055890079284312702880013231665098300520971776 77371252457588135714357248 cert250 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7343727459347616379934739317642158063561217732055890079284312702880013231665098300520971776 77371252457588135714357248 7343727459347616379934739317642158063561217732057283875859220866826359214057138823115095552 1393796574908164023717234849628658308481024 ⟨140, of_decide_eq_true rfl⟩ cert251 cert252 (by decide +kernel) checked251 checked252
/-- The coverage subtree at node 248; `checked248` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert248 : Certificate 306 1228 1807 := .split ⟨214, of_decide_eq_true rfl⟩ cert249 cert250
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked248 : Certificate.checkMask projection candidates clauses 7343727459347616379934739291314085146421921057576383158366704623156239381527820486943227392 77371252457588135714357248 cert248 = true := by
  exact Certificate.checkMask_split projection candidates clauses 7343727459347616379934739291314085146421921057576383158366704623156239381527820486943227392 77371252457588135714357248 7343727459347616379934739317642158063561217732055890079284312702880013231665098300520971776 26328072917139296674479506920917608079801145102594865949292101632 ⟨214, of_decide_eq_true rfl⟩ cert249 cert250 (by decide +kernel) checked249 checked250
/-- The coverage subtree at node 246; `checked246` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert246 : Certificate 306 1228 1807 := .split ⟨300, of_decide_eq_true rfl⟩ cert247 cert248
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked246 : Certificate.checkMask projection candidates clauses 5306691483013130293666293602904706985370452663910446907730564173801858081764483780759830016 77371252457588135714357248 cert246 = true := by
  exact Certificate.checkMask_split projection candidates clauses 5306691483013130293666293602904706985370452663910446907730564173801858081764483780759830016 77371252457588135714357248 7343727459347616379934739291314085146421921057576383158366704623156239381527820486943227392 2037035976334486086268445688409378161051468393665936250636140449431752552220924841897754624 ⟨300, of_decide_eq_true rfl⟩ cert247 cert248 (by decide +kernel) checked247 checked248
/-- The coverage subtree at node 244; `checked244` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert244 : Certificate 306 1228 1807 := .split ⟨293, of_decide_eq_true rfl⟩ cert245 cert246
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked244 : Certificate.checkMask projection candidates clauses 5290777139448017121117321370964008718487238067084931780772469326541276977860082712742772224 77371252457588135714357248 cert244 = true := by
  exact Certificate.checkMask_split projection candidates clauses 5290777139448017121117321370964008718487238067084931780772469326541276977860082712742772224 77371252457588135714357248 5306691483013130293666293602904706985370452663910446907730564173801858081764483780759830016 15914343565113172548972231940698266883214596825515126958094847337952356361989203731415040 ⟨293, of_decide_eq_true rfl⟩ cert245 cert246 (by decide +kernel) checked245 checked246
/-- The coverage subtree at node 242; `checked242` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert242 : Certificate 306 1228 1807 := .split ⟨65, of_decide_eq_true rfl⟩ cert243 cert244
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked242 : Certificate.checkMask projection candidates clauses 5290777139448017121117321370964008718487238067084931780772469326541276940966594565323668992 77371252457588135714357248 cert242 = true := by
  exact Certificate.checkMask_split projection candidates clauses 5290777139448017121117321370964008718487238067084931780772469326541276940966594565323668992 77371252457588135714357248 5290777139448017121117321370964008718487238067084931780772469326541276977860082712742772224 77371289351076283133460480 ⟨65, of_decide_eq_true rfl⟩ cert243 cert244 (by decide +kernel) checked243 checked244
/-- The coverage subtree at node 240; `checked240` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert240 : Certificate 306 1228 1807 := .split ⟨13, of_decide_eq_true rfl⟩ cert241 cert242
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked240 : Certificate.checkMask projection candidates clauses 5290777139448017121117321370964008718487238067084931780772469326541276940966594565323660800 77371252457588135714357248 cert240 = true := by
  exact Certificate.checkMask_split projection candidates clauses 5290777139448017121117321370964008718487238067084931780772469326541276940966594565323660800 77371252457588135714357248 5290777139448017121117321370964008718487238067084931780772469326541276940966594565323668992 77371252457588135714365440 ⟨13, of_decide_eq_true rfl⟩ cert241 cert242 (by decide +kernel) checked241 checked242
/-- The coverage subtree at node 238; `checked238` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert238 : Certificate 306 1228 1807 := .split ⟨12, of_decide_eq_true rfl⟩ cert239 cert240
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked238 : Certificate.checkMask projection candidates clauses 5290777139448017121117321370964008718487238067084931780772469326541276940966594565323656704 77371252457588135714357248 cert238 = true := by
  exact Certificate.checkMask_split projection candidates clauses 5290777139448017121117321370964008718487238067084931780772469326541276940966594565323656704 77371252457588135714357248 5290777139448017121117321370964008718487238067084931780772469326541276940966594565323660800 77371252457588135714361344 ⟨12, of_decide_eq_true rfl⟩ cert239 cert240 (by decide +kernel) checked239 checked240
/-- The coverage subtree at node 236; `checked236` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert236 : Certificate 306 1228 1807 := .split ⟨11, of_decide_eq_true rfl⟩ cert237 cert238
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked236 : Certificate.checkMask projection candidates clauses 5290777139448017121117321370964008718487238067084931780772469326541276940966594565323654656 77371252457588135714357248 cert236 = true := by
  exact Certificate.checkMask_split projection candidates clauses 5290777139448017121117321370964008718487238067084931780772469326541276940966594565323654656 77371252457588135714357248 5290777139448017121117321370964008718487238067084931780772469326541276940966594565323656704 77371252457588135714359296 ⟨11, of_decide_eq_true rfl⟩ cert237 cert238 (by decide +kernel) checked237 checked238
/-- The coverage subtree at node 234; `checked234` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert234 : Certificate 306 1228 1807 := .split ⟨9, of_decide_eq_true rfl⟩ cert235 cert236
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked234 : Certificate.checkMask projection candidates clauses 5290777139448017121117321370964008718487238067084931780772469326541276940966594565323654144 77371252457588135714357248 cert234 = true := by
  exact Certificate.checkMask_split projection candidates clauses 5290777139448017121117321370964008718487238067084931780772469326541276940966594565323654144 77371252457588135714357248 5290777139448017121117321370964008718487238067084931780772469326541276940966594565323654656 77371252457588135714357760 ⟨9, of_decide_eq_true rfl⟩ cert235 cert236 (by decide +kernel) checked235 checked236
/-- The coverage subtree at node 232; `checked232` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert232 : Certificate 306 1228 1807 := .split ⟨10, of_decide_eq_true rfl⟩ cert233 cert234
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked232 : Certificate.checkMask projection candidates clauses 5290777139448017121117321370964008718487238067084931780772469326541276940966594565323653120 77371252457588135714357248 cert232 = true := by
  exact Certificate.checkMask_split projection candidates clauses 5290777139448017121117321370964008718487238067084931780772469326541276940966594565323653120 77371252457588135714357248 5290777139448017121117321370964008718487238067084931780772469326541276940966594565323654144 77371252457588135714358272 ⟨10, of_decide_eq_true rfl⟩ cert233 cert234 (by decide +kernel) checked233 checked234
/-- The coverage subtree at node 230; `checked230` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert230 : Certificate 306 1228 1807 := .split ⟨290, of_decide_eq_true rfl⟩ cert231 cert232
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked230 : Certificate.checkMask projection candidates clauses 5288787846502377974548699841971421435126836242481742389902707470633704302978544431821520896 77371252457588135714357248 cert230 = true := by
  exact Certificate.checkMask_split projection candidates clauses 5288787846502377974548699841971421435126836242481742389902707470633704302978544431821520896 77371252457588135714357248 5290777139448017121117321370964008718487238067084931780772469326541276940966594565323653120 1989292945639146568621528992587283360401824603189390869761855984943890445638269216489472 ⟨290, of_decide_eq_true rfl⟩ cert231 cert232 (by decide +kernel) checked231 checked232
/-- The coverage subtree at node 228; `checked228` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert228 : Certificate 306 1228 1807 := .split ⟨205, of_decide_eq_true rfl⟩ cert229 cert230
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked228 : Certificate.checkMask projection candidates clauses 5288787846502377974548699841919999417710548553664399602947790267352993807177495061091876864 77371252457588135714357248 cert228 = true := by
  exact Certificate.checkMask_split projection candidates clauses 5288787846502377974548699841919999417710548553664399602947790267352993807177495061091876864 77371252457588135714357248 5288787846502377974548699841971421435126836242481742389902707470633704302978544431821520896 51422017416287688817342786954917203358081748258637506444001280 ⟨205, of_decide_eq_true rfl⟩ cert229 cert230 (by decide +kernel) checked229 checked230
/-- The coverage subtree at node 226; `checked226` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert226 : Certificate 306 1228 1807 := .split ⟨92, of_decide_eq_true rfl⟩ cert227 cert228
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked226 : Certificate.checkMask projection candidates clauses 5288787846502377974548699841919999417710548553664399602947790262401233650035973961495379968 77371252457588135714357248 cert226 = true := by
  exact Certificate.checkMask_split projection candidates clauses 5288787846502377974548699841919999417710548553664399602947790262401233650035973961495379968 77371252457588135714357248 5288787846502377974548699841919999417710548553664399602947790267352993807177495061091876864 5029131409599109235310854144 ⟨92, of_decide_eq_true rfl⟩ cert227 cert228 (by decide +kernel) checked227 checked228
/-- The coverage subtree at node 224; `checked224` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert224 : Certificate 306 1228 1807 := .split ⟨55, of_decide_eq_true rfl⟩ cert225 cert226
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked224 : Certificate.checkMask projection candidates clauses 5288787846502377974548699841919999417710548553664399602947790262401233649999945164476416000 77371252457588135714357248 cert224 = true := by
  exact Certificate.checkMask_split projection candidates clauses 5288787846502377974548699841919999417710548553664399602947790262401233649999945164476416000 77371252457588135714357248 5288787846502377974548699841919999417710548553664399602947790262401233650035973961495379968 77371252493616932733321216 ⟨55, of_decide_eq_true rfl⟩ cert225 cert226 (by decide +kernel) checked225 checked226
/-- The coverage subtree at node 222; `checked222` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert222 : Certificate 306 1228 1807 := .split ⟨68, of_decide_eq_true rfl⟩ cert223 cert224
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked222 : Certificate.checkMask projection candidates clauses 5288787846502377974548699841919999417710548553664399602947790262401233354852039985123590144 77371252457588135714357248 cert222 = true := by
  exact Certificate.checkMask_split projection candidates clauses 5288787846502377974548699841919999417710548553664399602947790262401233354852039985123590144 77371252457588135714357248 5288787846502377974548699841919999417710548553664399602947790262401233649999945164476416000 77371547605493315067183104 ⟨68, of_decide_eq_true rfl⟩ cert223 cert224 (by decide +kernel) checked223 checked224
/-- The coverage subtree at node 220; `checked220` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert220 : Certificate 306 1228 1807 := .split ⟨295, of_decide_eq_true rfl⟩ cert221 cert222
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked220 : Certificate.checkMask projection candidates clauses 5225130472241925284352810914157206350177690166362339095115410873358908939234435713055358976 77371252457588135714357248 cert220 = true := by
  exact Certificate.checkMask_split projection candidates clauses 5225130472241925284352810914157206350177690166362339095115410873358908939234435713055358976 77371252457588135714357248 5288787846502377974548699841919999417710548553664399602947790262401233354852039985123590144 63657374260452690195888927762793067532858387302060507832379389119695668075192407782588416 ⟨295, of_decide_eq_true rfl⟩ cert221 cert222 (by decide +kernel) checked221 checked222
/-- The coverage subtree at node 533; `checked533` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert533 : Certificate 306 1228 1807 := (.reject ⟨131, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked533 : Certificate.checkMask projection candidates clauses 5225130472241925284352810914157206350177690166362339095115410873358908939234435781774835712 77371252457588066994880512 cert533 = true := by
  decide +kernel
/-- The coverage subtree at node 219; `checked219` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert219 : Certificate 306 1228 1807 := .split ⟨36, of_decide_eq_true rfl⟩ cert220 cert533
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked219 : Certificate.checkMask projection candidates clauses 5225130472241925284352810914157206350177690166362339095115410873358908939234435713055358976 77371252457588066994880512 cert219 = true := by
  exact Certificate.checkMask_split projection candidates clauses 5225130472241925284352810914157206350177690166362339095115410873358908939234435713055358976 77371252457588066994880512 5225130472241925284352810914157206350177690166362339095115410873358908939234435781774835712 77371252457588135714357248 ⟨36, of_decide_eq_true rfl⟩ cert220 cert533 (by decide +kernel) checked220 checked533
/-- The coverage subtree at node 217; `checked217` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert217 : Certificate 306 1228 1807 := .split ⟨61, of_decide_eq_true rfl⟩ cert218 cert219
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked217 : Certificate.checkMask projection candidates clauses 5225130472241925284352810914157206350177690166362339095115410873358908936928592703841665024 77371252457588066994880512 cert217 = true := by
  exact Certificate.checkMask_split projection candidates clauses 5225130472241925284352810914157206350177690166362339095115410873358908936928592703841665024 77371252457588066994880512 5225130472241925284352810914157206350177690166362339095115410873358908939234435713055358976 77371254763431076208574464 ⟨61, of_decide_eq_true rfl⟩ cert218 cert219 (by decide +kernel) checked218 checked219
/-- The coverage subtree at node 215; `checked215` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert215 : Certificate 306 1228 1807 := .split ⟨57, of_decide_eq_true rfl⟩ cert216 cert217
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked215 : Certificate.checkMask projection candidates clauses 5225130472241925284352810914157206350177690166362339095115410873358908936784477515765809152 77371252457588066994880512 cert215 = true := by
  exact Certificate.checkMask_split projection candidates clauses 5225130472241925284352810914157206350177690166362339095115410873358908936784477515765809152 77371252457588066994880512 5225130472241925284352810914157206350177690166362339095115410873358908936928592703841665024 77371252601703255070736384 ⟨57, of_decide_eq_true rfl⟩ cert216 cert217 (by decide +kernel) checked216 checked217
/-- The coverage subtree at node 213; `checked213` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert213 : Certificate 306 1228 1807 := .split ⟨204, of_decide_eq_true rfl⟩ cert214 cert215
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked213 : Certificate.checkMask projection candidates clauses 5225130472241925284352810914131495341469546321953667701637952271718553688883952830400987136 77371252457588066994880512 cert213 = true := by
  exact Certificate.checkMask_split projection candidates clauses 5225130472241925284352810914131495341469546321953667701637952271718553688883952830400987136 77371252457588066994880512 5225130472241925284352810914157206350177690166362339095115410873358908936784477515765809152 25711008708143844408671393477458601717726500358112752359702528 ⟨204, of_decide_eq_true rfl⟩ cert214 cert215 (by decide +kernel) checked214 checked215
/-- The coverage subtree at node 211; `checked211` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert211 : Certificate 306 1228 1807 := .split ⟨81, of_decide_eq_true rfl⟩ cert212 cert213
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked211 : Certificate.checkMask projection candidates clauses 5225130472241925284352810914131495341469546321953667701637952271716135837244723572051574784 77371252457588066994880512 cert211 = true := by
  exact Certificate.checkMask_split projection candidates clauses 5225130472241925284352810914131495341469546321953667701637952271716135837244723572051574784 77371252457588066994880512 5225130472241925284352810914131495341469546321953667701637952271718553688883952830400987136 79789104096817325344292864 ⟨81, of_decide_eq_true rfl⟩ cert212 cert213 (by decide +kernel) checked212 checked213
/-- The coverage subtree at node 209; `checked209` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert209 : Certificate 306 1228 1807 := .split ⟨255, of_decide_eq_true rfl⟩ cert210 cert211
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked209 : Certificate.checkMask projection candidates clauses 5225130472241867388308192256033783555977041977999741066645619451434116108452719615486754816 77371252457588066994880512 cert209 = true := by
  exact Certificate.checkMask_split projection candidates clauses 5225130472241867388308192256033783555977041977999741066645619451434116108452719615486754816 77371252457588066994880512 5225130472241925284352810914131495341469546321953667701637952271716135837244723572051574784 57896044618658097711785492504343953926634992332820359390981249592023559700480 ⟨255, of_decide_eq_true rfl⟩ cert210 cert211 (by decide +kernel) checked210 checked211
/-- The coverage subtree at node 207; `checked207` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert207 : Certificate 306 1228 1807 := .split ⟨34, of_decide_eq_true rfl⟩ cert208 cert209
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked207 : Certificate.checkMask projection candidates clauses 5225130472241867388308192256033783555977041977999741066645619451434116108452719598306885632 77371252457588066994880512 cert207 = true := by
  exact Certificate.checkMask_split projection candidates clauses 5225130472241867388308192256033783555977041977999741066645619451434116108452719598306885632 77371252457588066994880512 5225130472241867388308192256033783555977041977999741066645619451434116108452719615486754816 77371252457588084174749696 ⟨34, of_decide_eq_true rfl⟩ cert208 cert209 (by decide +kernel) checked208 checked209
/-- The coverage subtree at node 205; `checked205` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert205 : Certificate 306 1228 1807 := .split ⟨45, of_decide_eq_true rfl⟩ cert206 cert207
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked205 : Certificate.checkMask projection candidates clauses 5225130472241867388308192256033783555977041977999741066645619451434116108452684413934796800 77371252457588066994880512 cert205 = true := by
  exact Certificate.checkMask_split projection candidates clauses 5225130472241867388308192256033783555977041977999741066645619451434116108452684413934796800 77371252457588066994880512 5225130472241867388308192256033783555977041977999741066645619451434116108452719598306885632 77371252457623251366969344 ⟨45, of_decide_eq_true rfl⟩ cert206 cert207 (by decide +kernel) checked206 checked207
/-- The coverage subtree at node 203; `checked203` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert203 : Certificate 306 1228 1807 := .split ⟨232, of_decide_eq_true rfl⟩ cert204 cert205
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked203 : Certificate.checkMask projection candidates clauses 5225130472241867388301290509686992992189607222137464041193168342461945721897521889710997504 77371252457588066994880512 cert203 = true := by
  exact Certificate.checkMask_split projection candidates clauses 5225130472241867388301290509686992992189607222137464041193168342461945721897521889710997504 77371252457588066994880512 5225130472241867388308192256033783555977041977999741066645619451434116108452684413934796800 6901746346790563787434755862277025452451109049541639012750591218679808 ⟨232, of_decide_eq_true rfl⟩ cert204 cert205 (by decide +kernel) checked204 checked205
/-- The coverage subtree at node 201; `checked201` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert201 : Certificate 306 1228 1807 := .split ⟨88, of_decide_eq_true rfl⟩ cert202 cert203
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked201 : Certificate.checkMask projection candidates clauses 5225130472241867388301290509686992992189607222137464041193168342152460712076176820986216448 77371252457588066994880512 cert201 = true := by
  exact Certificate.checkMask_split projection candidates clauses 5225130472241867388301290509686992992189607222137464041193168342152460712076176820986216448 77371252457588066994880512 5225130472241867388301290509686992992189607222137464041193168342461945721897521889710997504 386856262278933135719661568 ⟨88, of_decide_eq_true rfl⟩ cert202 cert203 (by decide +kernel) checked202 checked203
/-- The coverage subtree at node 199; `checked199` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert199 : Certificate 306 1228 1807 := .split ⟨87, of_decide_eq_true rfl⟩ cert200 cert201
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked199 : Certificate.checkMask projection candidates clauses 5225130472241867388301290509686992992189607222137464041193168341997718207165504286623825920 77371252457588066994880512 cert199 = true := by
  exact Certificate.checkMask_split projection candidates clauses 5225130472241867388301290509686992992189607222137464041193168341997718207165504286623825920 77371252457588066994880512 5225130472241867388301290509686992992189607222137464041193168342152460712076176820986216448 232113757368260601357271040 ⟨87, of_decide_eq_true rfl⟩ cert200 cert201 (by decide +kernel) checked200 checked201
/-- The coverage subtree at node 197; `checked197` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert197 : Certificate 306 1228 1807 := .split ⟨181, of_decide_eq_true rfl⟩ cert198 cert199
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked197 : Certificate.checkMask projection candidates clauses 5225130472241867388301290509686992989124616140405686324476474287697099839928026042256621568 77371252457588066994880512 cert197 = true := by
  exact Certificate.checkMask_split projection candidates clauses 5225130472241867388301290509686992989124616140405686324476474287697099839928026042256621568 77371252457588066994880512 5225130472241867388301290509686992992189607222137464041193168341997718207165504286623825920 3064991081731777716716694054377989619695066311362084864 ⟨181, of_decide_eq_true rfl⟩ cert198 cert199 (by decide +kernel) checked198 checked199
/-- The coverage subtree at node 195; `checked195` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert195 : Certificate 306 1228 1807 := .split ⟨155, of_decide_eq_true rfl⟩ cert196 cert197
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked195 : Certificate.checkMask projection candidates clauses 5225130472241867388301290509686992989124616094733760157885758093831948817544181678008729600 77371252457588066994880512 cert195 = true := by
  exact Certificate.checkMask_split projection candidates clauses 5225130472241867388301290509686992989124616094733760157885758093831948817544181678008729600 77371252457588066994880512 5225130472241867388301290509686992989124616140405686324476474287697099839928026042256621568 45671926166590716193942522274841432431242772480 ⟨155, of_decide_eq_true rfl⟩ cert196 cert197 (by decide +kernel) checked196 checked197
/-- The coverage subtree at node 193; `checked193` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert193 : Certificate 306 1228 1807 := .split ⟨98, of_decide_eq_true rfl⟩ cert194 cert195
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked193 : Certificate.checkMask projection candidates clauses 5225130472241867388301290509686992989124616094733760157885757776919298760486831303832928256 77371252457588066994880512 cert193 = true := by
  exact Certificate.checkMask_split projection candidates clauses 5225130472241867388301290509686992989124616094733760157885757776919298760486831303832928256 77371252457588066994880512 5225130472241867388301290509686992989124616094733760157885758093831948817544181678008729600 316990021309514938441170681856 ⟨98, of_decide_eq_true rfl⟩ cert194 cert195 (by decide +kernel) checked194 checked195
/-- The coverage subtree at node 191; `checked191` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert191 : Certificate 306 1228 1807 := .split ⟨102, of_decide_eq_true rfl⟩ cert192 cert193
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked191 : Certificate.checkMask projection candidates clauses 5225130472241867388301290509686992989124616094733760157885752706316897847569225317020106752 77371252457588066994880512 cert191 = true := by
  exact Certificate.checkMask_split projection candidates clauses 5225130472241867388301290509686992989124616094733760157885752706316897847569225317020106752 77371252457588066994880512 5225130472241867388301290509686992989124616094733760157885757776919298760486831303832928256 5070679772165375194053807702016 ⟨102, of_decide_eq_true rfl⟩ cert192 cert193 (by decide +kernel) checked192 checked193
/-- The coverage subtree at node 189; `checked189` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert189 : Certificate 306 1228 1807 := .split ⟨103, of_decide_eq_true rfl⟩ cert190 cert191
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked189 : Certificate.checkMask projection candidates clauses 5225130472241867388301290509686992989124616094733760157885742565112096021734013343394463744 77371252457588066994880512 cert189 = true := by
  exact Certificate.checkMask_split projection candidates clauses 5225130472241867388301290509686992989124616094733760157885742565112096021734013343394463744 77371252457588066994880512 5225130472241867388301290509686992989124616094733760157885752706316897847569225317020106752 10141282173078292800040620523520 ⟨103, of_decide_eq_true rfl⟩ cert190 cert191 (by decide +kernel) checked190 checked191
/-- The coverage subtree at node 187; `checked187` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert187 : Certificate 306 1228 1807 := .split ⟨21, of_decide_eq_true rfl⟩ cert188 cert189
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked187 : Certificate.checkMask projection candidates clauses 5225130472241867388301290509686992989124616094733760157885742565112096021734013343392366592 77371252457588066994880512 cert187 = true := by
  exact Certificate.checkMask_split projection candidates clauses 5225130472241867388301290509686992989124616094733760157885742565112096021734013343392366592 77371252457588066994880512 5225130472241867388301290509686992989124616094733760157885742565112096021734013343394463744 77371252457588066996977664 ⟨21, of_decide_eq_true rfl⟩ cert188 cert189 (by decide +kernel) checked188 checked189
/-- The coverage subtree at node 185; `checked185` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert185 : Certificate 306 1228 1807 := .split ⟨299, of_decide_eq_true rfl⟩ cert186 cert187
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked185 : Certificate.checkMask projection candidates clauses 4206612484074624345167067665482303908598881897900792032567672340434905371852344990300667904 77371252457588066994880512 cert185 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4206612484074624345167067665482303908598881897900792032567672340434905371852344990300667904 77371252457588066994880512 5225130472241867388301290509686992989124616094733760157885742565112096021734013343392366592 1018517988167243043134222844204689080525734196832968125318070224754561902339256420086579200 ⟨299, of_decide_eq_true rfl⟩ cert186 cert187 (by decide +kernel) checked186 checked187
/-- The coverage subtree at node 183; `checked183` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert183 : Certificate 306 1228 1807 := .split ⟨79, of_decide_eq_true rfl⟩ cert184 cert185
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked183 : Certificate.checkMask projection candidates clauses 4206612484074624345167067665482303908598881897900792032567672340434300908942537675713314816 77371252457588066994880512 cert183 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4206612484074624345167067665482303908598881897900792032567672340434300908942537675713314816 77371252457588066994880512 4206612484074624345167067665482303908598881897900792032567672340434905371852344990300667904 77975715367395381582233600 ⟨79, of_decide_eq_true rfl⟩ cert184 cert185 (by decide +kernel) checked184 checked185
/-- The coverage subtree at node 181; `checked181` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert181 : Certificate 306 1228 1807 := .split ⟨23, of_decide_eq_true rfl⟩ cert182 cert183
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked181 : Certificate.checkMask projection candidates clauses 4206612484074624345167067665482303908598881897900792032567672340434300908942537675704926208 77371252457588066994880512 cert181 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4206612484074624345167067665482303908598881897900792032567672340434300908942537675704926208 77371252457588066994880512 4206612484074624345167067665482303908598881897900792032567672340434300908942537675713314816 77371252457588067003269120 ⟨23, of_decide_eq_true rfl⟩ cert182 cert183 (by decide +kernel) checked182 checked183
/-- The coverage subtree at node 179; `checked179` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert179 : Certificate 306 1228 1807 := .split ⟨29, of_decide_eq_true rfl⟩ cert180 cert181
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked179 : Certificate.checkMask projection candidates clauses 4206612484074624345167067665482303908598881897900792032567672340434300908942537675168055296 77371252457588066994880512 cert179 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4206612484074624345167067665482303908598881897900792032567672340434300908942537675168055296 77371252457588066994880512 4206612484074624345167067665482303908598881897900792032567672340434300908942537675704926208 77371252457588067531751424 ⟨29, of_decide_eq_true rfl⟩ cert180 cert181 (by decide +kernel) checked180 checked181
/-- The coverage subtree at node 177; `checked177` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert177 : Certificate 306 1228 1807 := .split ⟨32, of_decide_eq_true rfl⟩ cert178 cert179
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked177 : Certificate.checkMask projection candidates clauses 4206612484074624345167067665482303908598881897900792032567672340434300908942537670873088000 77371252457588066994880512 cert177 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4206612484074624345167067665482303908598881897900792032567672340434300908942537670873088000 77371252457588066994880512 4206612484074624345167067665482303908598881897900792032567672340434300908942537675168055296 77371252457588071289847808 ⟨32, of_decide_eq_true rfl⟩ cert178 cert179 (by decide +kernel) checked178 checked179
/-- The coverage subtree at node 175; `checked175` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert175 : Certificate 306 1228 1807 := .split ⟨30, of_decide_eq_true rfl⟩ cert176 cert177
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked175 : Certificate.checkMask projection candidates clauses 4206612484074624345167067665482303908598881897900792032567672340434300908942537669799346176 77371252457588066994880512 cert175 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4206612484074624345167067665482303908598881897900792032567672340434300908942537669799346176 77371252457588066994880512 4206612484074624345167067665482303908598881897900792032567672340434300908942537670873088000 77371252457588068068622336 ⟨30, of_decide_eq_true rfl⟩ cert176 cert177 (by decide +kernel) checked176 checked177
/-- The coverage subtree at node 173; `checked173` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert173 : Certificate 306 1228 1807 := .split ⟨106, of_decide_eq_true rfl⟩ cert174 cert175
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked173 : Certificate.checkMask projection candidates clauses 4206612484074624345167067665482303908598881897900792032567591210795886302260841880794202112 77371252457588066994880512 cert173 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4206612484074624345167067665482303908598881897900792032567591210795886302260841880794202112 77371252457588066994880512 4206612484074624345167067665482303908598881897900792032567672340434300908942537669799346176 81129715785859139283856000024576 ⟨106, of_decide_eq_true rfl⟩ cert174 cert175 (by decide +kernel) checked174 checked175
/-- The coverage subtree at node 171; `checked171` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert171 : Certificate 306 1228 1807 := .split ⟨206, of_decide_eq_true rfl⟩ cert172 cert173
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked171 : Certificate.checkMask projection candidates clauses 4206612484074624345167067665379459873766306520266106458657756804234465310658743139334914048 77371252457588066994880512 cert171 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4206612484074624345167067665379459873766306520266106458657756804234465310658743139334914048 77371252457588066994880512 4206612484074624345167067665482303908598881897900792032567591210795886302260841880794202112 102844034832575377634685573909834406638792244059686808454168576 ⟨206, of_decide_eq_true rfl⟩ cert172 cert173 (by decide +kernel) checked172 checked173
/-- The coverage subtree at node 169; `checked169` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert169 : Certificate 306 1228 1807 := .split ⟨151, of_decide_eq_true rfl⟩ cert170 cert171
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked169 : Certificate.checkMask projection candidates clauses 4206612484074624345167067665379459873766306517411611073245837042117893371759752866569420800 77371252457588066994880512 cert169 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4206612484074624345167067665379459873766306517411611073245837042117893371759752866569420800 77371252457588066994880512 4206612484074624345167067665379459873766306520266106458657756804234465310658743139334914048 2854495385411919762193943191356578339760373760 ⟨151, of_decide_eq_true rfl⟩ cert170 cert171 (by decide +kernel) checked170 checked171
/-- The coverage subtree at node 167; `checked167` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert167 : Certificate 306 1228 1807 := .split ⟨52, of_decide_eq_true rfl⟩ cert168 cert169
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked167 : Certificate.checkMask projection candidates clauses 4206612484074624345167067665379459873766306517411611073245837042117893371755249266942050304 77371252457588066994880512 cert167 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4206612484074624345167067665379459873766306517411611073245837042117893371755249266942050304 77371252457588066994880512 4206612484074624345167067665379459873766306517411611073245837042117893371759752866569420800 77371252462091666622251008 ⟨52, of_decide_eq_true rfl⟩ cert168 cert169 (by decide +kernel) checked168 checked169
/-- The coverage subtree at node 165; `checked165` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert165 : Certificate 306 1228 1807 := .split ⟨42, of_decide_eq_true rfl⟩ cert166 cert167
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked165 : Certificate.checkMask projection candidates clauses 4206612484074624345167067665379459873766306517411611073245837042117893371755244868895539200 77371252457588066994880512 cert165 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4206612484074624345167067665379459873766306517411611073245837042117893371755244868895539200 77371252457588066994880512 4206612484074624345167067665379459873766306517411611073245837042117893371755249266942050304 77371252457592465041391616 ⟨42, of_decide_eq_true rfl⟩ cert166 cert167 (by decide +kernel) checked166 checked167
/-- The coverage subtree at node 163; `checked163` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert163 : Certificate 306 1228 1807 := .split ⟨108, of_decide_eq_true rfl⟩ cert164 cert165
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked163 : Certificate.checkMask projection candidates clauses 4206612484074624345167067665379459873766306517411611073245512523564234945028461712874962944 77371252457588066994880512 cert163 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4206612484074624345167067665379459873766306517411611073245512523564234945028461712874962944 77371252457588066994880512 4206612484074624345167067665379459873766306517411611073245837042117893371755244868895539200 324518631029679184371223015456768 ⟨108, of_decide_eq_true rfl⟩ cert164 cert165 (by decide +kernel) checked164 checked165
/-- The coverage subtree at node 161; `checked161` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert161 : Certificate 306 1228 1807 := .split ⟨296, of_decide_eq_true rfl⟩ cert162 cert163
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked161 : Certificate.checkMask projection candidates clauses 4079297735553718964775289809853873738700589742807490057580753745479586113793253168738500608 77371252457588066994880512 cert161 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4079297735553718964775289809853873738700589742807490057580753745479586113793253168738500608 77371252457588066994880512 4206612484074624345167067665379459873766306517411611073245512523564234945028461712874962944 127314748520905380391777855525586135065716774604121015664758778162020083692796611131342848 ⟨296, of_decide_eq_true rfl⟩ cert162 cert163 (by decide +kernel) checked162 checked163
/-- The coverage subtree at node 159; `checked159` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert159 : Certificate 306 1228 1807 := .split ⟨237, of_decide_eq_true rfl⟩ cert160 cert161
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked159 : Certificate.checkMask projection candidates clauses 4079297735553718964554433926756575697502677555214625243102318258370133744028052393576923136 77371252457588066994880512 cert159 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4079297735553718964554433926756575697502677555214625243102318258370133744028052393576923136 77371252457588066994880512 4079297735553718964775289809853873738700589742807490057580753745479586113793253168738500608 220855883097298041197912187592864814478435487186823622222788842156457984 ⟨237, of_decide_eq_true rfl⟩ cert160 cert161 (by decide +kernel) checked160 checked161
/-- The coverage subtree at node 157; `checked157` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert157 : Certificate 306 1228 1807 := .split ⟨189, of_decide_eq_true rfl⟩ cert158 cert159
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked157 : Certificate.checkMask projection candidates clauses 4079297735553718964554433926756574912864960631879529763628640357411831731233621835572609024 77371252457588066994880512 cert157 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4079297735553718964554433926756574912864960631879529763628640357411831731233621835572609024 77371252457588066994880512 4079297735553718964554433926756575697502677555214625243102318258370133744028052393576923136 784637716923335095479473677901035673265252018624999194624 ⟨189, of_decide_eq_true rfl⟩ cert158 cert159 (by decide +kernel) checked158 checked159
/-- The coverage subtree at node 155; `checked155` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert155 : Certificate 306 1228 1807 := .split ⟨172, of_decide_eq_true rfl⟩ cert156 cert157
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked155 : Certificate.checkMask projection candidates clauses 4079297735553718964554433926756574912858974321173022385275678064337025835985111135876579328 77371252457588066994880512 cert155 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4079297735553718964554433926756574912858974321173022385275678064337025835985111135876579328 77371252457588066994880512 4079297735553718964554433926756574912864960631879529763628640357411831731233621835572609024 5986310706507378352962293152177147706098766690910208 ⟨172, of_decide_eq_true rfl⟩ cert156 cert157 (by decide +kernel) checked156 checked157
/-- The coverage subtree at node 153; `checked153` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert153 : Certificate 306 1228 1807 := .split ⟨139, of_decide_eq_true rfl⟩ cert154 cert155
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked153 : Certificate.checkMask projection candidates clauses 4079297735553718964554433926756574912858974321172325486988223982363852844789090874579517440 77371252457588066994880512 cert153 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4079297735553718964554433926756574912858974321172325486988223982363852844789090874579517440 77371252457588066994880512 4079297735553718964554433926756574912858974321173022385275678064337025835985111135876579328 696898287454082050544243653608328291942400 ⟨139, of_decide_eq_true rfl⟩ cert154 cert155 (by decide +kernel) checked154 checked155
/-- The coverage subtree at node 151; `checked151` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert151 : Certificate 306 1228 1807 := .split ⟨71, of_decide_eq_true rfl⟩ cert152 cert153
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked151 : Certificate.checkMask projection candidates clauses 4079297735553718964554433926756574912858974321172325486988223982363850483605849439756910592 77371252457588066994880512 cert151 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4079297735553718964554433926756574912858974321172325486988223982363850483605849439756910592 77371252457588066994880512 4079297735553718964554433926756574912858974321172325486988223982363852844789090874579517440 77373613640829501817487360 ⟨71, of_decide_eq_true rfl⟩ cert152 cert153 (by decide +kernel) checked152 checked153
/-- The coverage subtree at node 149; `checked149` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert149 : Certificate 306 1228 1807 := .split ⟨217, of_decide_eq_true rfl⟩ cert150 cert151
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked149 : Certificate.checkMask projection candidates clauses 4079297735553718964554433716131991575744600925336270119647359344573659682507626931134955520 77371252457588066994880512 cert149 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4079297735553718964554433716131991575744600925336270119647359344573659682507626931134955520 77371252457588066994880512 4079297735553718964554433926756574912858974321172325486988223982363850483605849439756910592 210624583337114373395836055367340864637867562053555810575616835584 ⟨217, of_decide_eq_true rfl⟩ cert150 cert151 (by decide +kernel) checked150 checked151
/-- The coverage subtree at node 147; `checked147` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert147 : Certificate 306 1228 1807 := .split ⟨43, of_decide_eq_true rfl⟩ cert148 cert149
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked147 : Certificate.checkMask projection candidates clauses 4079297735553718964554433716131991575744600925336270119647359344573659682507618135041933312 77371252457588066994880512 cert147 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4079297735553718964554433716131991575744600925336270119647359344573659682507618135041933312 77371252457588066994880512 4079297735553718964554433716131991575744600925336270119647359344573659682507626931134955520 77371252457596863087902720 ⟨43, of_decide_eq_true rfl⟩ cert148 cert149 (by decide +kernel) checked148 checked149
/-- The coverage subtree at node 145; `checked145` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert145 : Certificate 306 1228 1807 := .split ⟨238, of_decide_eq_true rfl⟩ cert146 cert147
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked145 : Certificate.checkMask projection candidates clauses 4079297735553718964112721949937395493348776550150540490690488370354754942977216584718778368 77371252457588066994880512 cert145 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4079297735553718964112721949937395493348776550150540490690488370354754942977216584718778368 77371252457588066994880512 4079297735553718964554433716131991575744600925336270119647359344573659682507618135041933312 441711766194596082395824375185729628956870974296275991987989617318035456 ⟨238, of_decide_eq_true rfl⟩ cert146 cert147 (by decide +kernel) checked146 checked147
/-- The coverage subtree at node 143; `checked143` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert143 : Certificate 306 1228 1807 := .split ⟨91, of_decide_eq_true rfl⟩ cert144 cert145
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked143 : Certificate.checkMask projection candidates clauses 4079297735553718964112721949937395493348776550150540490690488367878874864406456034920529920 77371252457588066994880512 cert143 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4079297735553718964112721949937395493348776550150540490690488367878874864406456034920529920 77371252457588066994880512 4079297735553718964112721949937395493348776550150540490690488370354754942977216584718778368 2553251331028348616793128960 ⟨91, of_decide_eq_true rfl⟩ cert144 cert145 (by decide +kernel) checked144 checked145
/-- The coverage subtree at node 141; `checked141` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert141 : Certificate 306 1228 1807 := .split ⟨201, of_decide_eq_true rfl⟩ cert142 cert143
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked141 : Certificate.checkMask projection candidates clauses 4079297735553718964112721949934181617260258569599456566505806042673830458418890449249927168 77371252457588066994880512 cert141 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4079297735553718964112721949934181617260258569599456566505806042673830458418890449249927168 77371252457588066994880512 4079297735553718964112721949937395493348776550150540490690488367878874864406456034920529920 3213876088517980551083924184682325282415658445153652665483264 ⟨201, of_decide_eq_true rfl⟩ cert142 cert143 (by decide +kernel) checked142 checked143
/-- The coverage subtree at node 139; `checked139` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert139 : Certificate 306 1228 1807 := .split ⟨15, of_decide_eq_true rfl⟩ cert140 cert141
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked139 : Certificate.checkMask projection candidates clauses 4079297735553718964112721949934181617260258569599456566505806042673830458418890449249894400 77371252457588066994880512 cert139 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4079297735553718964112721949934181617260258569599456566505806042673830458418890449249894400 77371252457588066994880512 4079297735553718964112721949934181617260258569599456566505806042673830458418890449249927168 77371252457588066994913280 ⟨15, of_decide_eq_true rfl⟩ cert140 cert141 (by decide +kernel) checked140 checked141
/-- The coverage subtree at node 137; `checked137` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert137 : Certificate 306 1228 1807 := .split ⟨50, of_decide_eq_true rfl⟩ cert138 cert139
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked137 : Certificate.checkMask projection candidates clauses 4079297735553718964112721949934181617260258569599456566505806042673830458417764549343051776 77371252457588066994880512 cert137 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4079297735553718964112721949934181617260258569599456566505806042673830458417764549343051776 77371252457588066994880512 4079297735553718964112721949934181617260258569599456566505806042673830458418890449249894400 77371252458713966901723136 ⟨50, of_decide_eq_true rfl⟩ cert138 cert139 (by decide +kernel) checked138 checked139
/-- The coverage subtree at node 135; `checked135` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert135 : Certificate 306 1228 1807 := .split ⟨246, of_decide_eq_true rfl⟩ cert136 cert137
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked135 : Certificate.checkMask projection candidates clauses 4079297735553718851034509804117584523929218522052671553546836642634217138634967666615386112 77371252457588066994880512 cert135 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4079297735553718851034509804117584523929218522052671553546836642634217138634967666615386112 77371252457588066994880512 4079297735553718964112721949934181617260258569599456566505806042673830458417764549343051776 113078212145816597093331040047546785012958969400116984572240384949722546176 ⟨246, of_decide_eq_true rfl⟩ cert136 cert137 (by decide +kernel) checked136 checked137
/-- The coverage subtree at node 133; `checked133` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert133 : Certificate 306 1228 1807 := .split ⟨211, of_decide_eq_true rfl⟩ cert134 cert135
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked133 : Certificate.checkMask projection candidates clauses 4079297735553718851034509800826575409286806437742733188432135632668745407367807939918168064 77371252457588066994880512 cert133 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4079297735553718851034509800826575409286806437742733188432135632668745407367807939918168064 77371252457588066994880512 4079297735553718851034509804117584523929218522052671553546836642634217138634967666615386112 3291009114642412084309938365114701010042842983724747793692098560 ⟨211, of_decide_eq_true rfl⟩ cert134 cert135 (by decide +kernel) checked134 checked135
/-- The coverage subtree at node 131; `checked131` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert131 : Certificate 306 1228 1807 := .split ⟨164, of_decide_eq_true rfl⟩ cert132 cert133
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked131 : Certificate.checkMask projection candidates clauses 4079297735553718851034509800826575409286783053716535893985444373711421946839493444997480448 77371252457588066994880512 cert131 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4079297735553718851034509800826575409286783053716535893985444373711421946839493444997480448 77371252457588066994880512 4079297735553718851034509800826575409286806437742733188432135632668745407367807939918168064 23384026197294446691259034694712985902561915568128 ⟨164, of_decide_eq_true rfl⟩ cert132 cert133 (by decide +kernel) checked132 checked133
/-- The coverage subtree at node 129; `checked129` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert129 : Certificate 306 1228 1807 := .split ⟨148, of_decide_eq_true rfl⟩ cert130 cert131
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked129 : Certificate.checkMask projection candidates clauses 4079297735553718851034509800826575409286783053359723970808954403446850454477119660901793792 77371252457588066994880512 cert129 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4079297735553718851034509800826575409286783053359723970808954403446850454477119660901793792 77371252457588066994880512 4079297735553718851034509800826575409286783053716535893985444373711421946839493444997480448 356811923176489970341942744819961851090567168 ⟨148, of_decide_eq_true rfl⟩ cert130 cert131 (by decide +kernel) checked130 checked131
/-- The coverage subtree at node 127; `checked127` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert127 : Certificate 306 1228 1807 := .split ⟨35, of_decide_eq_true rfl⟩ cert128 cert129
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked127 : Certificate.checkMask projection candidates clauses 4079297735553718851034509800826575409286783053359723970808954403446850454477119626542055424 77371252457588066994880512 cert127 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4079297735553718851034509800826575409286783053359723970808954403446850454477119626542055424 77371252457588066994880512 4079297735553718851034509800826575409286783053359723970808954403446850454477119660901793792 77371252457588101354618880 ⟨35, of_decide_eq_true rfl⟩ cert128 cert129 (by decide +kernel) checked128 checked129
/-- The coverage subtree at node 125; `checked125` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert125 : Certificate 306 1228 1807 := .split ⟨291, of_decide_eq_true rfl⟩ cert126 cert127
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked125 : Certificate.checkMask projection candidates clauses 4075319149662440557897266742841400842565979404153345189069430691631705178501019359537790976 77371252457588066994880512 cert125 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4075319149662440557897266742841400842565979404153345189069430691631705178501019359537790976 77371252457588066994880512 4079297735553718851034509800826575409286783053359723970808954403446850454477119626542055424 3978585891278293137243057985174566720803649206378781739523711892516528433688333999144960 ⟨291, of_decide_eq_true rfl⟩ cert126 cert127 (by decide +kernel) checked126 checked127
/-- The coverage subtree at node 123; `checked123` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert123 : Certificate 306 1228 1807 := .split ⟨287, of_decide_eq_true rfl⟩ cert124 cert125
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked123 : Certificate.checkMask projection candidates clauses 4075070488044235664576189051717327432145929176077946515210710459643258598752513092850024448 77371252457588066994880512 cert123 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4075070488044235664576189051717327432145929176077946515210710459643258598752513092850024448 77371252457588066994880512 4075319149662440557897266742841400842565979404153345189069430691631705178501019359537790976 248661618204893321077691124073410420050228075398673858720232065817832206094333682647040 ⟨287, of_decide_eq_true rfl⟩ cert124 cert125 (by decide +kernel) checked124 checked125
/-- The coverage subtree at node 121; `checked121` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert121 : Certificate 306 1228 1807 := .split ⟨146, of_decide_eq_true rfl⟩ cert122 cert123
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked121 : Certificate.checkMask projection candidates clauses 4075070488044235664576189051717327432145929175988743534416587967077115725661919646826102784 77371252457588066994880512 cert121 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4075070488044235664576189051717327432145929175988743534416587967077115725661919646826102784 77371252457588066994880512 4075070488044235664576189051717327432145929176077946515210710459643258598752513092850024448 89202980794122492643514125548181513018802176 ⟨146, of_decide_eq_true rfl⟩ cert122 cert123 (by decide +kernel) checked122 checked123
/-- The coverage subtree at node 119; `checked119` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert119 : Certificate 306 1228 1807 := .split ⟨147, of_decide_eq_true rfl⟩ cert120 cert121
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked119 : Certificate.checkMask projection candidates clauses 4075070488044235664576189051717327432145929175810337572828342981944829979480732754778259456 77371252457588066994880512 cert119 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4075070488044235664576189051717327432145929175810337572828342981944829979480732754778259456 77371252457588066994880512 4075070488044235664576189051717327432145929175988743534416587967077115725661919646826102784 178405961588244985209656998638774959042723840 ⟨147, of_decide_eq_true rfl⟩ cert120 cert121 (by decide +kernel) checked120 checked121
/-- The coverage subtree at node 117; `checked117` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert117 : Certificate 306 1228 1807 := .split ⟨144, of_decide_eq_true rfl⟩ cert118 cert119
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked117 : Certificate.checkMask projection candidates clauses 4075070488044235664576189051717327432145929175788036827629812358803294261208084393272279040 77371252457588066994880512 cert117 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4075070488044235664576189051717327432145929175788036827629812358803294261208084393272279040 77371252457588066994880512 4075070488044235664576189051717327432145929175810337572828342981944829979480732754778259456 22300745198530623218906970730236428500860928 ⟨144, of_decide_eq_true rfl⟩ cert118 cert119 (by decide +kernel) checked118 checked119
/-- The coverage subtree at node 115; `checked115` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert115 : Certificate 306 1228 1807 := .split ⟨142, of_decide_eq_true rfl⟩ cert116 cert117
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked115 : Certificate.checkMask projection candidates clauses 4075070488044235664576189051717327432145929175782461641330179703017910331639922302895783936 77371252457588066994880512 cert115 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4075070488044235664576189051717327432145929175782461641330179703017910331639922302895783936 77371252457588066994880512 4075070488044235664576189051717327432145929175788036827629812358803294261208084393272279040 5575186299632655862755182025750157371375616 ⟨142, of_decide_eq_true rfl⟩ cert116 cert117 (by decide +kernel) checked116 checked117
/-- The coverage subtree at node 113; `checked113` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert113 : Certificate 306 1228 1807 := .split ⟨37, of_decide_eq_true rfl⟩ cert114 cert115
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked113 : Certificate.checkMask projection candidates clauses 4075070488044235664576189051717327432145929175782461641330179703017910331639922165456830464 77371252457588066994880512 cert113 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4075070488044235664576189051717327432145929175782461641330179703017910331639922165456830464 77371252457588066994880512 4075070488044235664576189051717327432145929175782461641330179703017910331639922302895783936 77371252457588204433833984 ⟨37, of_decide_eq_true rfl⟩ cert114 cert115 (by decide +kernel) checked114 checked115
/-- The coverage subtree at node 111; `checked111` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert111 : Certificate 306 1228 1807 := .split ⟨226, of_decide_eq_true rfl⟩ cert112 cert113
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked111 : Certificate.checkMask projection candidates clauses 4075070488044235664576081211930658829586750507722113562807485154440220169349997751015833600 77371252457588066994880512 cert111 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4075070488044235664576081211930658829586750507722113562807485154440220169349997751015833600 77371252457588066994880512 4075070488044235664576189051717327432145929175782461641330179703017910331639922165456830464 107839786668602559178668060348078522694548655061414747512481435877376 ⟨226, of_decide_eq_true rfl⟩ cert112 cert113 (by decide +kernel) checked112 checked113
/-- The coverage subtree at node 109; `checked109` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert109 : Certificate 306 1228 1807 := .split ⟨267, of_decide_eq_true rfl⟩ cert110 cert111
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked109 : Certificate.checkMask projection candidates clauses 4075070487807093465818057643703185452288957672438616634212253279287411037301791661513244672 77371252457588066994880512 cert109 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4075070487807093465818057643703185452288957672438616634212253279287411037301791661513244672 77371252457588066994880512 4075070488044235664576081211930658829586750507722113562807485154440220169349997751015833600 237142198758023568227473377297792835283496928595231875230180384505794156497469440 ⟨267, of_decide_eq_true rfl⟩ cert110 cert111 (by decide +kernel) checked110 checked111
/-- The coverage subtree at node 107; `checked107` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert107 : Certificate 306 1228 1807 := .split ⟨289, of_decide_eq_true rfl⟩ cert108 cert109
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked107 : Certificate.checkMask projection candidates clauses 4074075841334273892533746879206891810608756760137021938777372351333624718307766594762178560 77371252457588066994880512 cert107 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4074075841334273892533746879206891810608756760137021938777372351333624718307766594762178560 77371252457588066994880512 4075070487807093465818057643703185452288957672438616634212253279287411037301791661513244672 994646472819573284310764496293641680200912301594695434880928031157571451613133745946624 ⟨289, of_decide_eq_true rfl⟩ cert108 cert109 (by decide +kernel) checked108 checked109
/-- The coverage subtree at node 105; `checked105` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert105 : Certificate 306 1228 1807 := .split ⟨111, of_decide_eq_true rfl⟩ cert106 cert107
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked105 : Certificate.checkMask projection candidates clauses 4074075841334273892533746879206891810608756760137021938774776202904357304493501346597568512 77371252457588066994880512 cert105 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4074075841334273892533746879206891810608756760137021938774776202904357304493501346597568512 77371252457588066994880512 4074075841334273892533746879206891810608756760137021938777372351333624718307766594762178560 2596148506638666271853315159490560 ⟨111, of_decide_eq_true rfl⟩ cert106 cert107 (by decide +kernel) checked106 checked107
/-- The coverage subtree at node 103; `checked103` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert103 : Certificate 306 1228 1807 := .split ⟨268, of_decide_eq_true rfl⟩ cert104 cert105
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked103 : Certificate.checkMask projection candidates clauses 4074075840859989495017699742751945056013171089570028081584312452598739040397089167592390656 77371252457588066994880512 cert103 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4074075840859989495017699742751945056013171089570028081584312452598739040397089167592390656 77371252457588066994880512 4074075841334273892533746879206891810608756760137021938774776202904357304493501346597568512 474284397516047136454946754595585670566993857190463750382989516554000246000058368 ⟨268, of_decide_eq_true rfl⟩ cert104 cert105 (by decide +kernel) checked104 checked105
/-- The coverage subtree at node 101; `checked101` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert101 : Certificate 306 1228 1807 := .split ⟨78, of_decide_eq_true rfl⟩ cert102 cert103
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked101 : Certificate.checkMask projection candidates clauses 4074075840859989495017699742751945056013171089570028081584312452598436808942185510298714112 77371252457588066994880512 cert101 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4074075840859989495017699742751945056013171089570028081584312452598436808942185510298714112 77371252457588066994880512 4074075840859989495017699742751945056013171089570028081584312452598739040397089167592390656 77673483912491724288557056 ⟨78, of_decide_eq_true rfl⟩ cert102 cert103 (by decide +kernel) checked102 checked103
/-- The coverage subtree at node 99; `checked99` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert99 : Certificate 306 1228 1807 := .split ⟨209, of_decide_eq_true rfl⟩ cert100 cert101
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked99 : Certificate.checkMask projection candidates clauses 4074075840859989495017699741929192777352568068492543490305637200107068876125395578624409600 77371252457588066994880512 cert99 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4074075840859989495017699741929192777352568068492543490305637200107068876125395578624409600 77371252457588066994880512 4074075840859989495017699742751945056013171089570028081584312452598436808942185510298714112 822752278660603021077484591278675252568739185274377998669185024 ⟨209, of_decide_eq_true rfl⟩ cert100 cert101 (by decide +kernel) checked100 checked101
/-- The coverage subtree at node 97; `checked97` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert97 : Certificate 306 1228 1807 := .split ⟨143, of_decide_eq_true rfl⟩ cert98 cert99
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked97 : Certificate.checkMask projection candidates clauses 4074075840859989495017699741929192777352568068481393117706371888536301016989071397871419392 77371252457588066994880512 cert97 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4074075840859989495017699741929192777352568068481393117706371888536301016989071397871419392 77371252457588066994880512 4074075840859989495017699741929192777352568068492543490305637200107068876125395578624409600 11150372599265311648139111593912247747870720 ⟨143, of_decide_eq_true rfl⟩ cert98 cert99 (by decide +kernel) checked98 checked99
/-- The coverage subtree at node 95; `checked95` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert95 : Certificate 306 1228 1807 := .split ⟨145, of_decide_eq_true rfl⟩ cert96 cert97
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked95 : Certificate.checkMask projection candidates clauses 4074075840859989495017699741929192777352568068436791627309310642253229580443774674859458560 77371252457588066994880512 cert95 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4074075840859989495017699741929192777352568068436791627309310642253229580443774674859458560 77371252457588066994880512 4074075840859989495017699741929192777352568068481393117706371888536301016989071397871419392 44601490397061246360442689002884790006841344 ⟨145, of_decide_eq_true rfl⟩ cert96 cert97 (by decide +kernel) checked96 checked97
/-- The coverage subtree at node 93; `checked93` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert93 : Certificate 306 1228 1807 := .split ⟨69, of_decide_eq_true rfl⟩ cert94 cert95
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked93 : Certificate.checkMask projection candidates clauses 4074075840859989495017699741929192777352568068436791627309310642253228990147964316153806848 77371252457588066994880512 cert93 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4074075840859989495017699741929192777352568068436791627309310642253228990147964316153806848 77371252457588066994880512 4074075840859989495017699741929192777352568068436791627309310642253229580443774674859458560 77371842753398425700532224 ⟨69, of_decide_eq_true rfl⟩ cert94 cert95 (by decide +kernel) checked94 checked95
/-- The coverage subtree at node 91; `checked91` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert91 : Certificate 306 1228 1807 := .split ⟨301, of_decide_eq_true rfl⟩ cert92 cert93
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked91 : Certificate.checkMask projection candidates clauses 3888191017322480808365110436455249631281104919126037029743544466390621290903787012096 77371252457588066994880512 cert91 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3888191017322480808365110436455249631281104919126037029743544466390621290903787012096 77371252457588066994880512 4074075840859989495017699741929192777352568068436791627309310642253228990147964316153806848 4074071952668972172536891376818756322102936787331872501272280898786133851984261479361675264 ⟨301, of_decide_eq_true rfl⟩ cert92 cert93 (by decide +kernel) checked92 checked93
/-- The coverage subtree at node 89; `checked89` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert89 : Certificate 306 1228 1807 := .split ⟨230, of_decide_eq_true rfl⟩ cert90 cert91
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked89 : Certificate.checkMask projection candidates clauses 3888191017322479082928523738814302772592139349869673916966301423793982500272731062272 77371252457588066994880512 cert89 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3888191017322479082928523738814302772592139349869673916966301423793982500272731062272 77371252457588066994880512 3888191017322480808365110436455249631281104919126037029743544466390621290903787012096 1725436586697640946858688965569256363112777320413849096378698050830336 ⟨230, of_decide_eq_true rfl⟩ cert90 cert91 (by decide +kernel) checked90 checked91
/-- The coverage subtree at node 87; `checked87` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert87 : Certificate 306 1228 1807 := .split ⟨213, of_decide_eq_true rfl⟩ cert88 cert89
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked87 : Certificate.checkMask projection candidates clauses 3888191017322479082915359702355733124254899596409215112926439536868913861365942190080 77371252457588066994880512 cert87 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3888191017322479082915359702355733124254899596409215112926439536868913861365942190080 77371252457588066994880512 3888191017322479082928523738814302772592139349869673916966301423793982500272731062272 13164036458569648337239753460458804039939258177526226973783752704 ⟨213, of_decide_eq_true rfl⟩ cert88 cert89 (by decide +kernel) checked88 checked89
/-- The coverage subtree at node 85; `checked85` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert85 : Certificate 306 1228 1807 := .split ⟨38, of_decide_eq_true rfl⟩ cert86 cert87
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked85 : Certificate.checkMask projection candidates clauses 3888191017322479082915359702355733124254899596409215112926439536868913861091064283136 77371252457588066994880512 cert85 = true := by
  exact Certificate.checkMask_split projection candidates clauses 3888191017322479082915359702355733124254899596409215112926439536868913861091064283136 77371252457588066994880512 3888191017322479082915359702355733124254899596409215112926439536868913861365942190080 77371252457588341872787456 ⟨38, of_decide_eq_true rfl⟩ cert86 cert87 (by decide +kernel) checked86 checked87
/-- The coverage subtree at node 83; `checked83` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert83 : Certificate 306 1228 1807 := .split ⟨281, of_decide_eq_true rfl⟩ cert84 cert85
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked83 : Certificate.checkMask projection candidates clauses 2853232871020941076435888708695310970085918304936070422814717391105290680647286784 77371252457588066994880512 cert83 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2853232871020941076435888708695310970085918304936070422814717391105290680647286784 77371252457588066994880512 3888191017322479082915359702355733124254899596409215112926439536868913861091064283136 3885337784451458141838923813647037813284813678104279042503702190730266158477411876864 ⟨281, of_decide_eq_true rfl⟩ cert84 cert85 (by decide +kernel) checked84 checked85
/-- The coverage subtree at node 81; `checked81` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert81 : Certificate 306 1228 1807 := .split ⟨218, of_decide_eq_true rfl⟩ cert82 cert83
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked81 : Certificate.checkMask projection candidates clauses 2853232871020940655186722034466564178413807570254341147234335788908845663403376640 77371252457588066994880512 cert81 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2853232871020940655186722034466564178413807570254341147234335788908845663403376640 77371252457588066994880512 2853232871020941076435888708695310970085918304936070422814717391105290680647286784 421249166674228746791672110734681729275657752854654033084238790656 ⟨218, of_decide_eq_true rfl⟩ cert82 cert83 (by decide +kernel) checked82 checked83
/-- The coverage subtree at node 79; `checked79` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert79 : Certificate 306 1228 1807 := .split ⟨219, of_decide_eq_true rfl⟩ cert80 cert81
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked79 : Certificate.checkMask projection candidates clauses 2853232871020939812688388686009070595069586100890882596073572584515955628915556352 77371252457588066994880512 cert79 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2853232871020939812688388686009070595069586100890882596073572584515955628915556352 77371252457588066994880512 2853232871020940655186722034466564178413807570254341147234335788908845663403376640 842498333348457493583344221469363458551238134456850478101482700800 ⟨219, of_decide_eq_true rfl⟩ cert80 cert81 (by decide +kernel) checked80 checked81
/-- The coverage subtree at node 77; `checked77` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert77 : Certificate 306 1228 1807 := .split ⟨48, of_decide_eq_true rfl⟩ cert78 cert79
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked77 : Certificate.checkMask projection candidates clauses 2853232871020939812688388686009070595069586100890882596073572584515674153938845696 77371252457588066994880512 cert77 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2853232871020939812688388686009070595069586100890882596073572584515674153938845696 77371252457588066994880512 2853232871020939812688388686009070595069586100890882596073572584515955628915556352 77371252457869541971591168 ⟨48, of_decide_eq_true rfl⟩ cert78 cert79 (by decide +kernel) checked78 checked79
/-- The coverage subtree at node 75; `checked75` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert75 : Certificate 306 1228 1807 := .split ⟨113, of_decide_eq_true rfl⟩ cert76 cert77
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked75 : Certificate.checkMask projection candidates clauses 2853232871020939812688388686009070595069586100880498002356502929258613161280405504 77371252457588066994880512 cert75 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2853232871020939812688388686009070595069586100880498002356502929258613161280405504 77371252457588066994880512 2853232871020939812688388686009070595069586100890882596073572584515674153938845696 10384593794440907714649059653320704 ⟨113, of_decide_eq_true rfl⟩ cert76 cert77 (by decide +kernel) checked76 checked77
/-- The coverage subtree at node 73; `checked73` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert73 : Certificate 306 1228 1807 := .split ⟨212, of_decide_eq_true rfl⟩ cert74 cert75
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked73 : Certificate.checkMask projection candidates clauses 2853232871020939806106370456724246426449709370651095982425559466724293707885969408 77371252457588066994880512 cert73 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2853232871020939806106370456724246426449709370651095982425559466724293707885969408 77371252457588066994880512 2853232871020939812688388686009070595069586100880498002356502929258613161280405504 6582018229284824168619876730229402020008314714991907520389316608 ⟨212, of_decide_eq_true rfl⟩ cert74 cert75 (by decide +kernel) checked74 checked75
/-- The coverage subtree at node 71; `checked71` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert71 : Certificate 306 1228 1807 := .split ⟨114, of_decide_eq_true rfl⟩ cert72 cert73
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked71 : Certificate.checkMask projection candidates clauses 2853232871020939806106370456724246426449709370630326794991420156210171722569089024 77371252457588066994880512 cert71 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2853232871020939806106370456724246426449709370630326794991420156210171722569089024 77371252457588066994880512 2853232871020939806106370456724246426449709370651095982425559466724293707885969408 20769187511510562971710052311760896 ⟨114, of_decide_eq_true rfl⟩ cert72 cert73 (by decide +kernel) checked72 checked73
/-- The coverage subtree at node 69; `checked69` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert69 : Certificate 306 1228 1807 := .split ⟨75, of_decide_eq_true rfl⟩ cert70 cert71
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked69 : Certificate.checkMask projection candidates clauses 2853232871020939806106370456724246426449709370630326794991382377278308765407379456 77371252457588066994880512 cert69 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2853232871020939806106370456724246426449709370630326794991382377278308765407379456 77371252457588066994880512 2853232871020939806106370456724246426449709370630326794991420156210171722569089024 77409031389451024156590080 ⟨75, of_decide_eq_true rfl⟩ cert70 cert71 (by decide +kernel) checked70 checked71
/-- The coverage subtree at node 67; `checked67` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert67 : Certificate 306 1228 1807 := .split ⟨236, of_decide_eq_true rfl⟩ cert68 cert69
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked67 : Certificate.checkMask projection candidates clauses 2853232870910511864557721436125290332653276963391109051436656192395708377826590720 77371252457588066994880512 cert67 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2853232870910511864557721436125290332653276963391109051436656192395708377826590720 77371252457588066994880512 2853232871020939806106370456724246426449709370630326794991382377278308765407379456 110427941548649020598956093796432407239217743632097437340188454575669248 ⟨236, of_decide_eq_true rfl⟩ cert68 cert69 (by decide +kernel) checked68 checked69
/-- The coverage subtree at node 65; `checked65` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert65 : Certificate 306 1228 1807 := .split ⟨109, of_decide_eq_true rfl⟩ cert66 cert67
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked65 : Certificate.checkMask projection candidates clauses 2853232870910511864557721436125290332653276963390460014329339338942142065785438208 77371252457588066994880512 cert65 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2853232870910511864557721436125290332653276963390460014329339338942142065785438208 77371252457588066994880512 2853232870910511864557721436125290332653276963391109051436656192395708377826590720 649037184688105911154379036033024 ⟨109, of_decide_eq_true rfl⟩ cert66 cert67 (by decide +kernel) checked66 checked67
/-- The coverage subtree at node 63; `checked63` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert63 : Certificate 306 1228 1807 := .split ⟨256, of_decide_eq_true rfl⟩ cert64 cert65
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked63 : Certificate.checkMask projection candidates clauses 2853117078821274548362297865140281644745423693405794373765299881358134152655798272 77371252457588066994880512 cert63 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2853117078821274548362297865140281644745423693405794373765299881358134152655798272 77371252457588066994880512 2853232870910511864557721436125290332653276963390460014329339338942142065785438208 115792089237316195423570985008687907853269984665640641410710041595980124520448 ⟨256, of_decide_eq_true rfl⟩ cert64 cert65 (by decide +kernel) checked64 checked65
/-- The coverage subtree at node 61; `checked61` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert61 : Certificate 306 1228 1807 := .split ⟨110, of_decide_eq_true rfl⟩ cert62 cert63
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked61 : Certificate.checkMask projection candidates clauses 2853117078821274548362297865140281644745423693404496299550666174451001528573493248 77371252457588066994880512 cert61 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2853117078821274548362297865140281644745423693404496299550666174451001528573493248 77371252457588066994880512 2853117078821274548362297865140281644745423693405794373765299881358134152655798272 1298074292004959364720691077185536 ⟨110, of_decide_eq_true rfl⟩ cert62 cert63 (by decide +kernel) checked62 checked63
/-- The coverage subtree at node 59; `checked59` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert59 : Certificate 306 1228 1807 := .split ⟨208, of_decide_eq_true rfl⟩ cert60 cert61
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked59 : Certificate.checkMask projection candidates clauses 2853117078821274547950921725809980134206681397765158673304982208042606562736340992 77371252457588066994880512 cert59 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2853117078821274547950921725809980134206681397765158673304982208042606562736340992 77371252457588066994880512 2853117078821274548362297865140281644745423693404496299550666174451001528573493248 411376139330301510538742295639337626323055218865983032832032768 ⟨208, of_decide_eq_true rfl⟩ cert60 cert61 (by decide +kernel) checked60 checked61
/-- The coverage subtree at node 57; `checked57` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert57 : Certificate 306 1228 1807 := .split ⟨39, of_decide_eq_true rfl⟩ cert58 cert59
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked57 : Certificate.checkMask projection candidates clauses 2853117078821274547950921725809980134206681397765158673304982208042606012980527104 77371252457588066994880512 cert57 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2853117078821274547950921725809980134206681397765158673304982208042606012980527104 77371252457588066994880512 2853117078821274547950921725809980134206681397765158673304982208042606562736340992 77371252457588616750694400 ⟨39, of_decide_eq_true rfl⟩ cert58 cert59 (by decide +kernel) checked58 checked59
/-- The coverage subtree at node 55; `checked55` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert55 : Certificate 306 1228 1807 := .split ⟨40, of_decide_eq_true rfl⟩ cert56 cert57
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked55 : Certificate.checkMask projection candidates clauses 2853117078821274547950921725809980134206681397765158673304982208042604913468899328 77371252457588066994880512 cert55 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2853117078821274547950921725809980134206681397765158673304982208042604913468899328 77371252457588066994880512 2853117078821274547950921725809980134206681397765158673304982208042606012980527104 77371252457589166506508288 ⟨40, of_decide_eq_true rfl⟩ cert56 cert57 (by decide +kernel) checked56 checked57
/-- The coverage subtree at node 53; `checked53` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert53 : Certificate 306 1228 1807 := .split ⟨127, of_decide_eq_true rfl⟩ cert54 cert55
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked53 : Certificate.checkMask projection candidates clauses 2853117078821274547950921725809980134206681227623975212835750476355301197584793600 77371252457588066994880512 cert53 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2853117078821274547950921725809980134206681227623975212835750476355301197584793600 77371252457588066994880512 2853117078821274547950921725809980134206681397765158673304982208042604913468899328 170141183460546602984144891782878986240 ⟨127, of_decide_eq_true rfl⟩ cert54 cert55 (by decide +kernel) checked54 checked55
/-- The coverage subtree at node 51; `checked51` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert51 : Certificate 306 1228 1807 := .split ⟨186, of_decide_eq_true rfl⟩ cert52 cert53
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked51 : Certificate.checkMask projection candidates clauses 2853117078821274547950921627730265518789794292689765475215962724755997377834254336 77371252457588066994880512 cert51 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2853117078821274547950921627730265518789794292689765475215962724755997377834254336 77371252457588066994880512 2853117078821274547950921725809980134206681227623975212835750476355301197584793600 98079714615416886934934209737697159004056891886745419776 ⟨186, of_decide_eq_true rfl⟩ cert52 cert53 (by decide +kernel) checked52 checked53
/-- The coverage subtree at node 49; `checked49` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert49 : Certificate 306 1228 1807 := .split ⟨46, of_decide_eq_true rfl⟩ cert50 cert51
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked49 : Certificate.checkMask projection candidates clauses 2853117078821274547950921627730265518789794292689765475215962724755927009090076672 77371252457588066994880512 cert49 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2853117078821274547950921627730265518789794292689765475215962724755927009090076672 77371252457588066994880512 2853117078821274547950921627730265518789794292689765475215962724755997377834254336 77371252457658435739058176 ⟨46, of_decide_eq_true rfl⟩ cert50 cert51 (by decide +kernel) checked50 checked51
/-- The coverage subtree at node 47; `checked47` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert47 : Certificate 306 1228 1807 := .split ⟨187, of_decide_eq_true rfl⟩ cert48 cert49
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked47 : Certificate.checkMask projection candidates clauses 2853117078821274547950921431570836287956020422821345999976387221557319369588998144 77371252457588066994880512 cert47 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2853117078821274547950921431570836287956020422821345999976387221557319369588998144 77371252457588066994880512 2853117078821274547950921627730265518789794292689765475215962724755927009090076672 196159429230833773869868419475316946755656195706495959040 ⟨187, of_decide_eq_true rfl⟩ cert48 cert49 (by decide +kernel) checked48 checked49
/-- The coverage subtree at node 45; `checked45` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert45 : Certificate 306 1228 1807 := .split ⟨47, of_decide_eq_true rfl⟩ cert46 cert47
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked45 : Certificate.checkMask projection candidates clauses 2853117078821274547950921431570836287956020422821345999976387221557178632100642816 77371252457588066994880512 cert45 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2853117078821274547950921431570836287956020422821345999976387221557178632100642816 77371252457588066994880512 2853117078821274547950921431570836287956020422821345999976387221557319369588998144 77371252457728804483235840 ⟨47, of_decide_eq_true rfl⟩ cert46 cert47 (by decide +kernel) checked46 checked47
/-- The coverage subtree at node 534; `checked534` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert534 : Certificate 306 1228 1807 := (.reject ⟨269, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked534 : Certificate.checkMask projection candidates clauses 2853117078821274547950921431570836287956020422821345999976387221559430431914328064 77371252455336267181195264 cert534 = true := by
  decide +kernel
/-- The coverage subtree at node 44; `checked44` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert44 : Certificate 306 1228 1807 := .split ⟨51, of_decide_eq_true rfl⟩ cert45 cert534
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked44 : Certificate.checkMask projection candidates clauses 2853117078821274547950921431570836287956020422821345999976387221557178632100642816 77371252455336267181195264 cert44 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2853117078821274547950921431570836287956020422821345999976387221557178632100642816 77371252455336267181195264 2853117078821274547950921431570836287956020422821345999976387221559430431914328064 77371252457588066994880512 ⟨51, of_decide_eq_true rfl⟩ cert45 cert534 (by decide +kernel) checked45 checked534
/-- The coverage subtree at node 42; `checked42` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert42 : Certificate 306 1228 1807 := .split ⟨130, of_decide_eq_true rfl⟩ cert43 cert44
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked42 : Certificate.checkMask projection candidates clauses 2853117078821274547950921431570836287956019061691878316222533368058748905027796992 77371252455336267181195264 cert42 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2853117078821274547950921431570836287956019061691878316222533368058748905027796992 77371252455336267181195264 2853117078821274547950921431570836287956020422821345999976387221557178632100642816 1361129467683831225105953765994254041088 ⟨130, of_decide_eq_true rfl⟩ cert43 cert44 (by decide +kernel) checked43 checked44
/-- The coverage subtree at node 40; `checked40` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert40 : Certificate 306 1228 1807 := .split ⟨198, of_decide_eq_true rfl⟩ cert41 cert42
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked40 : Certificate.checkMask projection candidates clauses 2853117078821274547950519697059771540387133571168793025571902817310303206818971648 77371252455336267181195264 cert40 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2853117078821274547950519697059771540387133571168793025571902817310303206818971648 77371252455336267181195264 2853117078821274547950921431570836287956019061691878316222533368058748905027796992 401734511064747568885490523085290728001803203781965390020608 ⟨198, of_decide_eq_true rfl⟩ cert41 cert42 (by decide +kernel) checked41 checked42
/-- The coverage subtree at node 38; `checked38` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert38 : Certificate 306 1228 1807 := .split ⟨262, of_decide_eq_true rfl⟩ cert39 cert40
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked38 : Certificate.checkMask projection candidates clauses 2845706385110086311443411154019215514284524292150192029473377531933796766522015744 77371252455336267181195264 cert38 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2845706385110086311443411154019215514284524292150192029473377531933796766522015744 77371252455336267181195264 2853117078821274547950519697059771540387133571168793025571902817310303206818971648 7410693711188236507108543040556026102609279018600996175896537831842707478151168 ⟨262, of_decide_eq_true rfl⟩ cert39 cert40 (by decide +kernel) checked39 checked40
/-- The coverage subtree at node 36; `checked36` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert36 : Certificate 306 1228 1807 := .split ⟨179, of_decide_eq_true rfl⟩ cert37 cert38
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked36 : Certificate.checkMask projection candidates clauses 2845706385110086311443411153252967743851579862971018515898222940124427205430214656 77371252455336267181195264 cert36 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2845706385110086311443411153252967743851579862971018515898222940124427205430214656 77371252455336267181195264 2845706385110086311443411154019215514284524292150192029473377531933796766522015744 766247770432944429179173513652525844264705828272996352 ⟨179, of_decide_eq_true rfl⟩ cert37 cert38 (by decide +kernel) checked37 checked38
/-- The coverage subtree at node 34; `checked34` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert34 : Certificate 306 1228 1807 := .split ⟨180, of_decide_eq_true rfl⟩ cert35 cert36
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked34 : Certificate.checkMask projection candidates clauses 2845706385110086311443411151720472202985691004612671488747913756505688083246612480 77371252455336267181195264 cert34 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2845706385110086311443411151720472202985691004612671488747913756505688083246612480 77371252455336267181195264 2845706385110086311443411153252967743851579862971018515898222940124427205430214656 1532495540865888858358347027227680436074075389364797440 ⟨180, of_decide_eq_true rfl⟩ cert35 cert36 (by decide +kernel) checked35 checked36
/-- The coverage subtree at node 535; `checked535` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert535 : Certificate 306 1228 1807 := (.reject ⟨486, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked535 : Certificate.checkMask projection candidates clauses 2845706385110086311443411151720472202985691004612671488825285008961024350427807744 0 cert535 = true := by
  decide +kernel
/-- The coverage subtree at node 33; `checked33` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert33 : Certificate 306 1228 1807 := .split ⟨86, of_decide_eq_true rfl⟩ cert34 cert535
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked33 : Certificate.checkMask projection candidates clauses 2845706385110086311443411151720472202985691004612671488747913756505688083246612480 0 cert33 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2845706385110086311443411151720472202985691004612671488747913756505688083246612480 0 2845706385110086311443411151720472202985691004612671488825285008961024350427807744 77371252455336267181195264 ⟨86, of_decide_eq_true rfl⟩ cert34 cert535 (by decide +kernel) checked34 checked535
/-- The coverage subtree at node 31; `checked31` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert31 : Certificate 306 1228 1807 := .split ⟨73, of_decide_eq_true rfl⟩ cert32 cert33
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked31 : Certificate.checkMask projection candidates clauses 2845706385110086311443411151720472202985691004612671488747904311772722343956185088 0 cert31 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2845706385110086311443411151720472202985691004612671488747904311772722343956185088 0 2845706385110086311443411151720472202985691004612671488747913756505688083246612480 9444732965739290427392 ⟨73, of_decide_eq_true rfl⟩ cert32 cert33 (by decide +kernel) checked32 checked33
/-- The coverage subtree at node 29; `checked29` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert29 : Certificate 306 1228 1807 := .split ⟨74, of_decide_eq_true rfl⟩ cert30 cert31
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked29 : Certificate.checkMask projection candidates clauses 2845706385110086311443411151720472202985691004612671488747885422306790865375330304 0 cert29 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2845706385110086311443411151720472202985691004612671488747885422306790865375330304 0 2845706385110086311443411151720472202985691004612671488747904311772722343956185088 18889465931478580854784 ⟨74, of_decide_eq_true rfl⟩ cert30 cert31 (by decide +kernel) checked30 checked31
/-- The coverage subtree at node 27; `checked27` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert27 : Certificate 306 1228 1807 := .split ⟨49, of_decide_eq_true rfl⟩ cert28 cert29
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked27 : Certificate.checkMask projection candidates clauses 2845706385110086311443411151720472202985691004612671488747885422306227915421908992 0 cert27 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2845706385110086311443411151720472202985691004612671488747885422306227915421908992 0 2845706385110086311443411151720472202985691004612671488747885422306790865375330304 562949953421312 ⟨49, of_decide_eq_true rfl⟩ cert28 cert29 (by decide +kernel) checked28 checked29
/-- The coverage subtree at node 25; `checked25` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert25 : Certificate 306 1228 1807 := .split ⟨195, of_decide_eq_true rfl⟩ cert26 cert27
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked25 : Certificate.checkMask projection candidates clauses 2845706385110086311443360934906589109539580318297285827416556603462672203145805824 0 cert25 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2845706385110086311443360934906589109539580318297285827416556603462672203145805824 0 2845706385110086311443411151720472202985691004612671488747885422306227915421908992 50216813883093446110686315385661331328818843555712276103168 ⟨195, of_decide_eq_true rfl⟩ cert26 cert27 (by decide +kernel) checked26 checked27
/-- The coverage subtree at node 23; `checked23` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert23 : Certificate 306 1228 1807 := .split ⟨202, of_decide_eq_true rfl⟩ cert24 cert25
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked23 : Certificate.checkMask projection candidates clauses 2845706385110086311436933182729553148437412469927921177006467791487541031804600320 0 cert23 = true := by
  exact Certificate.checkMask_split projection candidates clauses 2845706385110086311436933182729553148437412469927921177006467791487541031804600320 0 2845706385110086311443360934906589109539580318297285827416556603462672203145805824 6427752177035961102167848369364650410088811975131171341205504 ⟨202, of_decide_eq_true rfl⟩ cert24 cert25 (by decide +kernel) checked24 checked25
/-- The coverage subtree at node 21; `checked21` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert21 : Certificate 306 1228 1807 := .split ⟨269, of_decide_eq_true rfl⟩ cert22 cert23
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked21 : Certificate.checkMask projection candidates clauses 1897137590077992038527039673538381807303424755546993676395231263294716673794244608 0 cert21 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1897137590077992038527039673538381807303424755546993676395231263294716673794244608 0 2845706385110086311436933182729553148437412469927921177006467791487541031804600320 948568795032094272909893509191171341133987714380927500611236528192824358010355712 ⟨269, of_decide_eq_true rfl⟩ cert22 cert23 (by decide +kernel) checked22 checked23
/-- The coverage subtree at node 19; `checked19` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert19 : Certificate 306 1228 1807 := .split ⟨193, of_decide_eq_true rfl⟩ cert20 cert21
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked19 : Certificate.checkMask projection candidates clauses 1897137590077992038527027119334911033941897083968147261062399058583827745725218816 0 cert19 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1897137590077992038527027119334911033941897083968147261062399058583827745725218816 0 1897137590077992038527039673538381807303424755546993676395231263294716673794244608 12554203470773361527671578846415332832204710888928069025792 ⟨193, of_decide_eq_true rfl⟩ cert20 cert21 (by decide +kernel) checked20 checked21
/-- The coverage subtree at node 17; `checked17` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert17 : Certificate 306 1228 1807 := .split ⟨159, of_decide_eq_true rfl⟩ cert18 cert19
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked17 : Certificate.checkMask projection candidates clauses 1897137590077992038527027119334910303191078418516688159219982700442317917758947328 0 cert17 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1897137590077992038527027119334910303191078418516688159219982700442317917758947328 0 1897137590077992038527027119334911033941897083968147261062399058583827745725218816 730750818665451459101842416358141509827966271488 ⟨159, of_decide_eq_true rfl⟩ cert18 cert19 (by decide +kernel) checked18 checked19
/-- The coverage subtree at node 15; `checked15` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert15 : Certificate 306 1228 1807 := .split ⟨154, of_decide_eq_true rfl⟩ cert16 cert17
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked15 : Certificate.checkMask projection candidates clauses 1897137590077992038527027119334910280355115335221330062287407189250395735635001344 0 cert15 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1897137590077992038527027119334910280355115335221330062287407189250395735635001344 0 1897137590077992038527027119334910303191078418516688159219982700442317917758947328 22835963083295358096932575511191922182123945984 ⟨154, of_decide_eq_true rfl⟩ cert16 cert17 (by decide +kernel) checked16 checked17
/-- The coverage subtree at node 13; `checked13` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert13 : Certificate 306 1228 1807 := .split ⟨270, of_decide_eq_true rfl⟩ cert14 cert15
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked13 : Certificate.checkMask projection candidates clauses 13803492707240100952567598087139906459475061064934132864747019614289920 0 cert13 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13803492707240100952567598087139906459475061064934132864747019614289920 0 1897137590077992038527027119334910280355115335221330062287407189250395735635001344 1897137590064188545819787018382342682267975428761855001222473056385648716020711424 ⟨270, of_decide_eq_true rfl⟩ cert14 cert15 (by decide +kernel) checked14 checked15
/-- The coverage subtree at node 11; `checked11` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert11 : Certificate 306 1228 1807 := .split ⟨233, of_decide_eq_true rfl⟩ cert12 cert13
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked11 : Certificate.checkMask projection candidates clauses 13658973377698086362585855554572843120593359754421971166691328 0 cert11 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13658973377698086362585855554572843120593359754421971166691328 0 13803492707240100952567598087139906459475061064934132864747019614289920 13803492693581127574869511724554050904902217944340773110325048447598592 ⟨233, of_decide_eq_true rfl⟩ cert12 cert13 (by decide +kernel) checked12 checked13
/-- The coverage subtree at node 9; `checked9` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert9 : Certificate 306 1228 1807 := .split ⟨203, of_decide_eq_true rfl⟩ cert10 cert11
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked9 : Certificate.checkMask projection candidates clauses 803469023626164158250158815843542300415735804159628484280320 0 cert9 = true := by
  exact Certificate.checkMask_split projection candidates clauses 803469023626164158250158815843542300415735804159628484280320 0 13658973377698086362585855554572843120593359754421971166691328 12855504354071922204335696738729300820177623950262342682411008 ⟨203, of_decide_eq_true rfl⟩ cert10 cert11 (by decide +kernel) checked10 checked11
/-- The coverage subtree at node 7; `checked7` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert7 : Certificate 306 1228 1807 := .split ⟨199, of_decide_eq_true rfl⟩ cert8 cert9
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked7 : Certificate.checkMask projection candidates clauses 1496669020479177769672960999154634307268232066629632 0 cert7 = true := by
  exact Certificate.checkMask_split projection candidates clauses 1496669020479177769672960999154634307268232066629632 0 803469023626164158250158815843542300415735804159628484280320 803469022129495137770981046170581301261101496891396417650688 ⟨199, of_decide_eq_true rfl⟩ cert8 cert9 (by decide +kernel) checked8 checked9
/-- The coverage subtree at node 5; `checked5` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert5 : Certificate 306 1228 1807 := .split ⟨170, of_decide_eq_true rfl⟩ cert6 cert7
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked5 : Certificate.checkMask projection candidates clauses 91343852333181432387730453160495140557142622208 0 cert5 = true := by
  exact Certificate.checkMask_split projection candidates clauses 91343852333181432387730453160495140557142622208 0 1496669020479177769672960999154634307268232066629632 1496577676626844588240573268701473812127674924007424 ⟨170, of_decide_eq_true rfl⟩ cert6 cert7 (by decide +kernel) checked6 checked7
/-- The coverage subtree at node 3; `checked3` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert3 : Certificate 306 1228 1807 := .split ⟨156, of_decide_eq_true rfl⟩ cert4 cert5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked3 : Certificate.checkMask projection candidates clauses 151115727451828646838272 0 cert3 = true := by
  exact Certificate.checkMask_split projection candidates clauses 151115727451828646838272 0 91343852333181432387730453160495140557142622208 91343852333181432387730302044767688728495783936 ⟨156, of_decide_eq_true rfl⟩ cert4 cert5 (by decide +kernel) checked4 checked5
/-- The coverage subtree at node 1; `checked1` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert1 : Certificate 306 1228 1807 := .split ⟨77, of_decide_eq_true rfl⟩ cert2 cert3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked1 : Certificate.checkMask projection candidates clauses 0 0 cert1 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 0 151115727451828646838272 151115727451828646838272 ⟨77, of_decide_eq_true rfl⟩ cert2 cert3 (by decide +kernel) checked2 checked3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem coverage (r : Row 306) (h : ∀ i, Satisfies (clauses i) r) :
    ∃ j, (fun i ↦ r (projection i)) = candidates j :=
  Certificate.coversMask projection candidates clauses cert1 checked1 r h
end TopologyByExample.Slices.CompactConnectedCWComplexes.Candidates
