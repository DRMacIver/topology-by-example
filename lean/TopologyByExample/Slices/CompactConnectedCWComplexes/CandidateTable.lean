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
def projection (i : Fin 19) : Fin 303 := (if i.val < 9 then (if i.val < 4 then (if i.val < 2 then (if i.val < 1 then ⟨53, of_decide_eq_true rfl⟩ else ⟨242, of_decide_eq_true rfl⟩) else (if i.val < 3 then ⟨1, of_decide_eq_true rfl⟩ else ⟨98, of_decide_eq_true rfl⟩)) else (if i.val < 6 then (if i.val < 5 then ⟨271, of_decide_eq_true rfl⟩ else ⟨17, of_decide_eq_true rfl⟩) else (if i.val < 7 then ⟨115, of_decide_eq_true rfl⟩ else (if i.val < 8 then ⟨3, of_decide_eq_true rfl⟩ else ⟨212, of_decide_eq_true rfl⟩)))) else (if i.val < 14 then (if i.val < 11 then (if i.val < 10 then ⟨277, of_decide_eq_true rfl⟩ else ⟨272, of_decide_eq_true rfl⟩) else (if i.val < 12 then ⟨93, of_decide_eq_true rfl⟩ else (if i.val < 13 then ⟨106, of_decide_eq_true rfl⟩ else ⟨262, of_decide_eq_true rfl⟩))) else (if i.val < 16 then (if i.val < 15 then ⟨82, of_decide_eq_true rfl⟩ else ⟨133, of_decide_eq_true rfl⟩) else (if i.val < 17 then ⟨4, of_decide_eq_true rfl⟩ else (if i.val < 18 then ⟨104, of_decide_eq_true rfl⟩ else ⟨132, of_decide_eq_true rfl⟩)))))
end
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The clauses of the encoded Boolean theory, indexed in certificate order. -/
@[expose]
noncomputable def clauses (i : Fin 1652) : List (Literal 303) := (if i.val < 826 then (if i.val < 413 then (if i.val < 206 then (if i.val < 103 then (if i.val < 51 then (if i.val < 25 then (if i.val < 12 then (if i.val < 6 then (if i.val < 3 then (if i.val < 1 then [(⟨0, of_decide_eq_true rfl⟩, false), (⟨249, of_decide_eq_true rfl⟩, true)] else (if i.val < 2 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨3, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)])) else (if i.val < 4 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)] else (if i.val < 5 then [(⟨3, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)] else [(⟨3, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 9 then (if i.val < 7 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else (if i.val < 8 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)])) else (if i.val < 10 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else (if i.val < 11 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else [(⟨4, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 18 then (if i.val < 15 then (if i.val < 13 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, true)] else (if i.val < 14 then [(⟨5, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] else [(⟨6, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)])) else (if i.val < 16 then [(⟨6, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, true)] else (if i.val < 17 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else [(⟨7, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 21 then (if i.val < 19 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else (if i.val < 20 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)] else [(⟨7, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, true)])) else (if i.val < 23 then (if i.val < 22 then [(⟨7, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)] else [(⟨7, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)]) else (if i.val < 24 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨264, of_decide_eq_true rfl⟩, true)] else [(⟨7, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 38 then (if i.val < 31 then (if i.val < 28 then (if i.val < 26 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else (if i.val < 27 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)])) else (if i.val < 29 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else (if i.val < 30 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 34 then (if i.val < 32 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)] else (if i.val < 33 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, true)])) else (if i.val < 36 then (if i.val < 35 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, true), (⟨94, of_decide_eq_true rfl⟩, true)] else [(⟨8, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)]) else (if i.val < 37 then [(⟨9, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)] else [(⟨10, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 44 then (if i.val < 41 then (if i.val < 39 then [(⟨11, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)] else (if i.val < 40 then [(⟨12, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)])) else (if i.val < 42 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)] else (if i.val < 43 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 47 then (if i.val < 45 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else (if i.val < 46 then [(⟨14, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 49 then (if i.val < 48 then [(⟨15, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)] else [(⟨15, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)]) else (if i.val < 50 then [(⟨15, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else [(⟨15, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 77 then (if i.val < 64 then (if i.val < 57 then (if i.val < 54 then (if i.val < 52 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else (if i.val < 53 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨16, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)])) else (if i.val < 55 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)] else (if i.val < 56 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] else [(⟨16, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 60 then (if i.val < 58 then [(⟨16, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 59 then [(⟨18, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)] else [(⟨19, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, false)])) else (if i.val < 62 then (if i.val < 61 then [(⟨30, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else [(⟨20, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)]) else (if i.val < 63 then [(⟨20, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨21, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 70 then (if i.val < 67 then (if i.val < 65 then [(⟨266, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)] else (if i.val < 66 then [(⟨21, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)] else [(⟨21, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, true), (⟨262, of_decide_eq_true rfl⟩, true)])) else (if i.val < 68 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else (if i.val < 69 then [(⟨22, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 73 then (if i.val < 71 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)] else (if i.val < 72 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 75 then (if i.val < 74 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true), (⟨219, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)]) else (if i.val < 76 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true), (⟨219, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨47, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 90 then (if i.val < 83 then (if i.val < 80 then (if i.val < 78 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 79 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)])) else (if i.val < 81 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true)] else (if i.val < 82 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨24, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 86 then (if i.val < 84 then [(⟨24, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)] else (if i.val < 85 then [(⟨25, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)] else [(⟨25, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)])) else (if i.val < 88 then (if i.val < 87 then [(⟨26, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else [(⟨26, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, true)]) else (if i.val < 89 then [(⟨26, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else [(⟨26, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 96 then (if i.val < 93 then (if i.val < 91 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else (if i.val < 92 then [(⟨28, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false)] else [(⟨29, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, true)])) else (if i.val < 94 then [(⟨30, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else (if i.val < 95 then [(⟨30, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)] else [(⟨30, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true), (⟨31, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 99 then (if i.val < 97 then [(⟨31, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else (if i.val < 98 then [(⟨31, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨31, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false)])) else (if i.val < 101 then (if i.val < 100 then [(⟨33, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨33, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)]) else (if i.val < 102 then [(⟨58, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else [(⟨34, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 154 then (if i.val < 128 then (if i.val < 115 then (if i.val < 109 then (if i.val < 106 then (if i.val < 104 then [(⟨34, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] else (if i.val < 105 then [(⟨34, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else [(⟨34, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)])) else (if i.val < 107 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)] else (if i.val < 108 then [(⟨35, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, true)] else [(⟨36, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 112 then (if i.val < 110 then [(⟨37, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)] else (if i.val < 111 then [(⟨39, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] else [(⟨40, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)])) else (if i.val < 113 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)] else (if i.val < 114 then [(⟨40, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 121 then (if i.val < 118 then (if i.val < 116 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, true)] else (if i.val < 117 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)])) else (if i.val < 119 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)] else (if i.val < 120 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 124 then (if i.val < 122 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else (if i.val < 123 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)])) else (if i.val < 126 then (if i.val < 125 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)]) else (if i.val < 127 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨186, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 141 then (if i.val < 134 then (if i.val < 131 then (if i.val < 129 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, true)] else (if i.val < 130 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, true)])) else (if i.val < 132 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] else (if i.val < 133 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 137 then (if i.val < 135 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, false), (⟨44, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)] else (if i.val < 136 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)])) else (if i.val < 139 then (if i.val < 138 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)]) else (if i.val < 140 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] else [(⟨41, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 147 then (if i.val < 144 then (if i.val < 142 then [(⟨41, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else (if i.val < 143 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)])) else (if i.val < 145 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨244, of_decide_eq_true rfl⟩, true)] else (if i.val < 146 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 150 then (if i.val < 148 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else (if i.val < 149 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, true), (⟨296, of_decide_eq_true rfl⟩, true)])) else (if i.val < 152 then (if i.val < 151 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)]) else (if i.val < 153 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 180 then (if i.val < 167 then (if i.val < 160 then (if i.val < 157 then (if i.val < 155 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else (if i.val < 156 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)])) else (if i.val < 158 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 159 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 163 then (if i.val < 161 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else (if i.val < 162 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)])) else (if i.val < 165 then (if i.val < 164 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)]) else (if i.val < 166 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 173 then (if i.val < 170 then (if i.val < 168 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)] else (if i.val < 169 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)])) else (if i.val < 171 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)] else (if i.val < 172 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨58, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 176 then (if i.val < 174 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)] else (if i.val < 175 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨217, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨44, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])) else (if i.val < 178 then (if i.val < 177 then [(⟨44, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)] else [(⟨44, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)]) else (if i.val < 179 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 193 then (if i.val < 186 then (if i.val < 183 then (if i.val < 181 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)] else (if i.val < 182 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)])) else (if i.val < 184 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)] else (if i.val < 185 then [(⟨47, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] else [(⟨46, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 189 then (if i.val < 187 then [(⟨46, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else (if i.val < 188 then [(⟨47, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)] else [(⟨47, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)])) else (if i.val < 191 then (if i.val < 190 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, true)]) else (if i.val < 192 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 199 then (if i.val < 196 then (if i.val < 194 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else (if i.val < 195 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)])) else (if i.val < 197 then [(⟨47, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)] else (if i.val < 198 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 202 then (if i.val < 200 then [(⟨200, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)] else (if i.val < 201 then [(⟨229, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)] else [(⟨216, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, true)])) else (if i.val < 204 then (if i.val < 203 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)]) else (if i.val < 205 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 309 then (if i.val < 257 then (if i.val < 231 then (if i.val < 218 then (if i.val < 212 then (if i.val < 209 then (if i.val < 207 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)] else (if i.val < 208 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)])) else (if i.val < 210 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true)] else (if i.val < 211 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 215 then (if i.val < 213 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)] else (if i.val < 214 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)])) else (if i.val < 216 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)] else (if i.val < 217 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 224 then (if i.val < 221 then (if i.val < 219 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else (if i.val < 220 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)])) else (if i.val < 222 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)] else (if i.val < 223 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 227 then (if i.val < 225 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)] else (if i.val < 226 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)])) else (if i.val < 229 then (if i.val < 228 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)]) else (if i.val < 230 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 244 then (if i.val < 237 then (if i.val < 234 then (if i.val < 232 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, true), (⟨262, of_decide_eq_true rfl⟩, true)] else (if i.val < 233 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)])) else (if i.val < 235 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else (if i.val < 236 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false)] else [(⟨51, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 240 then (if i.val < 238 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false)] else (if i.val < 239 then [(⟨51, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, false)] else [(⟨52, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])) else (if i.val < 242 then (if i.val < 241 then [(⟨52, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨52, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)]) else (if i.val < 243 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true)] else [(⟨53, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 250 then (if i.val < 247 then (if i.val < 245 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)] else (if i.val < 246 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, true)] else [(⟨53, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true)])) else (if i.val < 248 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨289, of_decide_eq_true rfl⟩, true)] else (if i.val < 249 then [(⟨53, of_decide_eq_true rfl⟩, false), (⟨294, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 253 then (if i.val < 251 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else (if i.val < 252 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)])) else (if i.val < 255 then (if i.val < 254 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨202, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)]) else (if i.val < 256 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else [(⟨55, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 283 then (if i.val < 270 then (if i.val < 263 then (if i.val < 260 then (if i.val < 258 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else (if i.val < 259 then [(⟨55, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨56, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)])) else (if i.val < 261 then [(⟨56, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, true)] else (if i.val < 262 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 266 then (if i.val < 264 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)] else (if i.val < 265 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)])) else (if i.val < 268 then (if i.val < 267 then [(⟨57, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨57, of_decide_eq_true rfl⟩, false), (⟨292, of_decide_eq_true rfl⟩, true)]) else (if i.val < 269 then [(⟨57, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 276 then (if i.val < 273 then (if i.val < 271 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else (if i.val < 272 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)])) else (if i.val < 274 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else (if i.val < 275 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨291, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 279 then (if i.val < 277 then [(⟨60, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] else (if i.val < 278 then [(⟨60, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨61, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)])) else (if i.val < 281 then (if i.val < 280 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)]) else (if i.val < 282 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 296 then (if i.val < 289 then (if i.val < 286 then (if i.val < 284 then [(⟨62, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 285 then [(⟨62, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨62, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)])) else (if i.val < 287 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true)] else (if i.val < 288 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 292 then (if i.val < 290 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else (if i.val < 291 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)])) else (if i.val < 294 then (if i.val < 293 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)]) else (if i.val < 295 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨175, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 302 then (if i.val < 299 then (if i.val < 297 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] else (if i.val < 298 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true), (⟨72, of_decide_eq_true rfl⟩, true)])) else (if i.val < 300 then [(⟨63, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else (if i.val < 301 then [(⟨63, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 305 then (if i.val < 303 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else (if i.val < 304 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else [(⟨64, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)])) else (if i.val < 307 then (if i.val < 306 then [(⟨64, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true), (⟨58, of_decide_eq_true rfl⟩, false)]) else (if i.val < 308 then [(⟨66, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)] else [(⟨66, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 361 then (if i.val < 335 then (if i.val < 322 then (if i.val < 315 then (if i.val < 312 then (if i.val < 310 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else (if i.val < 311 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] else [(⟨67, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)])) else (if i.val < 313 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else (if i.val < 314 then [(⟨68, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨68, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 318 then (if i.val < 316 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else (if i.val < 317 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, true)])) else (if i.val < 320 then (if i.val < 319 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)]) else (if i.val < 321 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)] else [(⟨70, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 328 then (if i.val < 325 then (if i.val < 323 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else (if i.val < 324 then [(⟨70, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])) else (if i.val < 326 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else (if i.val < 327 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 331 then (if i.val < 329 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else (if i.val < 330 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)])) else (if i.val < 333 then (if i.val < 332 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)]) else (if i.val < 334 then [(⟨71, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 348 then (if i.val < 341 then (if i.val < 338 then (if i.val < 336 then [(⟨72, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else (if i.val < 337 then [(⟨72, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false)] else [(⟨74, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)])) else (if i.val < 339 then [(⟨74, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else (if i.val < 340 then [(⟨76, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 344 then (if i.val < 342 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else (if i.val < 343 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true), (⟨93, of_decide_eq_true rfl⟩, true)])) else (if i.val < 346 then (if i.val < 345 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true), (⟨242, of_decide_eq_true rfl⟩, false)]) else (if i.val < 347 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 354 then (if i.val < 351 then (if i.val < 349 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨262, of_decide_eq_true rfl⟩, true), (⟨106, of_decide_eq_true rfl⟩, false)] else (if i.val < 350 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true), (⟨53, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)])) else (if i.val < 352 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else (if i.val < 353 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 357 then (if i.val < 355 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)] else (if i.val < 356 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)])) else (if i.val < 359 then (if i.val < 358 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)]) else (if i.val < 360 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true), (⟨217, of_decide_eq_true rfl⟩, false)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 387 then (if i.val < 374 then (if i.val < 367 then (if i.val < 364 then (if i.val < 362 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)] else (if i.val < 363 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨106, of_decide_eq_true rfl⟩, false)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)])) else (if i.val < 365 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, true)] else (if i.val < 366 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 370 then (if i.val < 368 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else (if i.val < 369 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true), (⟨101, of_decide_eq_true rfl⟩, true)])) else (if i.val < 372 then (if i.val < 371 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true), (⟨271, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true), (⟨242, of_decide_eq_true rfl⟩, true)]) else (if i.val < 373 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true), (⟨277, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true), (⟨242, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 380 then (if i.val < 377 then (if i.val < 375 then [(⟨77, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else (if i.val < 376 then [(⟨78, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨78, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)])) else (if i.val < 378 then [(⟨80, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else (if i.val < 379 then [(⟨80, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨226, of_decide_eq_true rfl⟩, true)] else [(⟨81, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 383 then (if i.val < 381 then [(⟨82, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else (if i.val < 382 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨228, of_decide_eq_true rfl⟩, true)])) else (if i.val < 385 then (if i.val < 384 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨31, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)]) else (if i.val < 386 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 400 then (if i.val < 393 then (if i.val < 390 then (if i.val < 388 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 389 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)])) else (if i.val < 391 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else (if i.val < 392 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 396 then (if i.val < 394 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)] else (if i.val < 395 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)])) else (if i.val < 398 then (if i.val < 397 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)]) else (if i.val < 399 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 406 then (if i.val < 403 then (if i.val < 401 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, true)] else (if i.val < 402 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, true)])) else (if i.val < 404 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)] else (if i.val < 405 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 409 then (if i.val < 407 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, true)] else (if i.val < 408 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)])) else (if i.val < 411 then (if i.val < 410 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, true)]) else (if i.val < 412 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)]))))))))) else (if i.val < 619 then (if i.val < 516 then (if i.val < 464 then (if i.val < 438 then (if i.val < 425 then (if i.val < 419 then (if i.val < 416 then (if i.val < 414 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)] else (if i.val < 415 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)])) else (if i.val < 417 then [(⟨83, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 418 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)] else [(⟨120, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 422 then (if i.val < 420 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)] else (if i.val < 421 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)] else [(⟨120, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)])) else (if i.val < 423 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true), (⟨135, of_decide_eq_true rfl⟩, true)] else (if i.val < 424 then [(⟨84, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)] else [(⟨84, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 431 then (if i.val < 428 then (if i.val < 426 then [(⟨84, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true), (⟨8, of_decide_eq_true rfl⟩, true)] else (if i.val < 427 then [(⟨85, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, true)] else [(⟨85, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false)])) else (if i.val < 429 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else (if i.val < 430 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else [(⟨86, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 434 then (if i.val < 432 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else (if i.val < 433 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨86, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)])) else (if i.val < 436 then (if i.val < 435 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true), (⟨124, of_decide_eq_true rfl⟩, true)] else [(⟨86, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true), (⟨51, of_decide_eq_true rfl⟩, true)]) else (if i.val < 437 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else [(⟨86, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 451 then (if i.val < 444 then (if i.val < 441 then (if i.val < 439 then [(⟨86, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)] else (if i.val < 440 then [(⟨87, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else [(⟨87, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)])) else (if i.val < 442 then [(⟨88, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else (if i.val < 443 then [(⟨88, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else [(⟨89, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true), (⟨58, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 447 then (if i.val < 445 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, true)] else (if i.val < 446 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨89, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true), (⟨153, of_decide_eq_true rfl⟩, true)])) else (if i.val < 449 then (if i.val < 448 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true), (⟨154, of_decide_eq_true rfl⟩, true)] else [(⟨89, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true), (⟨43, of_decide_eq_true rfl⟩, false)]) else (if i.val < 450 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨89, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 457 then (if i.val < 454 then (if i.val < 452 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)] else (if i.val < 453 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else [(⟨89, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)])) else (if i.val < 455 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true), (⟨217, of_decide_eq_true rfl⟩, false)] else (if i.val < 456 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else [(⟨89, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 460 then (if i.val < 458 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)] else (if i.val < 459 then [(⟨89, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else [(⟨90, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)])) else (if i.val < 462 then (if i.val < 461 then [(⟨90, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)] else [(⟨91, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)]) else (if i.val < 463 then [(⟨91, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, true)] else [(⟨92, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 490 then (if i.val < 477 then (if i.val < 470 then (if i.val < 467 then (if i.val < 465 then [(⟨92, of_decide_eq_true rfl⟩, false), (⟨283, of_decide_eq_true rfl⟩, true)] else (if i.val < 466 then [(⟨94, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨94, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)])) else (if i.val < 468 then [(⟨94, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else (if i.val < 469 then [(⟨94, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else [(⟨94, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 473 then (if i.val < 471 then [(⟨94, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, true)] else (if i.val < 472 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true), (⟨51, of_decide_eq_true rfl⟩, true)] else [(⟨95, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false)])) else (if i.val < 475 then (if i.val < 474 then [(⟨95, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨96, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)]) else (if i.val < 476 then [(⟨97, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨98, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 483 then (if i.val < 480 then (if i.val < 478 then [(⟨99, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 479 then [(⟨99, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] else [(⟨99, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)])) else (if i.val < 481 then [(⟨99, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 482 then [(⟨99, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 486 then (if i.val < 484 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else (if i.val < 485 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)])) else (if i.val < 488 then (if i.val < 487 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)]) else (if i.val < 489 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 503 then (if i.val < 496 then (if i.val < 493 then (if i.val < 491 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else (if i.val < 492 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, true)])) else (if i.val < 494 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, true)] else (if i.val < 495 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 499 then (if i.val < 497 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else (if i.val < 498 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 501 then (if i.val < 500 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)]) else (if i.val < 502 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 509 then (if i.val < 506 then (if i.val < 504 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)] else (if i.val < 505 then [(⟨100, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)])) else (if i.val < 507 then [(⟨103, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, true)] else (if i.val < 508 then [(⟨103, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, true)] else [(⟨103, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 512 then (if i.val < 510 then [(⟨103, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 511 then [(⟨104, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨105, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)])) else (if i.val < 514 then (if i.val < 513 then [(⟨105, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else [(⟨105, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, true)]) else (if i.val < 515 then [(⟨105, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)] else [(⟨105, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 567 then (if i.val < 541 then (if i.val < 528 then (if i.val < 522 then (if i.val < 519 then (if i.val < 517 then [(⟨105, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else (if i.val < 518 then [(⟨105, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, true)] else [(⟨105, of_decide_eq_true rfl⟩, false), (⟨290, of_decide_eq_true rfl⟩, true)])) else (if i.val < 520 then [(⟨105, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)] else (if i.val < 521 then [(⟨105, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else [(⟨105, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 525 then (if i.val < 523 then [(⟨266, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else (if i.val < 524 then [(⟨105, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, true)] else [(⟨105, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)])) else (if i.val < 526 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else (if i.val < 527 then [(⟨105, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)] else [(⟨106, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 534 then (if i.val < 531 then (if i.val < 529 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else (if i.val < 530 then [(⟨106, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)] else [(⟨107, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)])) else (if i.val < 532 then [(⟨107, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] else (if i.val < 533 then [(⟨108, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)] else [(⟨108, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 537 then (if i.val < 535 then [(⟨109, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else (if i.val < 536 then [(⟨109, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)] else [(⟨109, of_decide_eq_true rfl⟩, false), (⟨253, of_decide_eq_true rfl⟩, true)])) else (if i.val < 539 then (if i.val < 538 then [(⟨109, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)] else [(⟨110, of_decide_eq_true rfl⟩, false), (⟨286, of_decide_eq_true rfl⟩, true)]) else (if i.val < 540 then [(⟨111, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨112, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 554 then (if i.val < 547 then (if i.val < 544 then (if i.val < 542 then [(⟨113, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else (if i.val < 543 then [(⟨113, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)] else [(⟨113, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)])) else (if i.val < 545 then [(⟨113, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)] else (if i.val < 546 then [(⟨113, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨114, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 550 then (if i.val < 548 then [(⟨4, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true)] else (if i.val < 549 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨117, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, true)])) else (if i.val < 552 then (if i.val < 551 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)] else [(⟨117, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)]) else (if i.val < 553 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, true)] else [(⟨117, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true), (⟨252, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 560 then (if i.val < 557 then (if i.val < 555 then [(⟨117, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, true)] else (if i.val < 556 then [(⟨119, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, true)] else [(⟨119, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)])) else (if i.val < 558 then [(⟨120, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else (if i.val < 559 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else [(⟨121, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 563 then (if i.val < 561 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else (if i.val < 562 then [(⟨121, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)] else [(⟨122, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)])) else (if i.val < 565 then (if i.val < 564 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else [(⟨122, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)]) else (if i.val < 566 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)] else [(⟨122, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 593 then (if i.val < 580 then (if i.val < 573 then (if i.val < 570 then (if i.val < 568 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, true)] else (if i.val < 569 then [(⟨122, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else [(⟨123, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false)])) else (if i.val < 571 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] else (if i.val < 572 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨125, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 576 then (if i.val < 574 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else (if i.val < 575 then [(⟨126, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨127, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)])) else (if i.val < 578 then (if i.val < 577 then [(⟨127, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨127, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)]) else (if i.val < 579 then [(⟨127, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else [(⟨127, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 586 then (if i.val < 583 then (if i.val < 581 then [(⟨127, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)] else (if i.val < 582 then [(⟨127, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false)] else [(⟨127, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)])) else (if i.val < 584 then [(⟨127, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true), (⟨252, of_decide_eq_true rfl⟩, true)] else (if i.val < 585 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 589 then (if i.val < 587 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)] else (if i.val < 588 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨128, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)])) else (if i.val < 591 then (if i.val < 590 then [(⟨128, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)]) else (if i.val < 592 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, true)] else [(⟨129, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 606 then (if i.val < 599 then (if i.val < 596 then (if i.val < 594 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else (if i.val < 595 then [(⟨129, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨130, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)])) else (if i.val < 597 then [(⟨131, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)] else (if i.val < 598 then [(⟨131, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] else [(⟨131, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 602 then (if i.val < 600 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, true)] else (if i.val < 601 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true), (⟨154, of_decide_eq_true rfl⟩, true)] else [(⟨133, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)])) else (if i.val < 604 then (if i.val < 603 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨133, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, true)]) else (if i.val < 605 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else [(⟨133, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 612 then (if i.val < 609 then (if i.val < 607 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else (if i.val < 608 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)] else [(⟨133, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, true), (⟨185, of_decide_eq_true rfl⟩, true)])) else (if i.val < 610 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else (if i.val < 611 then [(⟨133, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨133, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 615 then (if i.val < 613 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, false)] else (if i.val < 614 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true)])) else (if i.val < 617 then (if i.val < 616 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, true)]) else (if i.val < 618 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 722 then (if i.val < 670 then (if i.val < 644 then (if i.val < 631 then (if i.val < 625 then (if i.val < 622 then (if i.val < 620 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else (if i.val < 621 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)])) else (if i.val < 623 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)] else (if i.val < 624 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨121, of_decide_eq_true rfl⟩, true), (⟨116, of_decide_eq_true rfl⟩, false), (⟨205, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 628 then (if i.val < 626 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else (if i.val < 627 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)])) else (if i.val < 629 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 630 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 637 then (if i.val < 634 then (if i.val < 632 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] else (if i.val < 633 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])) else (if i.val < 635 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else (if i.val < 636 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 640 then (if i.val < 638 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, true)] else (if i.val < 639 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)])) else (if i.val < 642 then (if i.val < 641 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)]) else (if i.val < 643 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 657 then (if i.val < 650 then (if i.val < 647 then (if i.val < 645 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else (if i.val < 646 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)])) else (if i.val < 648 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else (if i.val < 649 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)] else [(⟨135, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true), (⟨116, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 653 then (if i.val < 651 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)] else (if i.val < 652 then [(⟨135, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else [(⟨100, of_decide_eq_true rfl⟩, true), (⟨18, of_decide_eq_true rfl⟩, true)])) else (if i.val < 655 then (if i.val < 654 then [(⟨123, of_decide_eq_true rfl⟩, false), (⟨221, of_decide_eq_true rfl⟩, true)] else [(⟨229, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false)]) else (if i.val < 656 then [(⟨229, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false)] else [(⟨137, of_decide_eq_true rfl⟩, false), (⟨136, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 663 then (if i.val < 660 then (if i.val < 658 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, true)] else (if i.val < 659 then [(⟨138, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)] else [(⟨138, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)])) else (if i.val < 661 then [(⟨139, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else (if i.val < 662 then [(⟨139, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)] else [(⟨139, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 666 then (if i.val < 664 then [(⟨140, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)] else (if i.val < 665 then [(⟨141, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)] else [(⟨141, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)])) else (if i.val < 668 then (if i.val < 667 then [(⟨142, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨142, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)]) else (if i.val < 669 then [(⟨142, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)] else [(⟨142, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 696 then (if i.val < 683 then (if i.val < 676 then (if i.val < 673 then (if i.val < 671 then [(⟨143, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] else (if i.val < 672 then [(⟨144, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, true)] else [(⟨144, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)])) else (if i.val < 674 then [(⟨145, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)] else (if i.val < 675 then [(⟨146, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else [(⟨146, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 679 then (if i.val < 677 then [(⟨146, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)] else (if i.val < 678 then [(⟨146, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, true)] else [(⟨146, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)])) else (if i.val < 681 then (if i.val < 680 then [(⟨146, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, true)] else [(⟨148, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, true)]) else (if i.val < 682 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨299, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨58, of_decide_eq_true rfl⟩, true)] else [(⟨153, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨299, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 689 then (if i.val < 686 then (if i.val < 684 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨299, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨217, of_decide_eq_true rfl⟩, false)] else (if i.val < 685 then [(⟨147, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)] else [(⟨147, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)])) else (if i.val < 687 then [(⟨149, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] else (if i.val < 688 then [(⟨150, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨150, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 692 then (if i.val < 690 then [(⟨150, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, true)] else (if i.val < 691 then [(⟨150, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] else [(⟨150, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, true)])) else (if i.val < 694 then (if i.val < 693 then [(⟨150, of_decide_eq_true rfl⟩, false), (⟨292, of_decide_eq_true rfl⟩, true)] else [(⟨179, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)]) else (if i.val < 695 then [(⟨150, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else [(⟨150, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 709 then (if i.val < 702 then (if i.val < 699 then (if i.val < 697 then [(⟨150, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] else (if i.val < 698 then [(⟨151, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨151, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)])) else (if i.val < 700 then [(⟨151, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else (if i.val < 701 then [(⟨50, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else [(⟨151, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 705 then (if i.val < 703 then [(⟨151, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)] else (if i.val < 704 then [(⟨151, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨151, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)])) else (if i.val < 707 then (if i.val < 706 then [(⟨151, of_decide_eq_true rfl⟩, false), (⟨167, of_decide_eq_true rfl⟩, true)] else [(⟨151, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)]) else (if i.val < 708 then [(⟨151, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else [(⟨151, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 715 then (if i.val < 712 then (if i.val < 710 then [(⟨151, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)] else (if i.val < 711 then [(⟨152, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)] else [(⟨152, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 713 then [(⟨152, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 714 then [(⟨152, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨157, of_decide_eq_true rfl⟩, true)] else [(⟨153, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 718 then (if i.val < 716 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, true)] else (if i.val < 717 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨153, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)])) else (if i.val < 720 then (if i.val < 719 then [(⟨153, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 721 then [(⟨154, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨154, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 774 then (if i.val < 748 then (if i.val < 735 then (if i.val < 728 then (if i.val < 725 then (if i.val < 723 then [(⟨154, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)] else (if i.val < 724 then [(⟨154, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨154, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)])) else (if i.val < 726 then [(⟨154, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)] else (if i.val < 727 then [(⟨154, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, true)] else [(⟨154, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 731 then (if i.val < 729 then [(⟨155, of_decide_eq_true rfl⟩, false), (⟨148, of_decide_eq_true rfl⟩, true)] else (if i.val < 730 then [(⟨155, of_decide_eq_true rfl⟩, false), (⟨171, of_decide_eq_true rfl⟩, true)] else [(⟨155, of_decide_eq_true rfl⟩, false), (⟨294, of_decide_eq_true rfl⟩, true)])) else (if i.val < 733 then (if i.val < 732 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)]) else (if i.val < 734 then [(⟨156, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, false), (⟨167, of_decide_eq_true rfl⟩, true)] else [(⟨156, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 741 then (if i.val < 738 then (if i.val < 736 then [(⟨157, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] else (if i.val < 737 then [(⟨157, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)] else [(⟨158, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, true)])) else (if i.val < 739 then [(⟨159, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, true)] else (if i.val < 740 then [(⟨160, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨160, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 744 then (if i.val < 742 then [(⟨160, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, true)] else (if i.val < 743 then [(⟨160, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, true)] else [(⟨161, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true)])) else (if i.val < 746 then (if i.val < 745 then [(⟨162, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, true)] else [(⟨162, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)]) else (if i.val < 747 then [(⟨163, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨163, of_decide_eq_true rfl⟩, false), (⟨162, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 761 then (if i.val < 754 then (if i.val < 751 then (if i.val < 749 then [(⟨163, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, true)] else (if i.val < 750 then [(⟨164, of_decide_eq_true rfl⟩, false), (⟨158, of_decide_eq_true rfl⟩, true)] else [(⟨164, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨268, of_decide_eq_true rfl⟩, true)])) else (if i.val < 752 then [(⟨165, of_decide_eq_true rfl⟩, false), (⟨159, of_decide_eq_true rfl⟩, true)] else (if i.val < 753 then [(⟨165, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨269, of_decide_eq_true rfl⟩, true)] else [(⟨166, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 757 then (if i.val < 755 then [(⟨167, of_decide_eq_true rfl⟩, false), (⟨162, of_decide_eq_true rfl⟩, true)] else (if i.val < 756 then [(⟨168, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else [(⟨168, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, true)])) else (if i.val < 759 then (if i.val < 758 then [(⟨169, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨169, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)]) else (if i.val < 760 then [(⟨169, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, true)] else [(⟨170, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 767 then (if i.val < 764 then (if i.val < 762 then [(⟨171, of_decide_eq_true rfl⟩, false), (⟨147, of_decide_eq_true rfl⟩, true)] else (if i.val < 763 then [(⟨171, of_decide_eq_true rfl⟩, false), (⟨295, of_decide_eq_true rfl⟩, true)] else [(⟨172, of_decide_eq_true rfl⟩, false), (⟨247, of_decide_eq_true rfl⟩, true)])) else (if i.val < 765 then [(⟨173, of_decide_eq_true rfl⟩, false), (⟨172, of_decide_eq_true rfl⟩, true)] else (if i.val < 766 then [(⟨173, of_decide_eq_true rfl⟩, false), (⟨248, of_decide_eq_true rfl⟩, true)] else [(⟨174, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 770 then (if i.val < 768 then [(⟨174, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, true)] else (if i.val < 769 then [(⟨175, of_decide_eq_true rfl⟩, false), (⟨174, of_decide_eq_true rfl⟩, true)] else [(⟨175, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, true)])) else (if i.val < 772 then (if i.val < 771 then [(⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨176, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)]) else (if i.val < 773 then [(⟨178, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨178, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 800 then (if i.val < 787 then (if i.val < 780 then (if i.val < 777 then (if i.val < 775 then [(⟨178, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, true)] else (if i.val < 776 then [(⟨178, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)] else [(⟨179, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)])) else (if i.val < 778 then [(⟨179, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else (if i.val < 779 then [(⟨179, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else [(⟨179, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 783 then (if i.val < 781 then [(⟨179, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)] else (if i.val < 782 then [(⟨179, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, true)] else [(⟨179, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)])) else (if i.val < 785 then (if i.val < 784 then [(⟨179, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, true)] else [(⟨179, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, true)]) else (if i.val < 786 then [(⟨179, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] else [(⟨179, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 793 then (if i.val < 790 then (if i.val < 788 then [(⟨179, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else (if i.val < 789 then [(⟨179, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨179, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)])) else (if i.val < 791 then [(⟨180, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else (if i.val < 792 then [(⟨180, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)] else [(⟨181, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 796 then (if i.val < 794 then [(⟨181, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, true)] else (if i.val < 795 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)])) else (if i.val < 798 then (if i.val < 797 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨182, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)]) else (if i.val < 799 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else [(⟨182, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 813 then (if i.val < 806 then (if i.val < 803 then (if i.val < 801 then [(⟨182, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else (if i.val < 802 then [(⟨182, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else [(⟨182, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])) else (if i.val < 804 then [(⟨182, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)] else (if i.val < 805 then [(⟨182, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 809 then (if i.val < 807 then [(⟨182, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else (if i.val < 808 then [(⟨182, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, false), (⟨264, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨182, of_decide_eq_true rfl⟩, false), (⟨264, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)])) else (if i.val < 811 then (if i.val < 810 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)]) else (if i.val < 812 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)])))) else (if i.val < 819 then (if i.val < 816 then (if i.val < 814 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)] else (if i.val < 815 then [(⟨275, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, false)] else [(⟨283, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, true), (⟨242, of_decide_eq_true rfl⟩, true)])) else (if i.val < 817 then [(⟨221, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else (if i.val < 818 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 822 then (if i.val < 820 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)] else (if i.val < 821 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, false), (⟨291, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)])) else (if i.val < 824 then (if i.val < 823 then [(⟨183, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)] else [(⟨183, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)]) else (if i.val < 825 then [(⟨183, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true), (⟨85, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)])))))))))) else (if i.val < 1239 then (if i.val < 1032 then (if i.val < 929 then (if i.val < 877 then (if i.val < 851 then (if i.val < 838 then (if i.val < 832 then (if i.val < 829 then (if i.val < 827 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨205, of_decide_eq_true rfl⟩, true)] else (if i.val < 828 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)])) else (if i.val < 830 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] else (if i.val < 831 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 835 then (if i.val < 833 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] else (if i.val < 834 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)])) else (if i.val < 836 then [(⟨184, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, false), (⟨281, of_decide_eq_true rfl⟩, true)] else (if i.val < 837 then [(⟨124, of_decide_eq_true rfl⟩, true), (⟨10, of_decide_eq_true rfl⟩, true)] else [(⟨266, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, true), (⟨232, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 844 then (if i.val < 841 then (if i.val < 839 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true), (⟨151, of_decide_eq_true rfl⟩, true)] else (if i.val < 840 then [(⟨229, of_decide_eq_true rfl⟩, true), (⟨58, of_decide_eq_true rfl⟩, true)] else [(⟨266, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true), (⟨47, of_decide_eq_true rfl⟩, true)])) else (if i.val < 842 then [(⟨266, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true), (⟨100, of_decide_eq_true rfl⟩, true)] else (if i.val < 843 then [(⟨266, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true), (⟨154, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨266, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true), (⟨154, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 847 then (if i.val < 845 then [(⟨266, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true), (⟨198, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else (if i.val < 846 then [(⟨266, of_decide_eq_true rfl⟩, true), (⟨24, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true), (⟨198, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨229, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true)])) else (if i.val < 849 then (if i.val < 848 then [(⟨186, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else [(⟨188, of_decide_eq_true rfl⟩, false), (⟨187, of_decide_eq_true rfl⟩, true)]) else (if i.val < 850 then [(⟨189, of_decide_eq_true rfl⟩, false), (⟨188, of_decide_eq_true rfl⟩, true)] else [(⟨190, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 864 then (if i.val < 857 then (if i.val < 854 then (if i.val < 852 then [(⟨191, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else (if i.val < 853 then [(⟨191, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨191, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)])) else (if i.val < 855 then [(⟨191, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)] else (if i.val < 856 then [(⟨299, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, true)] else [(⟨192, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 860 then (if i.val < 858 then [(⟨134, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else (if i.val < 859 then [(⟨193, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)] else [(⟨193, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)])) else (if i.val < 862 then (if i.val < 861 then [(⟨194, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] else [(⟨194, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 863 then [(⟨194, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨194, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 870 then (if i.val < 867 then (if i.val < 865 then [(⟨194, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, true)] else (if i.val < 866 then [(⟨194, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨194, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)])) else (if i.val < 868 then [(⟨194, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)] else (if i.val < 869 then [(⟨194, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, true)] else [(⟨194, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 873 then (if i.val < 871 then [(⟨194, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else (if i.val < 872 then [(⟨194, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)] else [(⟨194, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 875 then (if i.val < 874 then [(⟨195, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, true)] else [(⟨196, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)]) else (if i.val < 876 then [(⟨196, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨196, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 903 then (if i.val < 890 then (if i.val < 883 then (if i.val < 880 then (if i.val < 878 then [(⟨196, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, true)] else (if i.val < 879 then [(⟨196, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, true)] else [(⟨196, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)])) else (if i.val < 881 then [(⟨196, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else (if i.val < 882 then [(⟨196, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)] else [(⟨196, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 886 then (if i.val < 884 then [(⟨196, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else (if i.val < 885 then [(⟨197, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨197, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, true)])) else (if i.val < 888 then (if i.val < 887 then [(⟨198, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)] else [(⟨198, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)]) else (if i.val < 889 then [(⟨198, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨198, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 896 then (if i.val < 893 then (if i.val < 891 then [(⟨198, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, true)] else (if i.val < 892 then [(⟨198, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] else [(⟨198, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true), (⟨279, of_decide_eq_true rfl⟩, true)])) else (if i.val < 894 then [(⟨198, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true), (⟨279, of_decide_eq_true rfl⟩, true)] else (if i.val < 895 then [(⟨200, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨200, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 899 then (if i.val < 897 then [(⟨200, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else (if i.val < 898 then [(⟨200, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else [(⟨200, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)])) else (if i.val < 901 then (if i.val < 900 then [(⟨200, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)] else [(⟨199, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)]) else (if i.val < 902 then [(⟨199, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 916 then (if i.val < 909 then (if i.val < 906 then (if i.val < 904 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else (if i.val < 905 then [(⟨45, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)])) else (if i.val < 907 then [(⟨201, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else (if i.val < 908 then [(⟨201, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true), (⟨106, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 912 then (if i.val < 910 then [(⟨202, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else (if i.val < 911 then [(⟨202, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, true)] else [(⟨202, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)])) else (if i.val < 914 then (if i.val < 913 then [(⟨48, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else [(⟨204, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)]) else (if i.val < 915 then [(⟨204, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, true)] else [(⟨204, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 922 then (if i.val < 919 then (if i.val < 917 then [(⟨204, of_decide_eq_true rfl⟩, false), (⟨202, of_decide_eq_true rfl⟩, true)] else (if i.val < 918 then [(⟨204, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, true)] else [(⟨204, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)])) else (if i.val < 920 then [(⟨205, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)] else (if i.val < 921 then [(⟨207, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨208, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨122, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 925 then (if i.val < 923 then [(⟨208, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else (if i.val < 924 then [(⟨209, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)] else [(⟨210, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)])) else (if i.val < 927 then (if i.val < 926 then [(⟨210, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else [(⟨211, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)]) else (if i.val < 928 then [(⟨211, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else [(⟨211, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 980 then (if i.val < 954 then (if i.val < 941 then (if i.val < 935 then (if i.val < 932 then (if i.val < 930 then [(⟨212, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else (if i.val < 931 then [(⟨212, of_decide_eq_true rfl⟩, false), (⟨93, of_decide_eq_true rfl⟩, false)] else [(⟨212, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, true)])) else (if i.val < 933 then [(⟨213, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)] else (if i.val < 934 then [(⟨213, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨213, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 938 then (if i.val < 936 then [(⟨214, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else (if i.val < 937 then [(⟨214, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)] else [(⟨214, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)])) else (if i.val < 939 then [(⟨214, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else (if i.val < 940 then [(⟨215, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, true)] else [(⟨215, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 947 then (if i.val < 944 then (if i.val < 942 then [(⟨215, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else (if i.val < 943 then [(⟨215, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, true)] else [(⟨215, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)])) else (if i.val < 945 then [(⟨215, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, true)] else (if i.val < 946 then [(⟨215, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)] else [(⟨216, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 950 then (if i.val < 948 then [(⟨216, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)] else (if i.val < 949 then [(⟨216, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)] else [(⟨216, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, true)])) else (if i.val < 952 then (if i.val < 951 then [(⟨216, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)] else [(⟨216, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, true)]) else (if i.val < 953 then [(⟨216, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else [(⟨216, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 967 then (if i.val < 960 then (if i.val < 957 then (if i.val < 955 then [(⟨216, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨205, of_decide_eq_true rfl⟩, true)] else (if i.val < 956 then [(⟨216, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨216, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)])) else (if i.val < 958 then [(⟨216, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)] else (if i.val < 959 then [(⟨216, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, true)] else [(⟨216, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 963 then (if i.val < 961 then [(⟨216, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else (if i.val < 962 then [(⟨216, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)] else [(⟨216, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)])) else (if i.val < 965 then (if i.val < 964 then [(⟨216, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨216, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)]) else (if i.val < 966 then [(⟨216, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)] else [(⟨217, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 973 then (if i.val < 970 then (if i.val < 968 then [(⟨217, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else (if i.val < 969 then [(⟨217, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else [(⟨217, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)])) else (if i.val < 971 then [(⟨217, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, false)] else (if i.val < 972 then [(⟨217, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true), (⟨262, of_decide_eq_true rfl⟩, true)] else [(⟨218, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 976 then (if i.val < 974 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else (if i.val < 975 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)])) else (if i.val < 978 then (if i.val < 977 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)]) else (if i.val < 979 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨53, of_decide_eq_true rfl⟩, false)])))))) else (if i.val < 1006 then (if i.val < 993 then (if i.val < 986 then (if i.val < 983 then (if i.val < 981 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨120, of_decide_eq_true rfl⟩, false)] else (if i.val < 982 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨106, of_decide_eq_true rfl⟩, false)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨4, of_decide_eq_true rfl⟩, false)])) else (if i.val < 984 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨185, of_decide_eq_true rfl⟩, true)] else (if i.val < 985 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, true), (⟨262, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 989 then (if i.val < 987 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, true)] else (if i.val < 988 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)])) else (if i.val < 991 then (if i.val < 990 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)]) else (if i.val < 992 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 999 then (if i.val < 996 then (if i.val < 994 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 995 then [(⟨219, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)])) else (if i.val < 997 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)] else (if i.val < 998 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1002 then (if i.val < 1000 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else (if i.val < 1001 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1004 then (if i.val < 1003 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1005 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1019 then (if i.val < 1012 then (if i.val < 1009 then (if i.val < 1007 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else (if i.val < 1008 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1010 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else (if i.val < 1011 then [(⟨222, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true), (⟨31, of_decide_eq_true rfl⟩, true)] else [(⟨222, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1015 then (if i.val < 1013 then [(⟨223, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)] else (if i.val < 1014 then [(⟨223, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true), (⟨134, of_decide_eq_true rfl⟩, false)] else [(⟨226, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1017 then (if i.val < 1016 then [(⟨226, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)] else [(⟨229, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1018 then [(⟨229, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨229, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1025 then (if i.val < 1022 then (if i.val < 1020 then [(⟨229, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 1021 then [(⟨228, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨228, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1023 then [(⟨229, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)] else (if i.val < 1024 then [(⟨229, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)] else [(⟨229, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1028 then (if i.val < 1026 then [(⟨229, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)] else (if i.val < 1027 then [(⟨179, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else [(⟨229, of_decide_eq_true rfl⟩, false), (⟨186, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1030 then (if i.val < 1029 then [(⟨229, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)] else [(⟨229, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1031 then [(⟨229, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨230, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 1135 then (if i.val < 1083 then (if i.val < 1057 then (if i.val < 1044 then (if i.val < 1038 then (if i.val < 1035 then (if i.val < 1033 then [(⟨230, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] else (if i.val < 1034 then [(⟨230, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)] else [(⟨230, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1036 then [(⟨230, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 1037 then [(⟨230, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] else [(⟨231, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1041 then (if i.val < 1039 then [(⟨231, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true), (⟨124, of_decide_eq_true rfl⟩, true)] else (if i.val < 1040 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨232, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false)])) else (if i.val < 1042 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)] else (if i.val < 1043 then [(⟨232, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨233, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1050 then (if i.val < 1047 then (if i.val < 1045 then [(⟨234, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)] else (if i.val < 1046 then [(⟨234, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, true)] else [(⟨234, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1048 then [(⟨234, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else (if i.val < 1049 then [(⟨234, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else [(⟨234, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1053 then (if i.val < 1051 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, false)] else (if i.val < 1052 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, false)] else [(⟨267, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false)])) else (if i.val < 1055 then (if i.val < 1054 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false)] else [(⟨267, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨185, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1056 then [(⟨234, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, true)] else [(⟨234, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1070 then (if i.val < 1063 then (if i.val < 1060 then (if i.val < 1058 then [(⟨234, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨236, of_decide_eq_true rfl⟩, true)] else (if i.val < 1059 then [(⟨235, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨236, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1061 then [(⟨236, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, true)] else (if i.val < 1062 then [(⟨237, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨237, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1066 then (if i.val < 1064 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, true)] else (if i.val < 1065 then [(⟨238, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)] else [(⟨239, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1068 then (if i.val < 1067 then [(⟨240, of_decide_eq_true rfl⟩, false), (⟨174, of_decide_eq_true rfl⟩, true)] else [(⟨241, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1069 then [(⟨241, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, true)] else [(⟨242, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1076 then (if i.val < 1073 then (if i.val < 1071 then [(⟨242, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)] else (if i.val < 1072 then [(⟨242, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else [(⟨242, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1074 then [(⟨242, of_decide_eq_true rfl⟩, false), (⟨92, of_decide_eq_true rfl⟩, false)] else (if i.val < 1075 then [(⟨242, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)] else [(⟨242, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1079 then (if i.val < 1077 then [(⟨242, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)] else (if i.val < 1078 then [(⟨242, of_decide_eq_true rfl⟩, false), (⟨283, of_decide_eq_true rfl⟩, true)] else [(⟨242, of_decide_eq_true rfl⟩, false), (⟨295, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1081 then (if i.val < 1080 then [(⟨256, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨256, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1082 then [(⟨256, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true), (⟨198, of_decide_eq_true rfl⟩, true)] else [(⟨256, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1109 then (if i.val < 1096 then (if i.val < 1089 then (if i.val < 1086 then (if i.val < 1084 then [(⟨243, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else (if i.val < 1085 then [(⟨243, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨243, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)])) else (if i.val < 1087 then [(⟨243, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)] else (if i.val < 1088 then [(⟨243, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, true)] else [(⟨243, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1092 then (if i.val < 1090 then [(⟨243, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, true)] else (if i.val < 1091 then [(⟨244, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨244, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1094 then (if i.val < 1093 then [(⟨244, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨244, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1095 then [(⟨245, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨245, of_decide_eq_true rfl⟩, false), (⟨244, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1102 then (if i.val < 1099 then (if i.val < 1097 then [(⟨245, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else (if i.val < 1098 then [(⟨245, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)] else [(⟨246, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1100 then [(⟨246, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, true)] else (if i.val < 1101 then [(⟨246, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else [(⟨247, of_decide_eq_true rfl⟩, false), (⟨137, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1105 then (if i.val < 1103 then [(⟨248, of_decide_eq_true rfl⟩, false), (⟨140, of_decide_eq_true rfl⟩, true)] else (if i.val < 1104 then [(⟨248, of_decide_eq_true rfl⟩, false), (⟨247, of_decide_eq_true rfl⟩, true)] else [(⟨249, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1107 then (if i.val < 1106 then [(⟨250, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)] else [(⟨250, of_decide_eq_true rfl⟩, false), (⟨249, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1108 then [(⟨251, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else [(⟨251, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1122 then (if i.val < 1115 then (if i.val < 1112 then (if i.val < 1110 then [(⟨251, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true), (⟨276, of_decide_eq_true rfl⟩, true)] else (if i.val < 1111 then [(⟨251, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨251, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1113 then [(⟨252, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else (if i.val < 1114 then [(⟨253, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else [(⟨254, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1118 then (if i.val < 1116 then [(⟨254, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else (if i.val < 1117 then [(⟨254, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)] else [(⟨254, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1120 then (if i.val < 1119 then [(⟨254, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨254, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1121 then [(⟨255, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨256, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1128 then (if i.val < 1125 then (if i.val < 1123 then [(⟨257, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, true)] else (if i.val < 1124 then [(⟨260, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)] else [(⟨260, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1126 then [(⟨260, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)] else (if i.val < 1127 then [(⟨260, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨260, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1131 then (if i.val < 1129 then [(⟨260, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, false), (⟨228, of_decide_eq_true rfl⟩, true)] else (if i.val < 1130 then [(⟨260, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨228, of_decide_eq_true rfl⟩, true)] else [(⟨261, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1133 then (if i.val < 1132 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨3, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1134 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 1187 then (if i.val < 1161 then (if i.val < 1148 then (if i.val < 1141 then (if i.val < 1138 then (if i.val < 1136 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else (if i.val < 1137 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1139 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else (if i.val < 1140 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1144 then (if i.val < 1142 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else (if i.val < 1143 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1146 then (if i.val < 1145 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1147 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1154 then (if i.val < 1151 then (if i.val < 1149 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)] else (if i.val < 1150 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1152 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, true)] else (if i.val < 1153 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1157 then (if i.val < 1155 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)] else (if i.val < 1156 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1159 then (if i.val < 1158 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true), (⟨93, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1160 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨212, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨242, of_decide_eq_true rfl⟩, false), (⟨53, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1174 then (if i.val < 1167 then (if i.val < 1164 then (if i.val < 1162 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)] else (if i.val < 1163 then [(⟨263, of_decide_eq_true rfl⟩, false), (⟨290, of_decide_eq_true rfl⟩, true)] else [(⟨264, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1165 then [(⟨264, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else (if i.val < 1166 then [(⟨264, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨4, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1170 then (if i.val < 1168 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else (if i.val < 1169 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1172 then (if i.val < 1171 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1173 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1180 then (if i.val < 1177 then (if i.val < 1175 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, false), (⟨286, of_decide_eq_true rfl⟩, true)] else (if i.val < 1176 then [(⟨266, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨266, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1178 then [(⟨266, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)] else (if i.val < 1179 then [(⟨266, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else [(⟨266, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1183 then (if i.val < 1181 then [(⟨266, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)] else (if i.val < 1182 then [(⟨266, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)] else [(⟨266, of_decide_eq_true rfl⟩, false), (⟨264, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1185 then (if i.val < 1184 then [(⟨266, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨266, of_decide_eq_true rfl⟩, false), (⟨123, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1186 then [(⟨266, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else [(⟨266, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1213 then (if i.val < 1200 then (if i.val < 1193 then (if i.val < 1190 then (if i.val < 1188 then [(⟨266, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, false)] else (if i.val < 1189 then [(⟨266, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true)] else [(⟨266, of_decide_eq_true rfl⟩, false), (⟨205, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1191 then [(⟨266, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)] else (if i.val < 1192 then [(⟨266, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else [(⟨267, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1196 then (if i.val < 1194 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)] else (if i.val < 1195 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)] else [(⟨267, of_decide_eq_true rfl⟩, false), (⟨162, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1198 then (if i.val < 1197 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)] else [(⟨267, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1199 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else [(⟨267, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1206 then (if i.val < 1203 then (if i.val < 1201 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else (if i.val < 1202 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)] else [(⟨267, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1204 then [(⟨267, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, true)] else (if i.val < 1205 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨165, of_decide_eq_true rfl⟩, true)] else [(⟨269, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1209 then (if i.val < 1207 then [(⟨269, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else (if i.val < 1208 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨164, of_decide_eq_true rfl⟩, true)] else [(⟨268, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1211 then (if i.val < 1210 then [(⟨268, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else [(⟨270, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1212 then [(⟨274, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, true)] else [(⟨274, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1226 then (if i.val < 1219 then (if i.val < 1216 then (if i.val < 1214 then [(⟨274, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else (if i.val < 1215 then [(⟨274, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true)] else [(⟨274, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1217 then [(⟨274, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)] else (if i.val < 1218 then [(⟨275, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨275, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1222 then (if i.val < 1220 then [(⟨275, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else (if i.val < 1221 then [(⟨275, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)] else [(⟨275, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1224 then (if i.val < 1223 then [(⟨275, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)] else [(⟨275, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1225 then [(⟨275, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)] else [(⟨275, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1232 then (if i.val < 1229 then (if i.val < 1227 then [(⟨275, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 1228 then [(⟨275, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)] else [(⟨276, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1230 then [(⟨276, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)] else (if i.val < 1231 then [(⟨276, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else [(⟨276, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1235 then (if i.val < 1233 then [(⟨276, of_decide_eq_true rfl⟩, false), (⟨286, of_decide_eq_true rfl⟩, true)] else (if i.val < 1234 then [(⟨278, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨278, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1237 then (if i.val < 1236 then [(⟨279, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true), (⟨47, of_decide_eq_true rfl⟩, true)] else [(⟨279, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, true), (⟨100, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1238 then [(⟨279, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, false), (⟨106, of_decide_eq_true rfl⟩, true)] else [(⟨279, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨115, of_decide_eq_true rfl⟩, true)]))))))))) else (if i.val < 1445 then (if i.val < 1342 then (if i.val < 1290 then (if i.val < 1264 then (if i.val < 1251 then (if i.val < 1245 then (if i.val < 1242 then (if i.val < 1240 then [(⟨279, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else (if i.val < 1241 then [(⟨279, of_decide_eq_true rfl⟩, false), (⟨120, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else [(⟨279, of_decide_eq_true rfl⟩, false), (⟨116, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1243 then [(⟨279, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else (if i.val < 1244 then [(⟨279, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] else [(⟨279, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1248 then (if i.val < 1246 then [(⟨279, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)] else (if i.val < 1247 then [(⟨279, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] else [(⟨279, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1249 then [(⟨279, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)] else (if i.val < 1250 then [(⟨279, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)] else [(⟨280, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1257 then (if i.val < 1254 then (if i.val < 1252 then [(⟨280, of_decide_eq_true rfl⟩, false), (⟨281, of_decide_eq_true rfl⟩, true)] else (if i.val < 1253 then [(⟨281, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)] else [(⟨281, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1255 then [(⟨282, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else (if i.val < 1256 then [(⟨282, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, true)] else [(⟨283, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1260 then (if i.val < 1258 then [(⟨284, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)] else (if i.val < 1259 then [(⟨285, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] else [(⟨285, of_decide_eq_true rfl⟩, false), (⟨132, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1262 then (if i.val < 1261 then [(⟨285, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else [(⟨285, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true), (⟨83, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1263 then [(⟨286, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else [(⟨287, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1277 then (if i.val < 1270 then (if i.val < 1267 then (if i.val < 1265 then [(⟨287, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else (if i.val < 1266 then [(⟨287, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨288, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1268 then [(⟨290, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] else (if i.val < 1269 then [(⟨291, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)] else [(⟨292, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1273 then (if i.val < 1271 then [(⟨292, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)] else (if i.val < 1272 then [(⟨293, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨293, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1275 then (if i.val < 1274 then [(⟨293, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)] else [(⟨293, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, false), (⟨262, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1276 then [(⟨293, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)] else [(⟨293, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1283 then (if i.val < 1280 then (if i.val < 1278 then [(⟨293, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)] else (if i.val < 1279 then [(⟨293, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)] else [(⟨294, of_decide_eq_true rfl⟩, false), (⟨224, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1281 then [(⟨294, of_decide_eq_true rfl⟩, false), (⟨295, of_decide_eq_true rfl⟩, true)] else (if i.val < 1282 then [(⟨295, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, true)] else [(⟨295, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1286 then (if i.val < 1284 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else (if i.val < 1285 then [(⟨297, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else [(⟨297, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1288 then (if i.val < 1287 then [(⟨298, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1289 then [(⟨265, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)] else [(⟨265, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1316 then (if i.val < 1303 then (if i.val < 1296 then (if i.val < 1293 then (if i.val < 1291 then [(⟨299, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)] else (if i.val < 1292 then [(⟨299, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else [(⟨299, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1294 then [(⟨299, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else (if i.val < 1295 then [(⟨150, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else [(⟨299, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1299 then (if i.val < 1297 then [(⟨299, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)] else (if i.val < 1298 then [(⟨299, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)] else [(⟨299, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1301 then (if i.val < 1300 then [(⟨299, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, true)] else [(⟨300, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1302 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨0, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨1, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1309 then (if i.val < 1306 then (if i.val < 1304 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨2, of_decide_eq_true rfl⟩, true)] else (if i.val < 1305 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨5, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨6, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1307 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨7, of_decide_eq_true rfl⟩, true)] else (if i.val < 1308 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨8, of_decide_eq_true rfl⟩, false)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨9, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1312 then (if i.val < 1310 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨10, of_decide_eq_true rfl⟩, true)] else (if i.val < 1311 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨11, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨12, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1314 then (if i.val < 1313 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨13, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨14, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1315 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨15, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨16, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1329 then (if i.val < 1322 then (if i.val < 1319 then (if i.val < 1317 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨17, of_decide_eq_true rfl⟩, true)] else (if i.val < 1318 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨18, of_decide_eq_true rfl⟩, false)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨19, of_decide_eq_true rfl⟩, false)])) else (if i.val < 1320 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨20, of_decide_eq_true rfl⟩, true)] else (if i.val < 1321 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨21, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨22, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1325 then (if i.val < 1323 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨23, of_decide_eq_true rfl⟩, true)] else (if i.val < 1324 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨24, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨25, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1327 then (if i.val < 1326 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨26, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨28, of_decide_eq_true rfl⟩, false)]) else (if i.val < 1328 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨29, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨30, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1335 then (if i.val < 1332 then (if i.val < 1330 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨31, of_decide_eq_true rfl⟩, false)] else (if i.val < 1331 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨32, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨33, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1333 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨34, of_decide_eq_true rfl⟩, true)] else (if i.val < 1334 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨35, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨36, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 1338 then (if i.val < 1336 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨37, of_decide_eq_true rfl⟩, true)] else (if i.val < 1337 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨38, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨39, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1340 then (if i.val < 1339 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨40, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨41, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1341 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨42, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨43, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 1393 then (if i.val < 1367 then (if i.val < 1354 then (if i.val < 1348 then (if i.val < 1345 then (if i.val < 1343 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨45, of_decide_eq_true rfl⟩, true)] else (if i.val < 1344 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨46, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨47, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1346 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨48, of_decide_eq_true rfl⟩, true)] else (if i.val < 1347 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨49, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨50, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1351 then (if i.val < 1349 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨51, of_decide_eq_true rfl⟩, false)] else (if i.val < 1350 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨52, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨54, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1352 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨55, of_decide_eq_true rfl⟩, true)] else (if i.val < 1353 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨56, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨57, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1360 then (if i.val < 1357 then (if i.val < 1355 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨58, of_decide_eq_true rfl⟩, true)] else (if i.val < 1356 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨59, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨60, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1358 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨61, of_decide_eq_true rfl⟩, true)] else (if i.val < 1359 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨62, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨63, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1363 then (if i.val < 1361 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨64, of_decide_eq_true rfl⟩, true)] else (if i.val < 1362 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨65, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨66, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1365 then (if i.val < 1364 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨67, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨68, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1366 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨69, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨70, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1380 then (if i.val < 1373 then (if i.val < 1370 then (if i.val < 1368 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨71, of_decide_eq_true rfl⟩, true)] else (if i.val < 1369 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨72, of_decide_eq_true rfl⟩, false)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨73, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1371 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨74, of_decide_eq_true rfl⟩, true)] else (if i.val < 1372 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨75, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨76, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 1376 then (if i.val < 1374 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨77, of_decide_eq_true rfl⟩, true)] else (if i.val < 1375 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨78, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨79, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1378 then (if i.val < 1377 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨80, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨81, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1379 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨82, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨83, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1386 then (if i.val < 1383 then (if i.val < 1381 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨84, of_decide_eq_true rfl⟩, true)] else (if i.val < 1382 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨85, of_decide_eq_true rfl⟩, false)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨86, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1384 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨87, of_decide_eq_true rfl⟩, true)] else (if i.val < 1385 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨88, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨89, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1389 then (if i.val < 1387 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨90, of_decide_eq_true rfl⟩, true)] else (if i.val < 1388 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨91, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨94, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1391 then (if i.val < 1390 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨95, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨96, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1392 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨97, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨98, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1419 then (if i.val < 1406 then (if i.val < 1399 then (if i.val < 1396 then (if i.val < 1394 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨99, of_decide_eq_true rfl⟩, true)] else (if i.val < 1395 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨100, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨101, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1397 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨102, of_decide_eq_true rfl⟩, true)] else (if i.val < 1398 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨103, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨104, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1402 then (if i.val < 1400 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨105, of_decide_eq_true rfl⟩, true)] else (if i.val < 1401 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨107, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨108, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1404 then (if i.val < 1403 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨109, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨110, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1405 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨111, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨112, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1412 then (if i.val < 1409 then (if i.val < 1407 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨113, of_decide_eq_true rfl⟩, true)] else (if i.val < 1408 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨114, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨117, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1410 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨118, of_decide_eq_true rfl⟩, true)] else (if i.val < 1411 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨119, of_decide_eq_true rfl⟩, false)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨124, of_decide_eq_true rfl⟩, false)]))) else (if i.val < 1415 then (if i.val < 1413 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨125, of_decide_eq_true rfl⟩, true)] else (if i.val < 1414 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨126, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨127, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1417 then (if i.val < 1416 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨128, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨129, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1418 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨130, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨131, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1432 then (if i.val < 1425 then (if i.val < 1422 then (if i.val < 1420 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨133, of_decide_eq_true rfl⟩, true)] else (if i.val < 1421 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨134, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨135, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1423 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨138, of_decide_eq_true rfl⟩, true)] else (if i.val < 1424 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨139, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨141, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1428 then (if i.val < 1426 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨142, of_decide_eq_true rfl⟩, true)] else (if i.val < 1427 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨143, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨144, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1430 then (if i.val < 1429 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨145, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨146, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1431 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨149, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨150, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1438 then (if i.val < 1435 then (if i.val < 1433 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨151, of_decide_eq_true rfl⟩, true)] else (if i.val < 1434 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨152, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨153, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1436 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨154, of_decide_eq_true rfl⟩, true)] else (if i.val < 1437 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨156, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨157, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1441 then (if i.val < 1439 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨160, of_decide_eq_true rfl⟩, true)] else (if i.val < 1440 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨162, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨163, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1443 then (if i.val < 1442 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨167, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨168, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1444 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨169, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨170, of_decide_eq_true rfl⟩, true)])))))))) else (if i.val < 1548 then (if i.val < 1496 then (if i.val < 1470 then (if i.val < 1457 then (if i.val < 1451 then (if i.val < 1448 then (if i.val < 1446 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨174, of_decide_eq_true rfl⟩, true)] else (if i.val < 1447 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨175, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨176, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1449 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨177, of_decide_eq_true rfl⟩, true)] else (if i.val < 1450 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨178, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨179, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1454 then (if i.val < 1452 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨180, of_decide_eq_true rfl⟩, true)] else (if i.val < 1453 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨181, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨182, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1455 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨183, of_decide_eq_true rfl⟩, true)] else (if i.val < 1456 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨184, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨186, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1463 then (if i.val < 1460 then (if i.val < 1458 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨190, of_decide_eq_true rfl⟩, true)] else (if i.val < 1459 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨191, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨192, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1461 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨194, of_decide_eq_true rfl⟩, true)] else (if i.val < 1462 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨195, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨196, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1466 then (if i.val < 1464 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨197, of_decide_eq_true rfl⟩, true)] else (if i.val < 1465 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨198, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨199, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1468 then (if i.val < 1467 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨200, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨201, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1469 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨202, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨203, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1483 then (if i.val < 1476 then (if i.val < 1473 then (if i.val < 1471 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨204, of_decide_eq_true rfl⟩, true)] else (if i.val < 1472 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨205, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨206, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1474 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨207, of_decide_eq_true rfl⟩, true)] else (if i.val < 1475 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨208, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨209, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1479 then (if i.val < 1477 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨210, of_decide_eq_true rfl⟩, true)] else (if i.val < 1478 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨211, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨214, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1481 then (if i.val < 1480 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨215, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨216, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1482 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨217, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨218, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1489 then (if i.val < 1486 then (if i.val < 1484 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨219, of_decide_eq_true rfl⟩, true)] else (if i.val < 1485 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨220, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨222, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1487 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨223, of_decide_eq_true rfl⟩, true)] else (if i.val < 1488 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨225, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨226, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1492 then (if i.val < 1490 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨227, of_decide_eq_true rfl⟩, true)] else (if i.val < 1491 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨228, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨229, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1494 then (if i.val < 1493 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨230, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨231, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1495 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨232, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨233, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1522 then (if i.val < 1509 then (if i.val < 1502 then (if i.val < 1499 then (if i.val < 1497 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨234, of_decide_eq_true rfl⟩, true)] else (if i.val < 1498 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨235, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨236, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1500 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨237, of_decide_eq_true rfl⟩, true)] else (if i.val < 1501 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨238, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨239, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1505 then (if i.val < 1503 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨240, of_decide_eq_true rfl⟩, true)] else (if i.val < 1504 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨241, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨243, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1507 then (if i.val < 1506 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨244, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨245, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1508 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨246, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨249, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1515 then (if i.val < 1512 then (if i.val < 1510 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨250, of_decide_eq_true rfl⟩, true)] else (if i.val < 1511 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨251, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨252, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1513 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨253, of_decide_eq_true rfl⟩, true)] else (if i.val < 1514 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨254, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨255, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1518 then (if i.val < 1516 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨256, of_decide_eq_true rfl⟩, true)] else (if i.val < 1517 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨257, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨258, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1520 then (if i.val < 1519 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨259, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨260, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1521 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨261, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨263, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1535 then (if i.val < 1528 then (if i.val < 1525 then (if i.val < 1523 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨264, of_decide_eq_true rfl⟩, true)] else (if i.val < 1524 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨265, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨266, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1526 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨267, of_decide_eq_true rfl⟩, true)] else (if i.val < 1527 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨270, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨271, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1531 then (if i.val < 1529 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨272, of_decide_eq_true rfl⟩, true)] else (if i.val < 1530 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨273, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨274, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1533 then (if i.val < 1532 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨275, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨276, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1534 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨277, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨278, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1541 then (if i.val < 1538 then (if i.val < 1536 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨279, of_decide_eq_true rfl⟩, true)] else (if i.val < 1537 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨280, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨281, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1539 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨282, of_decide_eq_true rfl⟩, true)] else (if i.val < 1540 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨283, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨284, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1544 then (if i.val < 1542 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨285, of_decide_eq_true rfl⟩, true)] else (if i.val < 1543 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨286, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨287, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1546 then (if i.val < 1545 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨288, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨290, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1547 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨291, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨292, of_decide_eq_true rfl⟩, true)]))))))) else (if i.val < 1600 then (if i.val < 1574 then (if i.val < 1561 then (if i.val < 1554 then (if i.val < 1551 then (if i.val < 1549 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨293, of_decide_eq_true rfl⟩, true)] else (if i.val < 1550 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨296, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨297, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1552 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨298, of_decide_eq_true rfl⟩, true)] else (if i.val < 1553 then [(⟨262, of_decide_eq_true rfl⟩, false), (⟨299, of_decide_eq_true rfl⟩, true)] else [(⟨262, of_decide_eq_true rfl⟩, false), (⟨300, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1557 then (if i.val < 1555 then [(⟨105, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else (if i.val < 1556 then [(⟨222, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨229, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1559 then (if i.val < 1558 then [(⟨150, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨179, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1560 then [(⟨267, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1567 then (if i.val < 1564 then (if i.val < 1562 then [(⟨234, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else (if i.val < 1563 then [(⟨71, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨231, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1565 then [(⟨293, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else (if i.val < 1566 then [(⟨265, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨266, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1570 then (if i.val < 1568 then [(⟨286, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else (if i.val < 1569 then [(⟨216, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨48, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1572 then (if i.val < 1571 then [(⟨184, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨47, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1573 then [(⟨200, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1587 then (if i.val < 1580 then (if i.val < 1577 then (if i.val < 1575 then [(⟨198, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else (if i.val < 1576 then [(⟨154, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨168, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1578 then [(⟨274, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else (if i.val < 1579 then [(⟨276, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨299, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1583 then (if i.val < 1581 then [(⟨149, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else (if i.val < 1582 then [(⟨57, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨83, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1585 then (if i.val < 1584 then [(⟨110, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨227, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1586 then [(⟨203, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨170, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1593 then (if i.val < 1590 then (if i.val < 1588 then [(⟨236, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else (if i.val < 1589 then [(⟨196, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨74, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1591 then [(⟨134, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else (if i.val < 1592 then [(⟨279, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨254, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1596 then (if i.val < 1594 then [(⟨275, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else (if i.val < 1595 then [(⟨94, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨219, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1598 then (if i.val < 1597 then [(⟨45, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨221, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1599 then [(⟨7, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨127, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)])))))) else (if i.val < 1626 then (if i.val < 1613 then (if i.val < 1606 then (if i.val < 1603 then (if i.val < 1601 then [(⟨14, of_decide_eq_true rfl⟩, true), (⟨301, of_decide_eq_true rfl⟩, true)] else (if i.val < 1602 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨301, of_decide_eq_true rfl⟩, true)] else [(⟨105, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1604 then [(⟨222, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else (if i.val < 1605 then [(⟨229, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨150, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1609 then (if i.val < 1607 then [(⟨179, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else (if i.val < 1608 then [(⟨267, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1611 then (if i.val < 1610 then [(⟨234, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨71, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1612 then [(⟨231, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨293, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1619 then (if i.val < 1616 then (if i.val < 1614 then [(⟨265, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else (if i.val < 1615 then [(⟨266, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨286, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1617 then [(⟨216, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else (if i.val < 1618 then [(⟨48, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨184, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1622 then (if i.val < 1620 then [(⟨47, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else (if i.val < 1621 then [(⟨200, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨50, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1624 then (if i.val < 1623 then [(⟨198, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨154, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1625 then [(⟨168, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨274, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)]))))) else (if i.val < 1639 then (if i.val < 1632 then (if i.val < 1629 then (if i.val < 1627 then [(⟨276, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else (if i.val < 1628 then [(⟨299, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨149, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1630 then [(⟨57, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else (if i.val < 1631 then [(⟨83, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨110, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1635 then (if i.val < 1633 then [(⟨227, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else (if i.val < 1634 then [(⟨203, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨170, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1637 then (if i.val < 1636 then [(⟨236, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨196, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1638 then [(⟨74, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨134, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)])))) else (if i.val < 1645 then (if i.val < 1642 then (if i.val < 1640 then [(⟨279, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else (if i.val < 1641 then [(⟨254, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨275, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1643 then [(⟨94, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else (if i.val < 1644 then [(⟨219, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨45, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)]))) else (if i.val < 1648 then (if i.val < 1646 then [(⟨7, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else (if i.val < 1647 then [(⟨127, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨14, of_decide_eq_true rfl⟩, true), (⟨302, of_decide_eq_true rfl⟩, true)])) else (if i.val < 1650 then (if i.val < 1649 then [(⟨8, of_decide_eq_true rfl⟩, false), (⟨302, of_decide_eq_true rfl⟩, true)] else [(⟨77, of_decide_eq_true rfl⟩, true)]) else (if i.val < 1651 then [(⟨50, of_decide_eq_true rfl⟩, true)] else [(⟨43, of_decide_eq_true rfl⟩, true)])))))))))))
/-- The coverage subtree at node 2; `checked2` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert2 : Certificate 303 1228 1652 := (.reject ⟨1649, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked2 : Certificate.checkMask projection candidates clauses 0 151115727451828646838272 cert2 = true := by
  decide +kernel
/-- The coverage subtree at node 4; `checked4` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert4 : Certificate 303 1228 1652 := (.reject ⟨365, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked4 : Certificate.checkMask projection candidates clauses 151115727451828646838272 22835963083295358096932575511191922182123945984 cert4 = true := by
  decide +kernel
/-- The coverage subtree at node 6; `checked6` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert6 : Certificate 303 1228 1652 := (.reject ⟨366, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked6 : Certificate.checkMask projection candidates clauses 22835963083295358096932726626919374010770784256 374144419156711147060143317175368453031918731001856 cert6 = true := by
  decide +kernel
/-- The coverage subtree at node 8; `checked8` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert8 : Certificate 303 1228 1652 := (.reject ⟨367, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked8 : Certificate.checkMask projection candidates clauses 374167255119794442418240249901995372405929501786112 237142198758023568227473377297792835283496928595231875152809132048206089502588928 cert8 = true := by
  decide +kernel
/-- The coverage subtree at node 10; `checked10` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert10 : Certificate 303 1228 1652 := (.reject ⟨570, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked10 : Certificate.checkMask projection candidates clauses 237142198758023568227473377298167002538616723037650115402711127420612019004375040 5708990770823839524233143877797980545530986496 cert10 = true := by
  decide +kernel
/-- The coverage subtree at node 12; `checked12` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert12 : Certificate 303 1228 1652 := (.reject ⟨713, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked12 : Certificate.checkMask projection candidates clauses 237142198758023568227473377298167008247607493861489639635855005218592564535361536 182687704666362864775460604089535377456991567872 cert12 = true := by
  decide +kernel
/-- The coverage subtree at node 14; `checked14` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert14 : Certificate 303 1228 1652 := (.reject ⟨722, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked14 : Certificate.checkMask projection candidates clauses 237142198758023568227473377298167190935312160224354415096459094753970021526929408 1569275433846670190958947355801916604025588861116008628224 cert14 = true := by
  decide +kernel
/-- The coverage subtree at node 16; `checked16` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert16 : Certificate 303 1228 1652 := (.reject ⟨736, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked16 : Certificate.checkMask projection candidates clauses 237142198758023568227474946573601037605503119171710217013063120342831137535557632 118571099379011784113736688648896417641748464297615937576404566024103044751294464 cert16 = true := by
  decide +kernel
/-- The coverage subtree at node 18; `checked18` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert18 : Certificate 303 1228 1652 := (.reject ⟨756, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked18 : Certificate.checkMask projection candidates clauses 355713298137035352341211635222497455247251583469326154589467686366934182286852096 6277101735386680763835789423207666416102355444464034512896 cert18 = true := by
  decide +kernel
/-- The coverage subtree at node 20; `checked20` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert20 : Certificate 303 1228 1652 := (.reject ⟨850, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked20 : Certificate.checkMask projection candidates clauses 355713298137035352341217912324232841928015419258749362255883788722378646321364992 562949953421312 cert20 = true := by
  decide +kernel
/-- The coverage subtree at node 22; `checked22` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert22 : Certificate 303 1228 1652 := (.reject ⟨1180, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked22 : Certificate.checkMask projection candidates clauses 355713298137035352341217912324232841928015419258749362255883788722941596274786304 302231454903657293676544 cert22 = true := by
  decide +kernel
/-- The coverage subtree at node 24; `checked24` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert24 : Certificate 303 1228 1652 := (.reject ⟨375, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked24 : Certificate.checkMask projection candidates clauses 355713298137035352341217912324232841928015419258749362256186020177845253568462848 59285549689505892056868344324448208820874232148807968788202283012051522375647232 cert24 = true := by
  decide +kernel
/-- The coverage subtree at node 26; `checked26` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert26 : Certificate 303 1228 1652 := (.reject ⟨1181, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked26 : Certificate.checkMask projection candidates clauses 414998847826541244398086256648681050748889651407557331044388303189896775944110080 822752278660603021077484591278675252491367932816789931674304512 cert26 = true := by
  decide +kernel
/-- The coverage subtree at node 28; `checked28` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert28 : Certificate 303 1228 1652 := (.reject ⟨1182, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked28 : Certificate.checkMask projection candidates clauses 414998847826541245220838535309284071826374242686232583535756236006686707618414592 29642774844752946028434172162224104410437116074403984394101141506025761187823616 cert28 = true := by
  decide +kernel
/-- The coverage subtree at node 30; `checked30` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert30 : Certificate 303 1228 1652 := (.reject ⟨1192, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked30 : Certificate.checkMask projection candidates clauses 444641622671294191249272707471508176236811358760636567929857377512712468806238208 137438953472 cert30 = true := by
  decide +kernel
/-- The coverage subtree at node 32; `checked32` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert32 : Certificate 303 1228 1652 := (.reject ⟨1193, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked32 : Certificate.checkMask projection candidates clauses 444641622671294191249272707471508176236811358760636567929857377512712606245191680 2787593149816327892691964784081045188247552 cert32 = true := by
  decide +kernel
/-- The coverage subtree at node 34; `checked34` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert34 : Certificate 303 1228 1652 := (.reject ⟨664, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked34 : Certificate.checkMask projection candidates clauses 444641622671294191249272707471508176239598951910452895822549342296793651433439232 11150372599265311570767859136324180752990208 cert34 = true := by
  decide +kernel
/-- The coverage subtree at node 36; `checked36` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert36 : Certificate 303 1228 1652 := (.reject ⟨665, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked36 : Certificate.checkMask projection candidates clauses 444641622671294191249272707471508176250749324509718207393317201433117832186429440 89202980794122492566142873090593446023921664 cert36 = true := by
  decide +kernel
/-- The coverage subtree at node 38; `checked38` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert38 : Certificate 303 1228 1652 := (.reject ⟨670, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked38 : Certificate.checkMask projection candidates clauses 444641622671294191249272707471508176339952305303840699959460074523711278210351104 31082702275611665134711390509176302506278509424834232340028998555822468563283335970816 cert38 = true := by
  decide +kernel
/-- The coverage subtree at node 40; `checked40` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert40 : Certificate 303 1228 1652 := (.reject ⟨675, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked40 : Certificate.checkMask projection candidates clauses 31083146917234336428902639781883774014454849377139536180728958015896992274561546321920 274877906944 cert40 = true := by
  decide +kernel
/-- The coverage subtree at node 42; `checked42` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert42 : Certificate 303 1228 1652 := (.reject ⟨677, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked42 : Certificate.checkMask projection candidates clauses 31083146917234336428902639781883774014454849377139536180728958015896992274836424228864 509258994083621521567111422102344540262867098416484062659035112338595324940834176545849344 cert42 = true := by
  decide +kernel
/-- The coverage subtree at node 44; `checked44` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert44 : Certificate 303 1228 1652 := (.reject ⟨679, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked44 : Certificate.checkMask projection candidates clauses 509290077230538755903540324742126424036881553265861202195215841296611221933109012970078208 497323236409786642155382248146820840100456150797347717440463976893159497012533375533056 cert44 = true := by
  decide +kernel
/-- The coverage subtree at node 46; `checked46` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert46 : Certificate 303 1228 1652 := (.reject ⟨1195, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked46 : Certificate.checkMask projection candidates clauses 509787400466948542545695706990273244876982009416658549912656305273504381430121546345611264 5846006549323611672814739330865132078623730171904 cert46 = true := by
  decide +kernel
/-- The coverage subtree at node 48; `checked48` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert48 : Certificate 303 1228 1652 := (.reject ⟨744, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked48 : Certificate.checkMask projection candidates clauses 509787400466948542545695706990273244876987855423207873524329120012835246562200170075783168 411376139330301510538742295639337626245683966408394965837152256 cert48 = true := by
  decide +kernel
/-- The coverage subtree at node 50; `checked50` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert50 : Certificate 303 1228 1652 := (.reject ⟨922, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked50 : Certificate.checkMask projection candidates clauses 509787400466948542545695707401649384207289365961950169163666746258519212970595135912935424 14134776518227074636666380005943348126619871175004951664972849610340958208 cert50 = true := by
  decide +kernel
/-- The coverage subtree at node 52; `checked52` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert52 : Certificate 303 1228 1652 := (.reject ⟨1196, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked52 : Certificate.checkMask projection candidates clauses 509787400466948556680472225628724020873669371905298295783537921263470877943444746253893632 1645504557321206042154969182557350504982735865633579863348609024 cert52 = true := by
  decide +kernel
/-- The coverage subtree at node 54; `checked54` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert54 : Certificate 303 1228 1652 := (.reject ⟨1197, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked54 : Certificate.checkMask projection candidates clauses 509787400466948556680472227274228578194875414060267478340888426246206743577024609602502656 13479973333575319897333507543509815336818572211270286240551805124608 cert54 = true := by
  decide +kernel
/-- The coverage subtree at node 56; `checked56` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert56 : Certificate 303 1228 1652 := (.reject ⟨1650, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked56 : Certificate.checkMask projection candidates clauses 509787400466948556680485707247562153514772747567810988156225244818418013863265161407627264 1125899906842624 cert56 = true := by
  decide +kernel
/-- The coverage subtree at node 58; `checked58` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert58 : Certificate 303 1228 1652 := (.reject ⟨219, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked58 : Certificate.checkMask projection candidates clauses 509787400466948556680485707247562153514772747567810988156225244818418013864391061314469888 32768 cert58 = true := by
  decide +kernel
/-- The coverage subtree at node 60; `checked60` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert60 : Certificate 303 1228 1652 := (.reject ⟨47, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked60 : Certificate.checkMask projection candidates clauses 509787400466948556680485707247562153514772747567810988156225244818418013864391061314502656 401734511064747568885490523085290650630550748445698208825344 cert60 = true := by
  decide +kernel
/-- The coverage subtree at node 62; `checked62` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert62 : Certificate 303 1228 1652 := (.reject ⟨50, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked62 : Certificate.checkMask projection candidates clauses 509787400466948556680485707247963888025837495136696478679310535469048564612836759523328000 1237940039285380274899124224 cert62 = true := by
  decide +kernel
/-- The coverage subtree at node 64; `checked64` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert64 : Certificate 303 1228 1652 := (.reject ⟨890, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked64 : Certificate.checkMask projection candidates clauses 509787400466948556680485707247963888025837495136696478679310536706988603898217034422452224 55213970774324510299478046898216203619608871777363092441300193790394368 cert64 = true := by
  decide +kernel
/-- The coverage subtree at node 66; `checked66` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert66 : Certificate 303 1228 1652 := (.reject ⟨1651, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked66 : Certificate.checkMask projection candidates clauses 509787400466948556735699678022288398325315542034912682298919408484351696339517228212846592 8796093022208 cert66 = true := by
  decide +kernel
/-- The coverage subtree at node 68; `checked68` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert68 : Certificate 303 1228 1652 := (.reject ⟨122, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked68 : Certificate.checkMask projection candidates clauses 509787400466948556735699678022288398325315542034912682298919408484351696339526024305868800 26328072917139296674479506920917608079723773850137277813577744384 cert68 = true := by
  decide +kernel
/-- The coverage subtree at node 70; `checked70` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert70 : Certificate 303 1228 1652 := (.reject ⟨124, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked70 : Certificate.checkMask projection candidates clauses 509787400466948556735699704350361315464612216514419603216527488208125546476803837883613184 2361183241434822606848 cert70 = true := by
  decide +kernel
/-- The coverage subtree at node 72; `checked72` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert72 : Certificate 303 1228 1652 := (.reject ⟨125, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked72 : Certificate.checkMask projection candidates clauses 509787400466948556735699704350361315464612216514419603216527488208127907660045272706220032 348449143727040986586495598010130648530944 cert72 = true := by
  decide +kernel
/-- The coverage subtree at node 74; `checked74` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert74 : Certificate 303 1228 1652 := (.reject ⟨126, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked74 : Certificate.checkMask projection candidates clauses 509787400466948556735699704350361315464612216514768052360254529194714403258055403354750976 1496577676626844588240573268701473812127674924007424 cert74 = true := by
  decide +kernel
/-- The coverage subtree at node 76; `checked76` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert76 : Certificate 303 1228 1652 := (.reject ⟨127, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked76 : Certificate.checkMask projection candidates clauses 509787400466948556735699704350361315466108794191394896948495102463415877070183078278758400 98079714615416886934934209737619787751599303819750539264 cert76 = true := by
  decide +kernel
/-- The coverage subtree at node 78; `checked78` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert78 : Certificate 303 1228 1652 := (.reject ⟨128, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked78 : Certificate.checkMask projection candidates clauses 509787400466948556735699704350361413545823409608281831882704840083203628669486898029297664 100433627766186892221372630771322662657637687111424552206336 cert78 = true := by
  decide +kernel
/-- The coverage subtree at node 80; `checked80` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert80 : Certificate 303 1228 1652 := (.reject ⟨129, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked80 : Certificate.checkMask projection candidates clauses 509787400466948556735699704350461847173589596500503204513476162745861266356598322581504000 27606985387162255149739023449108101809804435888681546220650096895197184 cert80 = true := by
  decide +kernel
/-- The coverage subtree at node 82; `checked82` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert82 : Certificate 303 1228 1652 := (.reject ⟨130, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked82 : Certificate.checkMask projection candidates clauses 509787400466948556763306689737624102323328619949611306323280598634542812577248419476701184 15914343565113172548972231940698266883214596825515126958094847260581103904401068017057792 cert82 = true := by
  decide +kernel
/-- The coverage subtree at node 84; `checked84` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert84 : Certificate 303 1228 1652 := (.reject ⟨160, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked84 : Certificate.checkMask projection candidates clauses 525701744032061729312278921678322369206543216775126433281375445895123916481649487493758976 4398046511104 cert84 = true := by
  decide +kernel
/-- The coverage subtree at node 86; `checked86` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert86 : Certificate 303 1228 1652 := (.reject ⟨162, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked86 : Certificate.checkMask projection candidates clauses 525701744032061729312278921678322369206543216775126433281375445895123916481653885540270080 24519928653854221733733552434404946937899825954937634816 cert86 = true := by
  decide +kernel
/-- The coverage subtree at node 88; `checked88` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert88 : Certificate 303 1228 1652 := (.reject ⟨197, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked88 : Certificate.checkMask projection candidates clauses 525701744032061729312278921678322393726471870629348167014927880300070854381479840477904896 4503599627370496 cert88 = true := by
  decide +kernel
/-- The coverage subtree at node 90; `checked90` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert90 : Certificate 303 1228 1652 := (.reject ⟨198, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked90 : Certificate.checkMask projection candidates clauses 525701744032061729312278921678322393726471870629348167014927880300070854385983440105275392 12259964326927110866866776217202473468949912977468817408 cert90 = true := by
  decide +kernel
/-- The coverage subtree at node 92; `checked92` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert92 : Certificate 303 1228 1652 := (.reject ⟨325, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked92 : Certificate.checkMask projection candidates clauses 525701744032061729312278921678322405986436197556459033881704097502544323335896417574092800 18889465931478580854784 cert92 = true := by
  decide +kernel
/-- The coverage subtree at node 94; `checked94` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert94 : Certificate 303 1228 1652 := (.reject ⟨326, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked94 : Certificate.checkMask projection candidates clauses 525701744032061729312278921678322405986436197556459033881704097502563212801827896154947584 713623846352979940529142984724747568191373312 cert94 = true := by
  decide +kernel
/-- The coverage subtree at node 96; `checked96` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert96 : Certificate 303 1228 1652 := (.reject ⟨327, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked96 : Certificate.checkMask projection candidates clauses 525701744032061729312278921678322405986436198270082880234684038031706197526575464346320896 12855504354071922204335696738729300820177623950262342682411008 cert96 = true := by
  decide +kernel
/-- The coverage subtree at node 98; `checked98` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert98 : Certificate 303 1228 1652 := (.reject ⟨338, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked98 : Certificate.checkMask projection candidates clauses 525701744032061729312278921691177910340508120474418576973413338851883821476837807028731904 9444732965739290427392 cert98 = true := by
  decide +kernel
/-- The coverage subtree at node 100; `checked100` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert100 : Certificate 303 1228 1652 := (.reject ⟨353, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked100 : Certificate.checkMask projection candidates clauses 525701744032061729312278921691177910340508120474418576973413338851893266209803546319159296 5070602400912917605986812821504 cert100 = true := by
  decide +kernel
/-- The coverage subtree at node 102; `checked102` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert102 : Certificate 303 1228 1652 := (.reject ⟨354, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked102 : Certificate.checkMask projection candidates clauses 525701744032061729312278921691177910340508120474418576973418409454294179127409533131980800 2535301200456458802993406410752 cert102 = true := by
  decide +kernel
/-- The coverage subtree at node 104; `checked104` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert104 : Certificate 303 1228 1652 := (.reject ⟨355, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked104 : Certificate.checkMask projection candidates clauses 525701744032061729312278921691177910340508120474418576973420944755494635586212526538391552 158456325028528675187087900672 cert104 = true := by
  decide +kernel
/-- The coverage subtree at node 106; `checked106` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert106 : Certificate 303 1228 1652 := (.reject ⟨356, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked106 : Certificate.checkMask projection candidates clauses 525701744032061729312278921691177910340508120474418576973421103211819664114887713626292224 11417981541647679048466287755595961091061972992 cert106 = true := by
  decide +kernel
/-- The coverage subtree at node 108; `checked108` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert108 : Certificate 303 1228 1652 := (.reject ⟨357, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked108 : Certificate.checkMask projection candidates clauses 525701744032061729312278921691177910340508131892400118621100151678107419710848804688265216 766247770432944429179173513575154591809369561091801088 cert108 = true := by
  decide +kernel
/-- The coverage subtree at node 110; `checked110` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert110 : Certificate 303 1228 1652 := (.reject ⟨136, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked110 : Certificate.checkMask projection candidates clauses 525701744032061729312278921691177911106755902325344547800273665253262011520218365780066304 77371252455336267181195264 cert110 = true := by
  decide +kernel
/-- The coverage subtree at node 112; `checked112` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert112 : Certificate 303 1228 1652 := (.reject ⟨137, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked112 : Certificate.checkMask projection candidates clauses 525701744032061729312278921691177911106755902325344547800273665330633263975554632961261568 154742504910672534362390528 cert112 = true := by
  decide +kernel
/-- The coverage subtree at node 114; `checked114` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert114 : Certificate 303 1228 1652 := (.reject ⟨358, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked114 : Certificate.checkMask projection candidates clauses 525701744032061729312278921691177911106755902325344547800273665485375768886227167323652096 862718293348820473429344482784628181556388621521298319395315527974912 cert114 = true := by
  decide +kernel
/-- The coverage subtree at node 116; `checked116` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert116 : Certificate 303 1228 1652 := (.reject ⟨374, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked116 : Certificate.checkMask projection candidates clauses 525701744032061729313141639984526731580185246808129175981830054106897067205622482851627008 35184372088832 cert116 = true := by
  decide +kernel
/-- The coverage subtree at node 118; `checked118` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert118 : Certificate 303 1228 1652 := (.reject ⟨179, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked118 : Certificate.checkMask projection candidates clauses 525701744032061729313141639984526731580185246808129175981830054106897067205657667223715840 2097152 cert118 = true := by
  decide +kernel
/-- The coverage subtree at node 120; `checked120` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert120 : Certificate 303 1228 1652 := (.reject ⟨180, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked120 : Certificate.checkMask projection candidates clauses 525701744032061729313141639984526731580185246808129175981830054106897067205657667225812992 17179869184 cert120 = true := by
  decide +kernel
/-- The coverage subtree at node 122; `checked122` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert122 : Certificate 303 1228 1652 := (.reject ⟨102, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked122 : Certificate.checkMask projection candidates clauses 525701744032061729313141639984526731580185246808129175981830054106897067205657684405682176 7237005577332262213973186563042994240829374041602535252466099000494570602496 cert122 = true := by
  decide +kernel
/-- The coverage subtree at node 124; `checked124` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert124 : Certificate 303 1228 1652 := (.reject ⟨103, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked124 : Certificate.checkMask projection candidates clauses 525701744032068966318718972246740704766748289802370005355871656642149533304658178976284672 485667223056432267729865476705879726660601709763034880312953102434726071301302124544 cert124 = true := by
  decide +kernel
/-- The coverage subtree at node 126; `checked126` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert126 : Certificate 303 1228 1652 := (.reject ⟨181, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked126 : Certificate.checkMask projection candidates clauses 525702229699292022750986702112217410646474950404079768390751969595251968030729480278409216 2417851639229258349412352 cert126 = true := by
  decide +kernel
/-- The coverage subtree at node 128; `checked128` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert128 : Certificate 303 1228 1652 := (.reject ⟨200, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked128 : Certificate.checkMask projection candidates clauses 525702229699292022750986702112217410646474950404079768390751969597669819669958738627821568 3213876088517980551083924184682325205044405987565585670602752 cert128 = true := by
  decide +kernel
/-- The coverage subtree at node 130; `checked130` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert130 : Certificate 303 1228 1652 := (.reject ⟨379, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked130 : Certificate.checkMask projection candidates clauses 525702229699292022750986702115431286734992930955163692575434294802714225657524324298424320 281474976710656 cert130 = true := by
  decide +kernel
/-- The coverage subtree at node 132; `checked132` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert132 : Certificate 303 1228 1652 := (.reject ⟨191, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked132 : Certificate.checkMask projection candidates clauses 525702229699292022750986702115431286734992930955163692575434294802714225657805799275134976 105312291668557186697918027683670432318895095400549111254310977536 cert132 = true := by
  decide +kernel
/-- The coverage subtree at node 134; `checked134` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert134 : Certificate 303 1228 1652 := (.reject ⟨194, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked134 : Certificate.checkMask projection candidates clauses 525702229699292022750986807427722955292179628873191376245866613697809626206917053586112512 1298074214633706907132624082305024 cert134 = true := by
  decide +kernel
/-- The coverage subtree at node 136; `checked136` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert136 : Certificate 303 1228 1652 := (.reject ⟨201, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked136 : Certificate.checkMask projection candidates clauses 525702229699292022750986807427722955292179628873191376247164687912443333114049677668417536 52656145834278593348959013841835216159447547700274555627155488768 cert136 = true := by
  decide +kernel
/-- The coverage subtree at node 139; `checked139` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert139 : Certificate 303 1228 1652 := (.reject ⟨431, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked139 : Certificate.checkMask projection candidates clauses 525702229699292022750986860083868789570772977832205218082380847359991033388605304823906304 38685626371783321666453504 cert139 = true := by
  decide +kernel
/-- The coverage subtree at node 141; `checked141` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert141 : Certificate 303 1228 1652 := (.reject ⟨189, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked141 : Certificate.checkMask projection candidates clauses 525702229699292022750986860083868789570772977832205218082380847359991033532720492899762176 38723405159531090752307200 cert141 = true := by
  decide +kernel
/-- The coverage subtree at node 143; `checked143` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert143 : Certificate 303 1228 1652 := (.reject ⟨267, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked143 : Certificate.checkMask projection candidates clauses 525702229699292022750986860083868789570772977832205218082380847360028812464583450061471744 7957171782556586274486115970349133441607298412757563479047423668976178179868667599126528 cert143 = true := by
  decide +kernel
/-- The coverage subtree at node 145; `checked145` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert145 : Certificate 303 1228 1652 := (.reject ⟨440, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked145 : Certificate.checkMask projection candidates clauses 533659401481848609025472976054217923012380276244962781561428270990319364416783984070000640 38685626263696930609561600 cert145 = true := by
  decide +kernel
/-- The coverage subtree at node 147; `checked147` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert147 : Certificate 303 1228 1652 := (.reject ⟨251, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked147 : Certificate.checkMask projection candidates clauses 533659401481848609025472976054217923012380276244962781561428270990319364452812781088964608 2514565704798428683388846080 cert147 = true := by
  decide +kernel
/-- The coverage subtree at node 149; `checked149` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert149 : Certificate 303 1228 1652 := (.reject ⟨252, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked149 : Certificate.checkMask projection candidates clauses 533659401481848609025472976054217923012380276244962781561428273466199443023573330887213056 162259315514839591059711600885760 cert149 = true := by
  decide +kernel
/-- The coverage subtree at node 151; `checked151` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert151 : Certificate 303 1228 1652 := (.reject ⟨153, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked151 : Certificate.checkMask projection candidates clauses 533659401481848609025472976054217923012380276244962781561590532743028656386964908897501184 38685626227668134664339456 cert151 = true := by
  decide +kernel
/-- The coverage subtree at node 153; `checked153` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert153 : Certificate 303 1228 1652 := (.reject ⟨60, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked153 : Certificate.checkMask projection candidates clauses 533659401481848609025472976054217923012380276244962781561590532743028656386964909971243008 38685626227668137885564928 cert153 = true := by
  decide +kernel
/-- The coverage subtree at node 155; `checked155` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert155 : Certificate 303 1228 1652 := (.reject ⟨93, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked155 : Certificate.checkMask projection candidates clauses 533659401481848609025472976054217923012380276244962781561590532743028656386964914266210304 38685626227668134127468544 cert155 = true := by
  decide +kernel
/-- The coverage subtree at node 157; `checked157` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert157 : Certificate 303 1228 1652 := (.reject ⟨92, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked157 : Certificate.checkMask projection candidates clauses 533659401481848609025472976054217923012380276244962781561590532743028656386964914803081216 38685626227668133598986240 cert157 = true := by
  decide +kernel
/-- The coverage subtree at node 159; `checked159` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert159 : Certificate 303 1228 1652 := (.reject ⟨94, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked159 : Certificate.checkMask projection candidates clauses 533659401481848609025472976054217923012380276244962781561590532743028656386964914811469824 39290089137475448177950720 cert159 = true := by
  decide +kernel
/-- The coverage subtree at node 161; `checked161` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert161 : Certificate 303 1228 1652 := (.reject ⟨148, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked161 : Certificate.checkMask projection candidates clauses 533659401481848609025472976054217923012380276244962781561590532743633119296772229398822912 127314748520905380391777855525586135065716774604121015664758778123334457462876677727059968 cert161 = true := by
  decide +kernel
/-- The coverage subtree at node 164; `checked164` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert164 : Certificate 303 1228 1652 := (.reject ⟨253, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked164 : Certificate.checkMask projection candidates clauses 660974150002753989417250831579804058078097050849083797226349310828281950531980773535285248 6427752177035961102167848369364650448774438205051104745488384 cert164 = true := by
  decide +kernel
/-- The coverage subtree at node 166; `checked166` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert166 : Certificate 303 1228 1652 := (.reject ⟨462, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked166 : Certificate.checkMask projection candidates clauses 660974150002753989417250831586231810255133011951251645595713961238370762507111944876490752 248661618204893321077691124073410420050228075398673858720232027132205978426200092049408 cert166 = true := by
  decide +kernel
/-- The coverage subtree at node 168; `checked168` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert168 : Certificate 303 1228 1652 := (.reject ⟨530, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked168 : Certificate.checkMask projection candidates clauses 661222811620958882738328522710305220675183240026650319454434193226817342255618211564257280 3291009114642412084309938365114701010004157357497079660101500928 cert168 = true := by
  decide +kernel
/-- The coverage subtree at node 170; `checked170` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert170 : Certificate 303 1228 1652 := (.reject ⟨531, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked170 : Certificate.checkMask projection candidates clauses 661222811620958882738328526001314335317595324336588684569135203192289073522777938261475328 1725436586697640946858688965569256363112777281728222868710564460232704 cert170 = true := by
  decide +kernel
/-- The coverage subtree at node 172; `checked172` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert172 : Certificate 303 1228 1652 := (.reject ⟨538, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked172 : Certificate.checkMask projection candidates clauses 661222811620958882740053962588011976264454013302157940932247980435331670161568569317425152 124330809102446660538845562036705210025114037699336929360116032908916104173066748166144 cert172 = true := by
  decide +kernel
/-- The coverage subtree at node 175; `checked175` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert175 : Certificate 303 1228 1652 := (.reject ⟨657, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked175 : Certificate.checkMask projection candidates clauses 661347142430061329400592808150048681474479127339857277861608096429554960035821702661308416 5575186299632655824069555798082092500254720 cert175 = true := by
  decide +kernel
/-- The coverage subtree at node 177; `checked177` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert177 : Certificate 303 1228 1652 := (.reject ⟨658, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked177 : Certificate.checkMask projection candidates clauses 661347142430061329400592808150048681474479127345432464161240752214938889603983793037803520 696898287454082011858617425940263420821504 cert177 = true := by
  decide +kernel
/-- The coverage subtree at node 179; `checked179` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert179 : Certificate 303 1228 1652 := (.reject ⟨659, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked179 : Certificate.checkMask projection candidates clauses 661347142430061329400592808150048681474479127346129362448694834188111880800004054334865408 42535295865155993559151745931094786048 cert179 = true := by
  decide +kernel
/-- The coverage subtree at node 181; `checked181` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert181 : Certificate 303 1228 1652 := (.reject ⟨662, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked181 : Certificate.checkMask projection candidates clauses 661347142430061329400592808150048681474479127346129404983990699305419813721829983305891840 44601490397061246321757062775216725135720448 cert181 = true := by
  decide +kernel
/-- The coverage subtree at node 183; `checked183` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert183 : Certificate 303 1228 1652 := (.reject ⟨673, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked183 : Certificate.checkMask projection candidates clauses 661347142430061329400592808150048681474479127390730895381051945588491250267126706317852672 22300745198530623180221344502568363629740032 cert183 = true := by
  decide +kernel
/-- The coverage subtree at node 185; `checked185` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert185 : Certificate 303 1228 1652 := (.reject ⟨672, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked185 : Certificate.checkMask projection candidates clauses 661347142430061329400592808150048681474479127413031640579582568730026968539775067823833088 38685626229920036483497984 cert185 = true := by
  decide +kernel
/-- The coverage subtree at node 187; `checked187` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert187 : Certificate 303 1228 1652 := (.reject ⟨686, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked187 : Certificate.checkMask projection candidates clauses 661347142430061329400592808150048681474479127413031640579582568730026968539775102183571456 38685628535763011337453568 cert187 = true := by
  decide +kernel
/-- The coverage subtree at node 189; `checked189` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert189 : Certificate 303 1228 1652 := (.reject ⟨714, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked189 : Certificate.checkMask projection candidates clauses 661347142430061329400592808150048681474479127413031640579582568730026970845618111397265408 38685626247934400633241600 cert189 = true := by
  decide +kernel
/-- The coverage subtree at node 191; `checked191` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert191 : Certificate 303 1228 1652 := (.reject ⟨776, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked191 : Certificate.checkMask projection candidates clauses 661347142430061329400592808150048681474479127413031640579582568730026970863632509906747392 39894552049534631298465792 cert191 = true := by
  decide +kernel
/-- The coverage subtree at node 193; `checked193` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert193 : Certificate 303 1228 1652 := (.reject ⟨377, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked193 : Certificate.checkMask projection candidates clauses 661347142430061329400592808150048681474479127413031640579582568731235896683247139081453568 40564857892929570767896626331648 cert193 = true := by
  decide +kernel
/-- The coverage subtree at node 195; `checked195` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert195 : Certificate 303 1228 1652 := (.reject ⟨378, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked195 : Certificate.checkMask projection candidates clauses 661347142430061329400592808150048681474479127413031640579623133550443200024095033584025600 107839786668602559178668060348078522694548616375788519844416564756480 cert195 = true := by
  decide +kernel
/-- The coverage subtree at node 197; `checked197` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert197 : Certificate 303 1228 1652 := (.reject ⟨514, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked197 : Certificate.checkMask projection candidates clauses 661347142430061329400700647936717284033657795473379719102317682128133362314019448025022464 38685626229920002123760640 cert197 = true := by
  decide +kernel
/-- The coverage subtree at node 199; `checked199` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert199 : Certificate 303 1228 1652 := (.reject ⟨37, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked199 : Certificate.checkMask projection candidates clauses 661347142430061329400700647936717284033657795473379719102317682128133362314019448025023488 38685626229920002123760128 cert199 = true := by
  decide +kernel
/-- The coverage subtree at node 201; `checked201` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert201 : Certificate 303 1228 1652 := (.reject ⟨36, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked201 : Certificate.checkMask projection candidates clauses 661347142430061329400700647936717284033657795473379719102317682128133362314019448025024000 38685626229920002123761664 cert201 = true := by
  decide +kernel
/-- The coverage subtree at node 203; `checked203` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert203 : Certificate 303 1228 1652 := (.reject ⟨38, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked203 : Certificate.checkMask projection candidates clauses 661347142430061329400700647936717284033657795473379719102317682128133362314019448025026048 38685626229920002123763712 cert203 = true := by
  decide +kernel
/-- The coverage subtree at node 205; `checked205` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert205 : Certificate 303 1228 1652 := (.reject ⟨39, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked205 : Certificate.checkMask projection candidates clauses 661347142430061329400700647936717284033657795473379719102317682128133362314019448025030144 38685626229920002123767808 cert205 = true := by
  decide +kernel
/-- The coverage subtree at node 207; `checked207` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert207 : Certificate 303 1228 1652 := (.reject ⟨515, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked207 : Certificate.checkMask projection candidates clauses 661347142430061329400700647936717284033657795473379719102317682128133362314019448025038336 38685663123408149542862848 cert207 = true := by
  decide +kernel
/-- The coverage subtree at node 209; `checked209` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert209 : Certificate 303 1228 1652 := (.reject ⟨518, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked209 : Certificate.checkMask projection candidates clauses 661347142430061329400700647936717284033657795473379719102317682128133399207507595444141568 1989292945639146568621528992587283360401824603189390869761855946258264217970135625891840 cert209 = true := by
  decide +kernel
/-- The coverage subtree at node 211; `checked211` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert211 : Certificate 303 1228 1652 := (.reject ⟨519, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked211 : Certificate.checkMask projection candidates clauses 663336435375700475969322176929304567394059620076569109972079538035706037195557728946273792 254629497041810760783555711051172270131433549208242031329517556207983288700337090396684288 cert211 = true := by
  decide +kernel
/-- The coverage subtree at node 213; `checked213` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert213 : Certificate 303 1228 1652 := (.reject ⟨521, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked213 : Certificate.checkMask projection candidates clauses 917965932417511236752877887980476837525493169284811141301597094205003699665974817219198464 5192296897220453858450498452979712 cert213 = true := by
  decide +kernel
/-- The coverage subtree at node 215; `checked215` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert215 : Certificate 303 1228 1652 := (.reject ⟨778, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked215 : Certificate.checkMask projection candidates clauses 917965932417511236752877887980476837525493169284811141306789391063538527294505313548418560 680564733841915612552979134865660182528 cert215 = true := by
  decide +kernel
/-- The coverage subtree at node 217; `checked217` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert217 : Certificate 303 1228 1652 := (.reject ⟨590, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked217 : Certificate.checkMask projection candidates clauses 917965932417511236752877887980476837525493169284811821871523232940465454043720177084841472 1606938044258990275541962092341162641207829223702794959060992 cert217 = true := by
  decide +kernel
/-- The coverage subtree at node 219; `checked219` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert219 : Certificate 303 1228 1652 := (.reject ⟨199, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked219 : Certificate.checkMask projection candidates clauses 917965932417511236752877887982083775569752159560353783963864395542987657037502969920142848 803469022129495137770981046170581339946727726811398541410304 cert219 = true := by
  decide +kernel
/-- The coverage subtree at node 221; `checked221` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert221 : Certificate 303 1228 1652 := (.reject ⟨593, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked221 : Certificate.checkMask projection candidates clauses 917965932417511236752877887982887244591881654698124765010034976844248758534394366337793536 38685626230060739612114944 cert221 = true := by
  decide +kernel
/-- The coverage subtree at node 223; `checked223` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert223 : Certificate 303 1228 1652 := (.reject ⟨196, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked223 : Certificate.checkMask projection candidates clauses 917965932417511236752877887982887244591881654698124765010034976844248758534535103826148864 38685626229990370867937280 cert223 = true := by
  decide +kernel
/-- The coverage subtree at node 225; `checked225` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert225 : Certificate 303 1228 1652 := (.reject ⟨594, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked225 : Certificate.checkMask projection candidates clauses 917965932417511236752877887982887244591881654698124765010034976844248758534605472570326528 85070591730273301492073571860065812480 cert225 = true := by
  decide +kernel
/-- The coverage subtree at node 227; `checked227` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert227 : Certificate 303 1228 1652 := (.reject ⟨573, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked227 : Certificate.checkMask projection candidates clauses 917965932417511236752877887982887244591881654698124850080626707078864624378257330512379392 38685626229921101635387392 cert227 = true := by
  decide +kernel
/-- The coverage subtree at node 229; `checked229` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert229 : Certificate 303 1228 1652 := (.reject ⟨111, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked229 : Certificate.checkMask projection candidates clauses 917965932417511236752877887982887244591881654698124850080626707078864624378258430024007168 38685626229920551879573504 cert229 = true := by
  decide +kernel
/-- The coverage subtree at node 231; `checked231` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert231 : Certificate 303 1228 1652 := (.reject ⟨779, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked231 : Certificate.checkMask projection candidates clauses 917965932417511236752877887982887244591881654698124850080626707078864624378258979779821056 11692013098647223345629517347356494077249584103424 cert231 = true := by
  decide +kernel
/-- The coverage subtree at node 233; `checked233` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert233 : Certificate 303 1228 1652 := (.reject ⟨748, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked233 : Certificate.checkMask projection candidates clauses 917965932417511236752877887982887244591893346711223497303972336557526354642416227240164864 748288838313422294120286673036363135983839585763328 cert233 = true := by
  decide +kernel
/-- The coverage subtree at node 235; `checked235` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert235 : Certificate 303 1228 1652 := (.reject ⟨780, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked235 : Certificate.checkMask projection candidates clauses 917965932417511236752877887982887244592641635549536919598092623191877091548480064702168576 1532495540865888858358347027188994809848659124307361792 cert235 = true := by
  decide +kernel
/-- The coverage subtree at node 237; `checked237` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert237 : Certificate 303 1228 1652 := (.reject ⟨783, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked237 : Certificate.checkMask projection candidates clauses 917965932417511236752877887982887246125137176415425777956439650342186275167219186885770752 25711008708143844408671393477458601679040874130444687488581632 cert237 = true := by
  decide +kernel
/-- The coverage subtree at node 239; `checked239` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert239 : Certificate 303 1228 1652 := (.reject ⟨785, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked239 : Certificate.checkMask projection candidates clauses 917965932417511236752877888008598254833281020824097171433898251982541523067743872250592768 220855883097298041197912187592864814478435487148137995995120777285337088 cert239 = true := by
  decide +kernel
/-- The coverage subtree at node 241; `checked241` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert241 : Certificate 303 1228 1652 := (.reject ⟨268, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked241 : Certificate.checkMask projection candidates clauses 917965932417511236973733771105896296031193208416961985912333739091993892832944647412170240 6739986666787659948666753771754907668409324791261373040278026321920 cert241 = true := by
  decide +kernel
/-- The coverage subtree at node 243; `checked243` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert243 : Certificate 303 1228 1652 := (.reject ⟨475, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked243 : Certificate.checkMask projection candidates clauses 917965932417511236973740511092563083691141875170733740820002148378099527976064923314732544 38685626806380754427183104 cert243 = true := by
  decide +kernel
/-- The coverage subtree at node 245; `checked245` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert245 : Certificate 303 1228 1652 := (.reject ⟨275, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked245 : Certificate.checkMask projection candidates clauses 917965932417511236973740511092563083691141875170733740820002148378099528552525675618156032 3978585891278293137243057985174566720803649206378781739523711853830902206020269128024064 cert245 = true := by
  decide +kernel
/-- The coverage subtree at node 247; `checked247` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert247 : Certificate 303 1228 1652 := (.reject ⟨786, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked247 : Certificate.checkMask projection candidates clauses 921944518308789530110983569077737650411945524377112522559525860193244804528625942622420480 1852673427797059126777135760139006525652319754650249063316947574046612197998592 cert247 = true := by
  decide +kernel
/-- The coverage subtree at node 249; `checked249` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert249 : Certificate 303 1228 1652 := (.reject ⟨826, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked249 : Certificate.checkMask projection candidates clauses 921944518310642203538780628204514786172084530902764842314176109217876125872752552696659456 51422017416287688817342786954917203319396122030969372853403648 cert249 = true := by
  decide +kernel
/-- The coverage subtree at node 251; `checked251` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert251 : Certificate 303 1228 1652 := (.reject ⟨830, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked251 : Certificate.checkMask projection candidates clauses 921944518310642203538780628255936803588372219720107629269093312498586621673801923426303488 649037146002479683486314164912128 cert251 = true := by
  decide +kernel
/-- The coverage subtree at node 253; `checked253` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert253 : Certificate 303 1228 1652 := (.reject ⟨536, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked253 : Certificate.checkMask projection candidates clauses 921944518310642203538780628255936803588372219720107629269742349605903475127368235467456000 14474011154664524427946373126085988481658748083205109190558427920991264964608 cert253 = true := by
  decide +kernel
/-- The coverage subtree at node 255; `checked255` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert255 : Certificate 303 1228 1652 := (.reject ⟨537, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked255 : Certificate.checkMask projection candidates clauses 921944518310656677549935292780364749961498305708589288017825554676408407325369224608660992 324518592344052956703158144335872 cert255 = true := by
  decide +kernel
/-- The coverage subtree at node 257; `checked257` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert257 : Certificate 303 1228 1652 := (.reject ⟨831, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked257 : Certificate.checkMask projection candidates clauses 921944518310656677549935292780364749961498305708589288018150073230066834052152380629237248 13803492693581127574869511724554050904902217983026399340245050571358208 cert257 = true := by
  decide +kernel
/-- The coverage subtree at node 259; `checked259` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert259 : Certificate 303 1228 1652 := (.reject ⟨874, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked259 : Certificate.checkMask projection candidates clauses 921944518310656677563738785473945877536367817433143338923052291174407607162477429076835840 1427247692705959881096971595679415138506506240 cert259 = true := by
  decide +kernel
/-- The coverage subtree at node 261; `checked261` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert261 : Certificate 303 1228 1652 := (.reject ⟨688, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked261 : Certificate.checkMask projection candidates clauses 921944518310656677563738785473945877536367818860391031629012172232693576611972565459582464 383123885216472214589586756826262922134604782669660160 cert261 = true := by
  decide +kernel
/-- The coverage subtree at node 263; `checked263` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert263 : Certificate 303 1228 1652 := (.reject ⟨691, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked263 : Certificate.checkMask projection candidates clauses 921944518310656677563738785473945877919491704076863246218598929020270872516657346005483008 50216813883093446110686315385661370014445073475714399862784 cert263 = true := by
  decide +kernel
/-- The coverage subtree at node 265; `checked265` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert265 : Certificate 303 1228 1652 := (.reject ⟨694, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked265 : Certificate.checkMask projection candidates clauses 921944518310656677563738785473996094733374797522973932533984590351599691360213058281586176 340282366920977149089604527433891971072 cert265 = true := by
  decide +kernel
/-- The coverage subtree at node 267; `checked267` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert267 : Certificate 303 1228 1652 := (.reject ⟨585, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked267 : Certificate.checkMask projection candidates clauses 921944518310656677563738785473996094733374797522974272816351511290063154734820490049797632 38685921377825181476585472 cert267 = true := by
  decide +kernel
/-- The coverage subtree at node 269; `checked269` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert269 : Certificate 303 1228 1652 := (.reject ⟨589, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked269 : Certificate.checkMask projection candidates clauses 921944518310656677563738785473996094733374797522974272816351511290063449882725669402623488 1361129467683792539479728349729196605440 cert269 = true := by
  decide +kernel
/-- The coverage subtree at node 271; `checked271` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert271 : Certificate 303 1228 1652 := (.reject ⟨678, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked271 : Certificate.checkMask projection candidates clauses 921944518310656677563738785473996094733374797522975633945819195043917303381155396475469312 57896044618658097711785492504343953926634992332820320705355021923958688579584 cert271 = true := by
  decide +kernel
/-- The coverage subtree at node 273; `checked273` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert273 : Certificate 303 1228 1652 := (.reject ⟨774, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked273 : Certificate.checkMask projection candidates clauses 921944518310714573608357443571707880225879141476902268938152015325937032173159353040289280 191561942608236107294793378432474274182262392396709888 cert273 = true := by
  decide +kernel
/-- The coverage subtree at node 275; `checked275` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert275 : Certificate 303 1228 1652 := (.reject ⟨775, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked275 : Certificate.checkMask projection candidates clauses 921944518310714573608357443571707880417441084085138376232945393719725680125501743313239552 926336713898529563388567880069503262826159877325124551001286901983307160879104 cert275 = true := by
  decide +kernel
/-- The coverage subtree at node 277; `checked277` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert277 : Certificate 303 1228 1652 := (.reject ⟨883, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked277 : Certificate.checkMask projection candidates clauses 921944518311640910322255973135096448297510587347964536110270518232041340797565048350359040 231584178474632390847141970017375815706539969331281166764541397935828383039488 cert277 = true := by
  decide +kernel
/-- The coverage subtree at node 279; `checked279` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert279 : Certificate 303 1228 1652 := (.reject ⟨897, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked279 : Certificate.checkMask projection candidates clauses 921944518311872494500730605525943590267527963163671076079601799360120255965580874609638912 10384593755755281486980994782199808 cert279 = true := by
  decide +kernel
/-- The coverage subtree at node 281; `checked281` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert281 : Certificate 303 1228 1652 := (.reject ⟨926, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked281 : Certificate.checkMask projection candidates clauses 921944518311872494500730605525943590267527963163671076089986393077189911222641867268079104 3450873173395281893717377931138512726225554524770819507501264235659264 cert281 = true := by
  decide +kernel
/-- The coverage subtree at node 283; `checked283` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert283 : Certificate 303 1228 1652 := (.reject ⟨928, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked283 : Certificate.checkMask projection candidates clauses 921944518311872494504181478699338872161245341094809588816211947563275104500223129379978752 102844034832575377634685573909834406600106617832018743583047680 cert283 = true := by
  decide +kernel
/-- The coverage subtree at node 285; `checked285` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert285 : Certificate 303 1228 1652 := (.reject ⟨941, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked285 : Certificate.checkMask projection candidates clauses 921944518311872494504181478802182906993820718729495162726046354124696096102321870839266816 3064991081731777716716694054339303993467398246490963968 cert285 = true := by
  decide +kernel
/-- The coverage subtree at node 287; `checked287` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert287 : Certificate 303 1228 1652 := (.reject ⟨949, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked287 : Certificate.checkMask projection candidates clauses 921944518311872494504181478802182910058811800461272879442740408425314463339800115206471168 215679573337205118357336120696157045389097194065950809768831005753344 cert287 = true := by
  decide +kernel
/-- The coverage subtree at node 289; `checked289` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert289 : Certificate 303 1228 1652 := (.reject ⟨997, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked289 : Certificate.checkMask projection candidates clauses 921944518311872494504397158375520115177169136581969036488129505580694787919648944088464896 38685635453292038978535424 cert289 = true := by
  decide +kernel
/-- The coverage subtree at node 291; `checked291` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert291 : Certificate 303 1228 1652 := (.reject ⟨299, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked291 : Certificate.checkMask projection candidates clauses 921944518311872494504397158375520115177169136581969036488129505580694797143020980943240704 38685644676664075833311232 cert291 = true := by
  decide +kernel
/-- The coverage subtree at node 293; `checked293` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert293 : Certificate 303 1228 1652 := (.reject ⟨300, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked293 : Certificate.checkMask projection candidates clauses 921944518311872494504397158375520115177169136581969036488129505580694815589765054652792320 441711766194596082395824375185729628956870974257590365760321552446914560 cert293 = true := by
  decide +kernel
/-- The coverage subtree at node 295; `checked295` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert295 : Certificate 303 1228 1652 := (.reject ⟨304, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked295 : Certificate.checkMask projection candidates clauses 921944518311872494946108924570116197572993511767698665445000479799599555120166604975947264 2722258935367546393333226779456269451264 cert295 = true := by
  decide +kernel
/-- The coverage subtree at node 297; `checked297` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert297 : Certificate 303 1228 1652 := (.reject ⟨305, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked297 : Certificate.checkMask projection candidates clauses 921944518311872494946108924570116197572993511767701387703935847307307262117026059121638912 883423532389192164791648750371459257913741948476495105290723102770069504 cert297 = true := by
  decide +kernel
/-- The coverage subtree at node 299; `checked299` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert299 : Certificate 303 1228 1652 := (.reject ⟨597, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked299 : Certificate.checkMask projection candidates clauses 921944518311872495829532456959308362364642262139160645617677795745116741177829159767948800 38686216525730360829411328 cert299 = true := by
  decide +kernel
/-- The coverage subtree at node 301; `checked301` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert301 : Certificate 303 1228 1652 := (.reject ⟨939, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked301 : Certificate.checkMask projection candidates clauses 921944518311872495829532456959308362364642262139160645617677795745117331473639518473600512 38685626229920002123759680 cert301 = true := by
  decide +kernel
/-- The coverage subtree at node 303; `checked303` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert303 : Certificate 303 1228 1652 := (.reject ⟨940, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked303 : Certificate.checkMask projection candidates clauses 921944518311872495829532456959308362364642262139160645617677795745117331473639518473600576 38685626301977596161687552 cert303 = true := by
  decide +kernel
/-- The coverage subtree at node 305; `checked305` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert305 : Certificate 303 1228 1652 := (.reject ⟨944, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked305 : Certificate.checkMask projection candidates clauses 921944518311872495829532456959308362364642262139160645617677795745117331545697112511528512 38685626229920002123759648 cert305 = true := by
  decide +kernel
/-- The coverage subtree at node 307; `checked307` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert307 : Certificate 303 1228 1652 := (.reject ⟨945, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked307 : Certificate.checkMask projection candidates clauses 921944518311872495829532456959308362364642262139160645617677795745117331545697112511528544 3533694129556768659166595001485837031654967793789923542473132404708999168 cert307 = true := by
  decide +kernel
/-- The coverage subtree at node 309; `checked309` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert309 : Certificate 303 1228 1652 := (.reject ⟨998, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked309 : Certificate.checkMask projection candidates clauses 921944518311872499363226586516077021531237263624997677272645589496355247788909515096768096 38685700016896296961966080 cert309 = true := by
  decide +kernel
/-- The coverage subtree at node 311; `checked311` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert311 : Certificate 303 1228 1652 := (.reject ⟨1015, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked311 : Certificate.checkMask projection candidates clauses 921944518311872499363226586516077021531237263624997677272645589496355321575885809934974560 14821387422376473014217086081112052205218558037201992235736196982932882717671424 cert311 = true := by
  decide +kernel
/-- The coverage subtree at node 313; `checked313` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert313 : Certificate 303 1228 1652 := (.reject ⟨1045, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked313 : Certificate.checkMask projection candidates clauses 921944518326693886785603059530294107612349315830216235309847581693405892328898690528886368 1766847064778384329583297500742918515827483896914304584351526203416379392 cert313 = true := by
  decide +kernel
/-- The coverage subtree at node 315; `checked315` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert315 : Certificate 303 1228 1652 := (.reject ⟨1057, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked315 : Certificate.checkMask projection candidates clauses 921944518326693888552450124308678437195646816573134751137331478569024850450504891821506144 110427941548649020598956093796432407239217743593411811112520389704548352 cert315 = true := by
  decide +kernel
/-- The coverage subtree at node 317; `checked317` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert317 : Certificate 303 1228 1652 := (.reject ⟨1066, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked317 : Certificate.checkMask projection candidates clauses 921944518326693888662878065857327457794602910369567158376549222123751035333105279402294880 23945242826029513411849172337909207223962800907878400 cert317 = true := by
  decide +kernel
/-- The coverage subtree at node 319; `checked319` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert319 : Certificate 303 1228 1652 := (.reject ⟨766, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked319 : Certificate.checkMask projection candidates clauses 921944518326693888662878065857327457818548153195596671788398394422974616327148078186413664 38685626229920002123759617 cert319 = true := by
  decide +kernel
/-- The coverage subtree at node 321; `checked321` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert321 : Certificate 303 1228 1652 := (.reject ⟨0, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked321 : Certificate.checkMask projection candidates clauses 921944518326693888662878065857327457818548153195596671788398394422974616327148078186413665 904625697166532776746648320380374280103671755200355592184492295063945084928 cert321 = true := by
  decide +kernel
/-- The coverage subtree at node 323; `checked323` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert323 : Certificate 303 1228 1652 := (.reject ⟨1104, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked323 : Certificate.checkMask projection candidates clauses 921944518326694793288575232390104204466868533569876775460153594739881174589523140007738977 95780971304118053647396689235579950206091197260234752 cert323 = true := by
  decide +kernel
/-- The coverage subtree at node 325; `checked325` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert325 : Certificate 303 1228 1652 := (.reject ⟨1126, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked325 : Certificate.checkMask projection candidates clauses 921944518326694793288575232390104204562649504873994829107550283936775498565694335144214113 2596148467953040044185250288369664 cert325 = true := by
  decide +kernel
/-- The coverage subtree at node 327; `checked327` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert327 : Certificate 303 1228 1652 := (.reject ⟨1128, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked327 : Certificate.checkMask projection candidates clauses 921944518326694793288575232390104204562649504873994829110146432366042912379959583308824161 431359146674410236714672241392314090778194349446275389617659887747072 cert327 = true := by
  decide +kernel
/-- The coverage subtree at node 335; `checked335` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert335 : Certificate 303 1228 1652 := (.reject ⟨66, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked335 : Certificate.checkMask projection candidates clauses 921944518326694793289006591536778614799364177115387143200924626676803561539657241072811617 7410693711192448998775285328023942823738403907376692002688589545752256615350528 cert335 = true := by
  decide +kernel
/-- The coverage subtree at node 338; `checked338` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert338 : Certificate 303 1228 1652 := (.reject ⟨95, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked338 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217379024092769 7410693711189079005441891498049609446852526453542487359635771974192120828330240 cert338 = true := by
  decide +kernel
/-- The coverage subtree at node 357; `checked357` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert357 : Certificate 303 1228 1652 := (.reject ⟨434, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked357 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 30361612134738206022952305592395056676839885935034457263735799190157457650419319168 cert357 = true := by
  decide +kernel
/-- The coverage subtree at node 366; `checked366` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert366 : Certificate 303 1228 1652 := (.reject ⟨652, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked366 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657089633 1018518018529318346229378131938688956860825625304310850790767082520628549114715771041563008 cert366 = true := by
  decide +kernel
/-- The coverage subtree at node 368; `checked368` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert368 : Certificate 303 1228 1652 := (.reject ⟨58, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked368 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657351777 1018518018529318346229378131938688956860825625304310850790767082520628549114715771041825152 cert368 = true := by
  decide +kernel
/-- The coverage subtree at node 397; `checked397` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert397 : Certificate 303 1228 1652 := (.reject ⟨1577, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked397 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 7129632928999138996416042583869367906423359486145498797169643473321200804297943436525388160 cert397 = true := by
  decide +kernel
/-- The coverage subtree at node 399; `checked399` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert399 : Certificate 303 1228 1652 := (.reject ⟨145, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked399 : Certificate.checkMask projection candidates clauses 4996016470995666965825901338348868330732275297824145543194687662587272945098803758024670817 3055560976330166823879151207050611584320422698813626295980439324348995446827757965426114944 cert399 = true := by
  decide +kernel
/-- The coverage subtree at node 401; `checked401` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert401 : Certificate 303 1228 1652 := (.reject ⟨1625, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked401 : Certificate.checkMask projection candidates clauses 4996016470995666965825901338348868330732275297824145543277764412323830187155291699292192353 11203704881668111168952933960688124228526296273477371298441924372029963403824616848892182912 cert401 = true := by
  decide +kernel
/-- The coverage subtree at node 421; `checked421` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert421 : Certificate 303 1228 1652 := (.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨271, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨0, of_decide_eq_true rfl⟩)
(.accept ⟨1, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨9, of_decide_eq_true rfl⟩)
(.accept ⟨10, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨18, of_decide_eq_true rfl⟩)
(.accept ⟨19, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨27, of_decide_eq_true rfl⟩)
(.accept ⟨28, of_decide_eq_true rfl⟩))))
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨36, of_decide_eq_true rfl⟩)
(.accept ⟨37, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨45, of_decide_eq_true rfl⟩)
(.accept ⟨46, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨54, of_decide_eq_true rfl⟩)
(.accept ⟨55, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨63, of_decide_eq_true rfl⟩)
(.accept ⟨64, of_decide_eq_true rfl⟩)))))
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨99, of_decide_eq_true rfl⟩)
(.accept ⟨100, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨108, of_decide_eq_true rfl⟩)
(.accept ⟨109, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨117, of_decide_eq_true rfl⟩)
(.accept ⟨118, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨126, of_decide_eq_true rfl⟩)
(.accept ⟨127, of_decide_eq_true rfl⟩))))
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨135, of_decide_eq_true rfl⟩)
(.accept ⟨136, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨144, of_decide_eq_true rfl⟩)
(.accept ⟨145, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨153, of_decide_eq_true rfl⟩)
(.accept ⟨154, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨162, of_decide_eq_true rfl⟩)
(.accept ⟨163, of_decide_eq_true rfl⟩))))))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨198, of_decide_eq_true rfl⟩)
(.accept ⟨199, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨207, of_decide_eq_true rfl⟩)
(.accept ⟨208, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨216, of_decide_eq_true rfl⟩)
(.accept ⟨217, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨225, of_decide_eq_true rfl⟩)
(.accept ⟨226, of_decide_eq_true rfl⟩))))
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨234, of_decide_eq_true rfl⟩)
(.accept ⟨235, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨243, of_decide_eq_true rfl⟩)
(.accept ⟨244, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨252, of_decide_eq_true rfl⟩)
(.accept ⟨253, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨261, of_decide_eq_true rfl⟩)
(.accept ⟨262, of_decide_eq_true rfl⟩)))))
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨297, of_decide_eq_true rfl⟩)
(.accept ⟨298, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨306, of_decide_eq_true rfl⟩)
(.accept ⟨307, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨315, of_decide_eq_true rfl⟩)
(.accept ⟨316, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨326, of_decide_eq_true rfl⟩)
(.accept ⟨327, of_decide_eq_true rfl⟩))))
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨335, of_decide_eq_true rfl⟩)
(.accept ⟨336, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨344, of_decide_eq_true rfl⟩)
(.accept ⟨345, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨353, of_decide_eq_true rfl⟩)
(.accept ⟨354, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨362, of_decide_eq_true rfl⟩)
(.accept ⟨363, of_decide_eq_true rfl⟩)))))))
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨271, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨6, of_decide_eq_true rfl⟩)
(.accept ⟨15, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨24, of_decide_eq_true rfl⟩)
(.accept ⟨33, of_decide_eq_true rfl⟩)))
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨42, of_decide_eq_true rfl⟩)
(.accept ⟨51, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨60, of_decide_eq_true rfl⟩)
(.accept ⟨69, of_decide_eq_true rfl⟩))))
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨105, of_decide_eq_true rfl⟩)
(.accept ⟨114, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨123, of_decide_eq_true rfl⟩)
(.accept ⟨132, of_decide_eq_true rfl⟩)))
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨141, of_decide_eq_true rfl⟩)
(.accept ⟨150, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨159, of_decide_eq_true rfl⟩)
(.accept ⟨168, of_decide_eq_true rfl⟩)))))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨204, of_decide_eq_true rfl⟩)
(.accept ⟨213, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨222, of_decide_eq_true rfl⟩)
(.accept ⟨231, of_decide_eq_true rfl⟩)))
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨240, of_decide_eq_true rfl⟩)
(.accept ⟨249, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨258, of_decide_eq_true rfl⟩)
(.accept ⟨267, of_decide_eq_true rfl⟩))))
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨303, of_decide_eq_true rfl⟩)
(.accept ⟨312, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨323, of_decide_eq_true rfl⟩)
(.accept ⟨332, of_decide_eq_true rfl⟩)))
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨341, of_decide_eq_true rfl⟩)
(.accept ⟨350, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨359, of_decide_eq_true rfl⟩)
(.accept ⟨368, of_decide_eq_true rfl⟩))))))))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨271, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨72, of_decide_eq_true rfl⟩)
(.accept ⟨73, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨81, of_decide_eq_true rfl⟩)
(.accept ⟨82, of_decide_eq_true rfl⟩)))
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨171, of_decide_eq_true rfl⟩)
(.accept ⟨172, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨180, of_decide_eq_true rfl⟩)
(.accept ⟨181, of_decide_eq_true rfl⟩))))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨270, of_decide_eq_true rfl⟩)
(.accept ⟨271, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨279, of_decide_eq_true rfl⟩)
(.accept ⟨280, of_decide_eq_true rfl⟩)))
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨371, of_decide_eq_true rfl⟩)
(.accept ⟨372, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨380, of_decide_eq_true rfl⟩)
(.accept ⟨381, of_decide_eq_true rfl⟩)))))
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨271, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨277, of_decide_eq_true rfl⟩
(.accept ⟨78, of_decide_eq_true rfl⟩)
(.accept ⟨87, of_decide_eq_true rfl⟩))
(.split ⟨277, of_decide_eq_true rfl⟩
(.accept ⟨177, of_decide_eq_true rfl⟩)
(.accept ⟨186, of_decide_eq_true rfl⟩)))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨277, of_decide_eq_true rfl⟩
(.accept ⟨276, of_decide_eq_true rfl⟩)
(.accept ⟨285, of_decide_eq_true rfl⟩))
(.split ⟨277, of_decide_eq_true rfl⟩
(.accept ⟨377, of_decide_eq_true rfl⟩)
(.accept ⟨386, of_decide_eq_true rfl⟩))))))
(.reject ⟨931, of_decide_eq_true rfl⟩))
(.reject ⟨930, of_decide_eq_true rfl⟩)))
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨271, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨2, of_decide_eq_true rfl⟩)
(.accept ⟨3, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨11, of_decide_eq_true rfl⟩)
(.accept ⟨12, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨20, of_decide_eq_true rfl⟩)
(.accept ⟨21, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨29, of_decide_eq_true rfl⟩)
(.accept ⟨30, of_decide_eq_true rfl⟩))))
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨38, of_decide_eq_true rfl⟩)
(.accept ⟨39, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨47, of_decide_eq_true rfl⟩)
(.accept ⟨48, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨56, of_decide_eq_true rfl⟩)
(.accept ⟨57, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨65, of_decide_eq_true rfl⟩)
(.accept ⟨66, of_decide_eq_true rfl⟩)))))
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨101, of_decide_eq_true rfl⟩)
(.accept ⟨102, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨110, of_decide_eq_true rfl⟩)
(.accept ⟨111, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨119, of_decide_eq_true rfl⟩)
(.accept ⟨120, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨128, of_decide_eq_true rfl⟩)
(.accept ⟨129, of_decide_eq_true rfl⟩))))
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨137, of_decide_eq_true rfl⟩)
(.accept ⟨138, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨146, of_decide_eq_true rfl⟩)
(.accept ⟨147, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨155, of_decide_eq_true rfl⟩)
(.accept ⟨156, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨164, of_decide_eq_true rfl⟩)
(.accept ⟨165, of_decide_eq_true rfl⟩))))))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨200, of_decide_eq_true rfl⟩)
(.accept ⟨201, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨209, of_decide_eq_true rfl⟩)
(.accept ⟨210, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨218, of_decide_eq_true rfl⟩)
(.accept ⟨219, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨227, of_decide_eq_true rfl⟩)
(.accept ⟨228, of_decide_eq_true rfl⟩))))
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨236, of_decide_eq_true rfl⟩)
(.accept ⟨237, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨245, of_decide_eq_true rfl⟩)
(.accept ⟨246, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨254, of_decide_eq_true rfl⟩)
(.accept ⟨255, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨263, of_decide_eq_true rfl⟩)
(.accept ⟨264, of_decide_eq_true rfl⟩)))))
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨299, of_decide_eq_true rfl⟩)
(.accept ⟨300, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨308, of_decide_eq_true rfl⟩)
(.accept ⟨309, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨317, of_decide_eq_true rfl⟩)
(.accept ⟨318, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨328, of_decide_eq_true rfl⟩)
(.accept ⟨329, of_decide_eq_true rfl⟩))))
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨337, of_decide_eq_true rfl⟩)
(.accept ⟨338, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨346, of_decide_eq_true rfl⟩)
(.accept ⟨347, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨355, of_decide_eq_true rfl⟩)
(.accept ⟨356, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨364, of_decide_eq_true rfl⟩)
(.accept ⟨365, of_decide_eq_true rfl⟩)))))))
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨271, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨7, of_decide_eq_true rfl⟩)
(.accept ⟨16, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨25, of_decide_eq_true rfl⟩)
(.accept ⟨34, of_decide_eq_true rfl⟩)))
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨43, of_decide_eq_true rfl⟩)
(.accept ⟨52, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨61, of_decide_eq_true rfl⟩)
(.accept ⟨70, of_decide_eq_true rfl⟩))))
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨106, of_decide_eq_true rfl⟩)
(.accept ⟨115, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨124, of_decide_eq_true rfl⟩)
(.accept ⟨133, of_decide_eq_true rfl⟩)))
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨142, of_decide_eq_true rfl⟩)
(.accept ⟨151, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨160, of_decide_eq_true rfl⟩)
(.accept ⟨169, of_decide_eq_true rfl⟩)))))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨205, of_decide_eq_true rfl⟩)
(.accept ⟨214, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨223, of_decide_eq_true rfl⟩)
(.accept ⟨232, of_decide_eq_true rfl⟩)))
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨241, of_decide_eq_true rfl⟩)
(.accept ⟨250, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨259, of_decide_eq_true rfl⟩)
(.accept ⟨268, of_decide_eq_true rfl⟩))))
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨304, of_decide_eq_true rfl⟩)
(.accept ⟨313, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨324, of_decide_eq_true rfl⟩)
(.accept ⟨333, of_decide_eq_true rfl⟩)))
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨342, of_decide_eq_true rfl⟩)
(.accept ⟨351, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨360, of_decide_eq_true rfl⟩)
(.accept ⟨369, of_decide_eq_true rfl⟩))))))))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨271, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨74, of_decide_eq_true rfl⟩)
(.accept ⟨75, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨83, of_decide_eq_true rfl⟩)
(.accept ⟨84, of_decide_eq_true rfl⟩)))
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨173, of_decide_eq_true rfl⟩)
(.accept ⟨174, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨182, of_decide_eq_true rfl⟩)
(.accept ⟨183, of_decide_eq_true rfl⟩))))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨272, of_decide_eq_true rfl⟩)
(.accept ⟨273, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨281, of_decide_eq_true rfl⟩)
(.accept ⟨282, of_decide_eq_true rfl⟩)))
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨373, of_decide_eq_true rfl⟩)
(.accept ⟨374, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨382, of_decide_eq_true rfl⟩)
(.accept ⟨383, of_decide_eq_true rfl⟩)))))
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨271, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨277, of_decide_eq_true rfl⟩
(.accept ⟨79, of_decide_eq_true rfl⟩)
(.accept ⟨88, of_decide_eq_true rfl⟩))
(.split ⟨277, of_decide_eq_true rfl⟩
(.accept ⟨178, of_decide_eq_true rfl⟩)
(.accept ⟨187, of_decide_eq_true rfl⟩)))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨277, of_decide_eq_true rfl⟩
(.accept ⟨277, of_decide_eq_true rfl⟩)
(.accept ⟨286, of_decide_eq_true rfl⟩))
(.split ⟨277, of_decide_eq_true rfl⟩
(.accept ⟨378, of_decide_eq_true rfl⟩)
(.accept ⟨387, of_decide_eq_true rfl⟩))))))
(.reject ⟨931, of_decide_eq_true rfl⟩))
(.reject ⟨930, of_decide_eq_true rfl⟩)))
(.reject ⟨477, of_decide_eq_true rfl⟩))
(.reject ⟨284, of_decide_eq_true rfl⟩)))
(.split ⟨271, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨398, of_decide_eq_true rfl⟩)
(.accept ⟨399, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨407, of_decide_eq_true rfl⟩)
(.accept ⟨408, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨479, of_decide_eq_true rfl⟩)
(.accept ⟨480, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨488, of_decide_eq_true rfl⟩)
(.accept ⟨489, of_decide_eq_true rfl⟩))))
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨404, of_decide_eq_true rfl⟩)
(.accept ⟨413, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨485, of_decide_eq_true rfl⟩)
(.accept ⟨494, of_decide_eq_true rfl⟩)))))
(.reject ⟨372, of_decide_eq_true rfl⟩))
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨416, of_decide_eq_true rfl⟩)
(.accept ⟨417, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨425, of_decide_eq_true rfl⟩)
(.accept ⟨426, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨434, of_decide_eq_true rfl⟩)
(.accept ⟨435, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨443, of_decide_eq_true rfl⟩)
(.accept ⟨444, of_decide_eq_true rfl⟩))))
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨497, of_decide_eq_true rfl⟩)
(.accept ⟨498, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨506, of_decide_eq_true rfl⟩)
(.accept ⟨507, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨515, of_decide_eq_true rfl⟩)
(.accept ⟨516, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨524, of_decide_eq_true rfl⟩)
(.accept ⟨525, of_decide_eq_true rfl⟩)))))
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨422, of_decide_eq_true rfl⟩)
(.accept ⟨431, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨440, of_decide_eq_true rfl⟩)
(.accept ⟨449, of_decide_eq_true rfl⟩)))
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨503, of_decide_eq_true rfl⟩)
(.accept ⟨512, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨521, of_decide_eq_true rfl⟩)
(.accept ⟨530, of_decide_eq_true rfl⟩)))))))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨452, of_decide_eq_true rfl⟩)
(.accept ⟨453, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨461, of_decide_eq_true rfl⟩)
(.accept ⟨462, of_decide_eq_true rfl⟩)))
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨533, of_decide_eq_true rfl⟩)
(.accept ⟨534, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨542, of_decide_eq_true rfl⟩)
(.accept ⟨543, of_decide_eq_true rfl⟩))))
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨277, of_decide_eq_true rfl⟩
(.accept ⟨458, of_decide_eq_true rfl⟩)
(.accept ⟨467, of_decide_eq_true rfl⟩))
(.split ⟨277, of_decide_eq_true rfl⟩
(.accept ⟨539, of_decide_eq_true rfl⟩)
(.accept ⟨548, of_decide_eq_true rfl⟩)))))
(.reject ⟨931, of_decide_eq_true rfl⟩))
(.reject ⟨930, of_decide_eq_true rfl⟩)))
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨400, of_decide_eq_true rfl⟩)
(.accept ⟨401, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨409, of_decide_eq_true rfl⟩)
(.accept ⟨410, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨481, of_decide_eq_true rfl⟩)
(.accept ⟨482, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨490, of_decide_eq_true rfl⟩)
(.accept ⟨491, of_decide_eq_true rfl⟩))))
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨405, of_decide_eq_true rfl⟩)
(.accept ⟨414, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨486, of_decide_eq_true rfl⟩)
(.accept ⟨495, of_decide_eq_true rfl⟩)))))
(.reject ⟨372, of_decide_eq_true rfl⟩))
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨418, of_decide_eq_true rfl⟩)
(.accept ⟨419, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨427, of_decide_eq_true rfl⟩)
(.accept ⟨428, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨436, of_decide_eq_true rfl⟩)
(.accept ⟨437, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨445, of_decide_eq_true rfl⟩)
(.accept ⟨446, of_decide_eq_true rfl⟩))))
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨499, of_decide_eq_true rfl⟩)
(.accept ⟨500, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨508, of_decide_eq_true rfl⟩)
(.accept ⟨509, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨517, of_decide_eq_true rfl⟩)
(.accept ⟨518, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨526, of_decide_eq_true rfl⟩)
(.accept ⟨527, of_decide_eq_true rfl⟩)))))
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨423, of_decide_eq_true rfl⟩)
(.accept ⟨432, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨441, of_decide_eq_true rfl⟩)
(.accept ⟨450, of_decide_eq_true rfl⟩)))
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨504, of_decide_eq_true rfl⟩)
(.accept ⟨513, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨522, of_decide_eq_true rfl⟩)
(.accept ⟨531, of_decide_eq_true rfl⟩)))))))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨454, of_decide_eq_true rfl⟩)
(.accept ⟨455, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨463, of_decide_eq_true rfl⟩)
(.accept ⟨464, of_decide_eq_true rfl⟩)))
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨535, of_decide_eq_true rfl⟩)
(.accept ⟨536, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨544, of_decide_eq_true rfl⟩)
(.accept ⟨545, of_decide_eq_true rfl⟩))))
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨277, of_decide_eq_true rfl⟩
(.accept ⟨459, of_decide_eq_true rfl⟩)
(.accept ⟨468, of_decide_eq_true rfl⟩))
(.split ⟨277, of_decide_eq_true rfl⟩
(.accept ⟨540, of_decide_eq_true rfl⟩)
(.accept ⟨549, of_decide_eq_true rfl⟩)))))
(.reject ⟨931, of_decide_eq_true rfl⟩))
(.reject ⟨930, of_decide_eq_true rfl⟩)))
(.reject ⟨477, of_decide_eq_true rfl⟩))
(.reject ⟨284, of_decide_eq_true rfl⟩)))
(.reject ⟨373, of_decide_eq_true rfl⟩)))
(.reject ⟨887, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked421 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055638683085975270701402240130991998108684640898477782593318551855501718639756013082853786 cert421 = true := by
  decide +kernel
/-- The coverage subtree at node 422; `checked422` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert422 : Certificate 303 1228 1652 := (.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨271, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨560, of_decide_eq_true rfl⟩)
(.accept ⟨561, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨569, of_decide_eq_true rfl⟩)
(.accept ⟨570, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨587, of_decide_eq_true rfl⟩)
(.accept ⟨588, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨597, of_decide_eq_true rfl⟩)
(.accept ⟨598, of_decide_eq_true rfl⟩))))
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨617, of_decide_eq_true rfl⟩)
(.accept ⟨618, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨626, of_decide_eq_true rfl⟩)
(.accept ⟨627, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨644, of_decide_eq_true rfl⟩)
(.accept ⟨645, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨654, of_decide_eq_true rfl⟩)
(.accept ⟨655, of_decide_eq_true rfl⟩)))))
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨566, of_decide_eq_true rfl⟩)
(.accept ⟨575, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨594, of_decide_eq_true rfl⟩)
(.accept ⟨604, of_decide_eq_true rfl⟩)))
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨623, of_decide_eq_true rfl⟩)
(.accept ⟨632, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨651, of_decide_eq_true rfl⟩)
(.accept ⟨661, of_decide_eq_true rfl⟩))))))
(.reject ⟨370, of_decide_eq_true rfl⟩))
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨674, of_decide_eq_true rfl⟩)
(.accept ⟨675, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨683, of_decide_eq_true rfl⟩)
(.accept ⟨684, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨692, of_decide_eq_true rfl⟩)
(.accept ⟨693, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨701, of_decide_eq_true rfl⟩)
(.accept ⟨702, of_decide_eq_true rfl⟩))))
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨719, of_decide_eq_true rfl⟩)
(.accept ⟨720, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨729, of_decide_eq_true rfl⟩)
(.accept ⟨730, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨739, of_decide_eq_true rfl⟩)
(.accept ⟨740, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨749, of_decide_eq_true rfl⟩)
(.accept ⟨750, of_decide_eq_true rfl⟩)))))
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨769, of_decide_eq_true rfl⟩)
(.accept ⟨770, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨778, of_decide_eq_true rfl⟩)
(.accept ⟨779, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨787, of_decide_eq_true rfl⟩)
(.accept ⟨788, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨798, of_decide_eq_true rfl⟩)
(.accept ⟨799, of_decide_eq_true rfl⟩))))
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨818, of_decide_eq_true rfl⟩)
(.accept ⟨819, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨828, of_decide_eq_true rfl⟩)
(.accept ⟨829, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨838, of_decide_eq_true rfl⟩)
(.accept ⟨839, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨850, of_decide_eq_true rfl⟩)
(.accept ⟨851, of_decide_eq_true rfl⟩))))))
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨680, of_decide_eq_true rfl⟩)
(.accept ⟨689, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨698, of_decide_eq_true rfl⟩)
(.accept ⟨707, of_decide_eq_true rfl⟩)))
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨726, of_decide_eq_true rfl⟩)
(.accept ⟨736, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨746, of_decide_eq_true rfl⟩)
(.accept ⟨756, of_decide_eq_true rfl⟩))))
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨775, of_decide_eq_true rfl⟩)
(.accept ⟨784, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨795, of_decide_eq_true rfl⟩)
(.accept ⟨806, of_decide_eq_true rfl⟩)))
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨825, of_decide_eq_true rfl⟩)
(.accept ⟨835, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨847, of_decide_eq_true rfl⟩)
(.accept ⟨860, of_decide_eq_true rfl⟩))))))))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨271, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨578, of_decide_eq_true rfl⟩)
(.accept ⟨579, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨607, of_decide_eq_true rfl⟩)
(.accept ⟨608, of_decide_eq_true rfl⟩)))
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨635, of_decide_eq_true rfl⟩)
(.accept ⟨636, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨664, of_decide_eq_true rfl⟩)
(.accept ⟨665, of_decide_eq_true rfl⟩))))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨710, of_decide_eq_true rfl⟩)
(.accept ⟨711, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨759, of_decide_eq_true rfl⟩)
(.accept ⟨760, of_decide_eq_true rfl⟩)))
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨809, of_decide_eq_true rfl⟩)
(.accept ⟨810, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨863, of_decide_eq_true rfl⟩)
(.accept ⟨864, of_decide_eq_true rfl⟩)))))
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨271, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.accept ⟨584, of_decide_eq_true rfl⟩)
(.accept ⟨614, of_decide_eq_true rfl⟩))
(.split ⟨115, of_decide_eq_true rfl⟩
(.accept ⟨641, of_decide_eq_true rfl⟩)
(.accept ⟨671, of_decide_eq_true rfl⟩)))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.accept ⟨716, of_decide_eq_true rfl⟩)
(.accept ⟨766, of_decide_eq_true rfl⟩))
(.split ⟨115, of_decide_eq_true rfl⟩
(.accept ⟨815, of_decide_eq_true rfl⟩)
(.accept ⟨870, of_decide_eq_true rfl⟩))))))
(.reject ⟨931, of_decide_eq_true rfl⟩))
(.reject ⟨930, of_decide_eq_true rfl⟩)))
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨271, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨562, of_decide_eq_true rfl⟩)
(.accept ⟨563, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨571, of_decide_eq_true rfl⟩)
(.accept ⟨572, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨589, of_decide_eq_true rfl⟩)
(.accept ⟨590, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨599, of_decide_eq_true rfl⟩)
(.accept ⟨600, of_decide_eq_true rfl⟩))))
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨619, of_decide_eq_true rfl⟩)
(.accept ⟨620, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨628, of_decide_eq_true rfl⟩)
(.accept ⟨629, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨646, of_decide_eq_true rfl⟩)
(.accept ⟨647, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨656, of_decide_eq_true rfl⟩)
(.accept ⟨657, of_decide_eq_true rfl⟩)))))
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨567, of_decide_eq_true rfl⟩)
(.accept ⟨576, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨595, of_decide_eq_true rfl⟩)
(.accept ⟨605, of_decide_eq_true rfl⟩)))
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨624, of_decide_eq_true rfl⟩)
(.accept ⟨633, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨652, of_decide_eq_true rfl⟩)
(.accept ⟨662, of_decide_eq_true rfl⟩))))))
(.reject ⟨370, of_decide_eq_true rfl⟩))
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨676, of_decide_eq_true rfl⟩)
(.accept ⟨677, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨685, of_decide_eq_true rfl⟩)
(.accept ⟨686, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨694, of_decide_eq_true rfl⟩)
(.accept ⟨695, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨703, of_decide_eq_true rfl⟩)
(.accept ⟨704, of_decide_eq_true rfl⟩))))
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨721, of_decide_eq_true rfl⟩)
(.accept ⟨722, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨731, of_decide_eq_true rfl⟩)
(.accept ⟨732, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨741, of_decide_eq_true rfl⟩)
(.accept ⟨742, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨751, of_decide_eq_true rfl⟩)
(.accept ⟨752, of_decide_eq_true rfl⟩)))))
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨771, of_decide_eq_true rfl⟩)
(.accept ⟨772, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨780, of_decide_eq_true rfl⟩)
(.accept ⟨781, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨789, of_decide_eq_true rfl⟩)
(.accept ⟨790, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨800, of_decide_eq_true rfl⟩)
(.accept ⟨801, of_decide_eq_true rfl⟩))))
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨820, of_decide_eq_true rfl⟩)
(.accept ⟨821, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨830, of_decide_eq_true rfl⟩)
(.accept ⟨831, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨840, of_decide_eq_true rfl⟩)
(.accept ⟨841, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨852, of_decide_eq_true rfl⟩)
(.accept ⟨853, of_decide_eq_true rfl⟩))))))
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨681, of_decide_eq_true rfl⟩)
(.accept ⟨690, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨699, of_decide_eq_true rfl⟩)
(.accept ⟨708, of_decide_eq_true rfl⟩)))
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨727, of_decide_eq_true rfl⟩)
(.accept ⟨737, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨747, of_decide_eq_true rfl⟩)
(.accept ⟨757, of_decide_eq_true rfl⟩))))
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨776, of_decide_eq_true rfl⟩)
(.accept ⟨785, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨796, of_decide_eq_true rfl⟩)
(.accept ⟨807, of_decide_eq_true rfl⟩)))
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨826, of_decide_eq_true rfl⟩)
(.accept ⟨836, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨848, of_decide_eq_true rfl⟩)
(.accept ⟨861, of_decide_eq_true rfl⟩))))))))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨271, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨580, of_decide_eq_true rfl⟩)
(.accept ⟨581, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨609, of_decide_eq_true rfl⟩)
(.accept ⟨610, of_decide_eq_true rfl⟩)))
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨637, of_decide_eq_true rfl⟩)
(.accept ⟨638, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨666, of_decide_eq_true rfl⟩)
(.accept ⟨667, of_decide_eq_true rfl⟩))))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨712, of_decide_eq_true rfl⟩)
(.accept ⟨713, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨761, of_decide_eq_true rfl⟩)
(.accept ⟨762, of_decide_eq_true rfl⟩)))
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨811, of_decide_eq_true rfl⟩)
(.accept ⟨812, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨865, of_decide_eq_true rfl⟩)
(.accept ⟨866, of_decide_eq_true rfl⟩)))))
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨271, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.accept ⟨585, of_decide_eq_true rfl⟩)
(.accept ⟨615, of_decide_eq_true rfl⟩))
(.split ⟨115, of_decide_eq_true rfl⟩
(.accept ⟨642, of_decide_eq_true rfl⟩)
(.accept ⟨672, of_decide_eq_true rfl⟩)))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.accept ⟨717, of_decide_eq_true rfl⟩)
(.accept ⟨767, of_decide_eq_true rfl⟩))
(.split ⟨115, of_decide_eq_true rfl⟩
(.accept ⟨816, of_decide_eq_true rfl⟩)
(.accept ⟨871, of_decide_eq_true rfl⟩))))))
(.reject ⟨931, of_decide_eq_true rfl⟩))
(.reject ⟨930, of_decide_eq_true rfl⟩)))
(.reject ⟨477, of_decide_eq_true rfl⟩))
(.reject ⟨284, of_decide_eq_true rfl⟩)))
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨271, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨873, of_decide_eq_true rfl⟩)
(.accept ⟨874, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨882, of_decide_eq_true rfl⟩)
(.accept ⟨883, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨900, of_decide_eq_true rfl⟩)
(.accept ⟨901, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨910, of_decide_eq_true rfl⟩)
(.accept ⟨911, of_decide_eq_true rfl⟩))))
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨930, of_decide_eq_true rfl⟩)
(.accept ⟨931, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨939, of_decide_eq_true rfl⟩)
(.accept ⟨940, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨957, of_decide_eq_true rfl⟩)
(.accept ⟨958, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨967, of_decide_eq_true rfl⟩)
(.accept ⟨968, of_decide_eq_true rfl⟩)))))
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨879, of_decide_eq_true rfl⟩)
(.accept ⟨888, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨907, of_decide_eq_true rfl⟩)
(.accept ⟨917, of_decide_eq_true rfl⟩)))
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨936, of_decide_eq_true rfl⟩)
(.accept ⟨945, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨964, of_decide_eq_true rfl⟩)
(.accept ⟨974, of_decide_eq_true rfl⟩))))))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨891, of_decide_eq_true rfl⟩)
(.accept ⟨892, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨920, of_decide_eq_true rfl⟩)
(.accept ⟨921, of_decide_eq_true rfl⟩)))
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨948, of_decide_eq_true rfl⟩)
(.accept ⟨949, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨977, of_decide_eq_true rfl⟩)
(.accept ⟨978, of_decide_eq_true rfl⟩))))
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.accept ⟨897, of_decide_eq_true rfl⟩)
(.accept ⟨927, of_decide_eq_true rfl⟩))
(.split ⟨115, of_decide_eq_true rfl⟩
(.accept ⟨954, of_decide_eq_true rfl⟩)
(.accept ⟨984, of_decide_eq_true rfl⟩)))))
(.reject ⟨930, of_decide_eq_true rfl⟩)))
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨875, of_decide_eq_true rfl⟩)
(.accept ⟨876, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨884, of_decide_eq_true rfl⟩)
(.accept ⟨885, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨902, of_decide_eq_true rfl⟩)
(.accept ⟨903, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨912, of_decide_eq_true rfl⟩)
(.accept ⟨913, of_decide_eq_true rfl⟩))))
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨932, of_decide_eq_true rfl⟩)
(.accept ⟨933, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨941, of_decide_eq_true rfl⟩)
(.accept ⟨942, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨959, of_decide_eq_true rfl⟩)
(.accept ⟨960, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨969, of_decide_eq_true rfl⟩)
(.accept ⟨970, of_decide_eq_true rfl⟩)))))
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨880, of_decide_eq_true rfl⟩)
(.accept ⟨889, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨908, of_decide_eq_true rfl⟩)
(.accept ⟨918, of_decide_eq_true rfl⟩)))
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨937, of_decide_eq_true rfl⟩)
(.accept ⟨946, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨965, of_decide_eq_true rfl⟩)
(.accept ⟨975, of_decide_eq_true rfl⟩))))))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨893, of_decide_eq_true rfl⟩)
(.accept ⟨894, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨922, of_decide_eq_true rfl⟩)
(.accept ⟨923, of_decide_eq_true rfl⟩)))
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨950, of_decide_eq_true rfl⟩)
(.accept ⟨951, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨979, of_decide_eq_true rfl⟩)
(.accept ⟨980, of_decide_eq_true rfl⟩))))
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.accept ⟨898, of_decide_eq_true rfl⟩)
(.accept ⟨928, of_decide_eq_true rfl⟩))
(.split ⟨115, of_decide_eq_true rfl⟩
(.accept ⟨955, of_decide_eq_true rfl⟩)
(.accept ⟨985, of_decide_eq_true rfl⟩)))))
(.reject ⟨930, of_decide_eq_true rfl⟩)))
(.reject ⟨477, of_decide_eq_true rfl⟩))
(.reject ⟨284, of_decide_eq_true rfl⟩)))
(.reject ⟨373, of_decide_eq_true rfl⟩))
(.reject ⟨372, of_decide_eq_true rfl⟩)))
(.reject ⟨371, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked422 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781859 3055638683085975270701402240130991998108684640898477782593318551855501718639756013082853784 cert422 = true := by
  decide +kernel
/-- The coverage subtree at node 420; `checked420` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert420 : Certificate 303 1228 1652 := .split ⟨1, of_decide_eq_true rfl⟩ cert421 cert422
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked420 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055638683085975270701402240130991998108684640898477782593318551855501718639756013082853784 cert420 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055638683085975270701402240130991998108684640898477782593318551855501718639756013082853784 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781859 3055638683085975270701402240130991998108684640898477782593318551855501718639756013082853786 ⟨1, of_decide_eq_true rfl⟩ cert421 cert422 (by decide +kernel) checked421 checked422
/-- The coverage subtree at node 423; `checked423` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert423 : Certificate 303 1228 1652 := (.split ⟨212, of_decide_eq_true rfl⟩
(.reject ⟨3, of_decide_eq_true rfl⟩)
(.split ⟨272, of_decide_eq_true rfl⟩
(.reject ⟨4, of_decide_eq_true rfl⟩)
(.split ⟨277, of_decide_eq_true rfl⟩
(.reject ⟨5, of_decide_eq_true rfl⟩)
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨271, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨90, of_decide_eq_true rfl⟩)
(.accept ⟨91, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨189, of_decide_eq_true rfl⟩)
(.accept ⟨190, of_decide_eq_true rfl⟩)))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨288, of_decide_eq_true rfl⟩)
(.accept ⟨289, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨389, of_decide_eq_true rfl⟩)
(.accept ⟨390, of_decide_eq_true rfl⟩))))
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨271, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.accept ⟨96, of_decide_eq_true rfl⟩)
(.accept ⟨195, of_decide_eq_true rfl⟩))
(.split ⟨17, of_decide_eq_true rfl⟩
(.accept ⟨294, of_decide_eq_true rfl⟩)
(.accept ⟨395, of_decide_eq_true rfl⟩)))))
(.split ⟨271, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨470, of_decide_eq_true rfl⟩)
(.accept ⟨471, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨551, of_decide_eq_true rfl⟩)
(.accept ⟨552, of_decide_eq_true rfl⟩)))
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.accept ⟨476, of_decide_eq_true rfl⟩)
(.accept ⟨557, of_decide_eq_true rfl⟩))))
(.reject ⟨373, of_decide_eq_true rfl⟩)))
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨271, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨92, of_decide_eq_true rfl⟩)
(.accept ⟨93, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨191, of_decide_eq_true rfl⟩)
(.accept ⟨192, of_decide_eq_true rfl⟩)))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨290, of_decide_eq_true rfl⟩)
(.accept ⟨291, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨391, of_decide_eq_true rfl⟩)
(.accept ⟨392, of_decide_eq_true rfl⟩))))
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨271, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.accept ⟨97, of_decide_eq_true rfl⟩)
(.accept ⟨196, of_decide_eq_true rfl⟩))
(.split ⟨17, of_decide_eq_true rfl⟩
(.accept ⟨295, of_decide_eq_true rfl⟩)
(.accept ⟨396, of_decide_eq_true rfl⟩)))))
(.split ⟨271, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨472, of_decide_eq_true rfl⟩)
(.accept ⟨473, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨553, of_decide_eq_true rfl⟩)
(.accept ⟨554, of_decide_eq_true rfl⟩)))
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.accept ⟨477, of_decide_eq_true rfl⟩)
(.accept ⟨558, of_decide_eq_true rfl⟩))))
(.reject ⟨373, of_decide_eq_true rfl⟩)))
(.reject ⟨477, of_decide_eq_true rfl⟩))
(.reject ⟨284, of_decide_eq_true rfl⟩)))
(.reject ⟨930, of_decide_eq_true rfl⟩))
(.reject ⟨887, of_decide_eq_true rfl⟩))
(.reject ⟨371, of_decide_eq_true rfl⟩)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked423 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781865 3055638683085975270701402240130991998108684640898477782593318551855501718639756013082853776 cert423 = true := by
  decide +kernel
/-- The coverage subtree at node 419; `checked419` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert419 : Certificate 303 1228 1652 := .split ⟨3, of_decide_eq_true rfl⟩ cert420 cert423
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked419 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055638683085975270701402240130991998108684640898477782593318551855501718639756013082853776 cert419 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055638683085975270701402240130991998108684640898477782593318551855501718639756013082853776 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781865 3055638683085975270701402240130991998108684640898477782593318551855501718639756013082853784 ⟨3, of_decide_eq_true rfl⟩ cert420 cert423 (by decide +kernel) checked420 checked423
/-- The coverage subtree at node 424; `checked424` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert424 : Certificate 303 1228 1652 := (.reject ⟨1046, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked424 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487890546154633208687584354434590289095868001 3055638683085975270701402240130991998108684640898477782261011552909272750413804248012767632 cert424 = true := by
  decide +kernel
/-- The coverage subtree at node 418; `checked418` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert418 : Certificate 303 1228 1652 := .split ⟨118, of_decide_eq_true rfl⟩ cert419 cert424
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked418 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055638683085975270701402240130991998108684640898477782261011552909272750413804248012767632 cert418 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055638683085975270701402240130991998108684640898477782261011552909272750413804248012767632 13144160376333611310899684091986380974938148872487890546154633208687584354434590289095868001 3055638683085975270701402240130991998108684640898477782593318551855501718639756013082853776 ⟨118, of_decide_eq_true rfl⟩ cert419 cert424 (by decide +kernel) checked419 checked424
/-- The coverage subtree at node 425; `checked425` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert425 : Certificate 303 1228 1652 := (.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨346, of_decide_eq_true rfl⟩)
(.split ⟨271, of_decide_eq_true rfl⟩
(.reject ⟨347, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨351, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.reject ⟨352, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨321, of_decide_eq_true rfl⟩)
(.accept ⟨322, of_decide_eq_true rfl⟩))
(.reject ⟨887, of_decide_eq_true rfl⟩))
(.reject ⟨341, of_decide_eq_true rfl⟩))
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨793, of_decide_eq_true rfl⟩)
(.accept ⟨794, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨804, of_decide_eq_true rfl⟩)
(.accept ⟨805, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨845, of_decide_eq_true rfl⟩)
(.accept ⟨846, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨857, of_decide_eq_true rfl⟩)
(.accept ⟨858, of_decide_eq_true rfl⟩)))))
(.reject ⟨931, of_decide_eq_true rfl⟩))
(.reject ⟨477, of_decide_eq_true rfl⟩))
(.reject ⟨372, of_decide_eq_true rfl⟩)))
(.reject ⟨284, of_decide_eq_true rfl⟩)))
(.reject ⟨5, of_decide_eq_true rfl⟩))
(.reject ⟨349, of_decide_eq_true rfl⟩))
(.reject ⟨348, of_decide_eq_true rfl⟩))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked425 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209746191089487097040724606561 3055638683085975270701402240130991998108684640898477782261011552904437047135345731313942928 cert425 = true := by
  decide +kernel
/-- The coverage subtree at node 417; `checked417` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert417 : Certificate 303 1228 1652 := .split ⟨82, of_decide_eq_true rfl⟩ cert418 cert425
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked417 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055638683085975270701402240130991998108684640898477782261011552904437047135345731313942928 cert417 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055638683085975270701402240130991998108684640898477782261011552904437047135345731313942928 13144160376333611310899684091986380974938148872487890545822326209746191089487097040724606561 3055638683085975270701402240130991998108684640898477782261011552909272750413804248012767632 ⟨82, of_decide_eq_true rfl⟩ cert418 cert425 (by decide +kernel) checked418 checked425
/-- The coverage subtree at node 426; `checked426` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert426 : Certificate 303 1228 1652 := (.reject ⟨815, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked426 : Certificate.checkMask projection candidates clauses 13144175917684749116732251447681635563089402011742602962938496224240633297442920165693767265 3055623141734837464868834884435737409957431501643765365144841538405159135901064089645957520 cert426 = true := by
  decide +kernel
/-- The coverage subtree at node 416; `checked416` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert416 : Certificate 303 1228 1652 := .split ⟨283, of_decide_eq_true rfl⟩ cert417 cert426
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked416 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055623141734837464868834884435737409957431501643765365144841538405159135901064089645957520 cert416 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055623141734837464868834884435737409957431501643765365144841538405159135901064089645957520 13144175917684749116732251447681635563089402011742602962938496224240633297442920165693767265 3055638683085975270701402240130991998108684640898477782261011552904437047135345731313942928 ⟨283, of_decide_eq_true rfl⟩ cert417 cert426 (by decide +kernel) checked417 checked426
/-- The coverage subtree at node 427; `checked427` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert427 : Certificate 303 1228 1652 := (.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1069, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨1071, of_decide_eq_true rfl⟩)
(.split ⟨271, of_decide_eq_true rfl⟩
(.reject ⟨1075, of_decide_eq_true rfl⟩)
(.split ⟨277, of_decide_eq_true rfl⟩
(.reject ⟨1076, of_decide_eq_true rfl⟩)
(.split ⟨82, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨283, of_decide_eq_true rfl⟩
(.reject ⟨1077, of_decide_eq_true rfl⟩)
(.split ⟨295, of_decide_eq_true rfl⟩
(.reject ⟨1078, of_decide_eq_true rfl⟩)
(.split ⟨225, of_decide_eq_true rfl⟩
(.reject ⟨1282, of_decide_eq_true rfl⟩)
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨988, of_decide_eq_true rfl⟩)
(.accept ⟨989, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨997, of_decide_eq_true rfl⟩)
(.accept ⟨998, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1006, of_decide_eq_true rfl⟩)
(.accept ⟨1007, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1015, of_decide_eq_true rfl⟩)
(.accept ⟨1016, of_decide_eq_true rfl⟩))))
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1042, of_decide_eq_true rfl⟩)
(.accept ⟨1043, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1052, of_decide_eq_true rfl⟩)
(.accept ⟨1053, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1062, of_decide_eq_true rfl⟩)
(.accept ⟨1063, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1072, of_decide_eq_true rfl⟩)
(.accept ⟨1073, of_decide_eq_true rfl⟩)))))
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1102, of_decide_eq_true rfl⟩)
(.accept ⟨1103, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1111, of_decide_eq_true rfl⟩)
(.accept ⟨1112, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1120, of_decide_eq_true rfl⟩)
(.accept ⟨1121, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1129, of_decide_eq_true rfl⟩)
(.accept ⟨1130, of_decide_eq_true rfl⟩))))
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1156, of_decide_eq_true rfl⟩)
(.accept ⟨1157, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1166, of_decide_eq_true rfl⟩)
(.accept ⟨1167, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1176, of_decide_eq_true rfl⟩)
(.accept ⟨1177, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1186, of_decide_eq_true rfl⟩)
(.accept ⟨1187, of_decide_eq_true rfl⟩))))))
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨994, of_decide_eq_true rfl⟩)
(.accept ⟨1003, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨1012, of_decide_eq_true rfl⟩)
(.accept ⟨1021, of_decide_eq_true rfl⟩)))
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨1049, of_decide_eq_true rfl⟩)
(.accept ⟨1059, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨1069, of_decide_eq_true rfl⟩)
(.accept ⟨1079, of_decide_eq_true rfl⟩))))
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨1108, of_decide_eq_true rfl⟩)
(.accept ⟨1117, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨1126, of_decide_eq_true rfl⟩)
(.accept ⟨1135, of_decide_eq_true rfl⟩)))
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨1163, of_decide_eq_true rfl⟩)
(.accept ⟨1173, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨1183, of_decide_eq_true rfl⟩)
(.accept ⟨1193, of_decide_eq_true rfl⟩)))))))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1024, of_decide_eq_true rfl⟩)
(.accept ⟨1025, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1082, of_decide_eq_true rfl⟩)
(.accept ⟨1083, of_decide_eq_true rfl⟩)))
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1138, of_decide_eq_true rfl⟩)
(.accept ⟨1139, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1196, of_decide_eq_true rfl⟩)
(.accept ⟨1197, of_decide_eq_true rfl⟩))))
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.accept ⟨1030, of_decide_eq_true rfl⟩)
(.accept ⟨1089, of_decide_eq_true rfl⟩))
(.split ⟨115, of_decide_eq_true rfl⟩
(.accept ⟨1144, of_decide_eq_true rfl⟩)
(.accept ⟨1203, of_decide_eq_true rfl⟩)))))
(.reject ⟨931, of_decide_eq_true rfl⟩))
(.reject ⟨930, of_decide_eq_true rfl⟩)))
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨990, of_decide_eq_true rfl⟩)
(.accept ⟨991, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨999, of_decide_eq_true rfl⟩)
(.accept ⟨1000, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1008, of_decide_eq_true rfl⟩)
(.accept ⟨1009, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1017, of_decide_eq_true rfl⟩)
(.accept ⟨1018, of_decide_eq_true rfl⟩))))
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1044, of_decide_eq_true rfl⟩)
(.accept ⟨1045, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1054, of_decide_eq_true rfl⟩)
(.accept ⟨1055, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1064, of_decide_eq_true rfl⟩)
(.accept ⟨1065, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1074, of_decide_eq_true rfl⟩)
(.accept ⟨1075, of_decide_eq_true rfl⟩)))))
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1104, of_decide_eq_true rfl⟩)
(.accept ⟨1105, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1113, of_decide_eq_true rfl⟩)
(.accept ⟨1114, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1122, of_decide_eq_true rfl⟩)
(.accept ⟨1123, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1131, of_decide_eq_true rfl⟩)
(.accept ⟨1132, of_decide_eq_true rfl⟩))))
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1158, of_decide_eq_true rfl⟩)
(.accept ⟨1159, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1168, of_decide_eq_true rfl⟩)
(.accept ⟨1169, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1178, of_decide_eq_true rfl⟩)
(.accept ⟨1179, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1188, of_decide_eq_true rfl⟩)
(.accept ⟨1189, of_decide_eq_true rfl⟩))))))
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨995, of_decide_eq_true rfl⟩)
(.accept ⟨1004, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨1013, of_decide_eq_true rfl⟩)
(.accept ⟨1022, of_decide_eq_true rfl⟩)))
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨1050, of_decide_eq_true rfl⟩)
(.accept ⟨1060, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨1070, of_decide_eq_true rfl⟩)
(.accept ⟨1080, of_decide_eq_true rfl⟩))))
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨1109, of_decide_eq_true rfl⟩)
(.accept ⟨1118, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨1127, of_decide_eq_true rfl⟩)
(.accept ⟨1136, of_decide_eq_true rfl⟩)))
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨1164, of_decide_eq_true rfl⟩)
(.accept ⟨1174, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨1184, of_decide_eq_true rfl⟩)
(.accept ⟨1194, of_decide_eq_true rfl⟩)))))))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1026, of_decide_eq_true rfl⟩)
(.accept ⟨1027, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1084, of_decide_eq_true rfl⟩)
(.accept ⟨1085, of_decide_eq_true rfl⟩)))
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1140, of_decide_eq_true rfl⟩)
(.accept ⟨1141, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1198, of_decide_eq_true rfl⟩)
(.accept ⟨1199, of_decide_eq_true rfl⟩))))
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.accept ⟨1031, of_decide_eq_true rfl⟩)
(.accept ⟨1090, of_decide_eq_true rfl⟩))
(.split ⟨115, of_decide_eq_true rfl⟩
(.accept ⟨1145, of_decide_eq_true rfl⟩)
(.accept ⟨1204, of_decide_eq_true rfl⟩)))))
(.reject ⟨931, of_decide_eq_true rfl⟩))
(.reject ⟨930, of_decide_eq_true rfl⟩)))
(.reject ⟨477, of_decide_eq_true rfl⟩))
(.reject ⟨284, of_decide_eq_true rfl⟩)))
(.split ⟨212, of_decide_eq_true rfl⟩
(.reject ⟨3, of_decide_eq_true rfl⟩)
(.split ⟨272, of_decide_eq_true rfl⟩
(.reject ⟨4, of_decide_eq_true rfl⟩)
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1033, of_decide_eq_true rfl⟩)
(.accept ⟨1034, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1092, of_decide_eq_true rfl⟩)
(.accept ⟨1093, of_decide_eq_true rfl⟩)))
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1147, of_decide_eq_true rfl⟩)
(.accept ⟨1148, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1206, of_decide_eq_true rfl⟩)
(.accept ⟨1207, of_decide_eq_true rfl⟩))))
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.accept ⟨1039, of_decide_eq_true rfl⟩)
(.accept ⟨1099, of_decide_eq_true rfl⟩))
(.split ⟨115, of_decide_eq_true rfl⟩
(.accept ⟨1153, of_decide_eq_true rfl⟩)
(.accept ⟨1213, of_decide_eq_true rfl⟩)))))
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1035, of_decide_eq_true rfl⟩)
(.accept ⟨1036, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1094, of_decide_eq_true rfl⟩)
(.accept ⟨1095, of_decide_eq_true rfl⟩)))
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1149, of_decide_eq_true rfl⟩)
(.accept ⟨1150, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1208, of_decide_eq_true rfl⟩)
(.accept ⟨1209, of_decide_eq_true rfl⟩))))
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.accept ⟨1040, of_decide_eq_true rfl⟩)
(.accept ⟨1100, of_decide_eq_true rfl⟩))
(.split ⟨115, of_decide_eq_true rfl⟩
(.accept ⟨1154, of_decide_eq_true rfl⟩)
(.accept ⟨1214, of_decide_eq_true rfl⟩)))))
(.reject ⟨477, of_decide_eq_true rfl⟩))
(.reject ⟨284, of_decide_eq_true rfl⟩)))
(.reject ⟨930, of_decide_eq_true rfl⟩))))))))
(.reject ⟨1046, of_decide_eq_true rfl⟩))
(.reject ⟨349, of_decide_eq_true rfl⟩))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked427 : Certificate.checkMask projection candidates clauses 13144160376333611317967072351099918293271338875459564609132261797243831218695063329196260961 3055623141734837457801446625322200091624241498672091301834905950902683303414639284475478416 cert427 = true := by
  decide +kernel
/-- The coverage subtree at node 415; `checked415` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert415 : Certificate 303 1228 1652 := .split ⟨242, of_decide_eq_true rfl⟩ cert416 cert427
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked415 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055623141734837457801446625322200091624241498672091301834905950902683303414639284475478416 cert415 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055623141734837457801446625322200091624241498672091301834905950902683303414639284475478416 13144160376333611317967072351099918293271338875459564609132261797243831218695063329196260961 3055623141734837464868834884435737409957431501643765365144841538405159135901064089645957520 ⟨242, of_decide_eq_true rfl⟩ cert416 cert427 (by decide +kernel) checked416 checked427
/-- The coverage subtree at node 428; `checked428` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert428 : Certificate 303 1228 1652 := (.reject ⟨177, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked428 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208656116211826273 3055623141734837457801446625322200091624241498672091301834905950902683303414621692289434000 cert428 = true := by
  decide +kernel
/-- The coverage subtree at node 414; `checked414` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert414 : Certificate 303 1228 1652 := .split ⟨44, of_decide_eq_true rfl⟩ cert415 cert428
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked414 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055623141734837457801446625322200091624241498672091301834905950902683303414621692289434000 cert414 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055623141734837457801446625322200091624241498672091301834905950902683303414621692289434000 13144160376333611310899684091986380974938148872487890545822326209741355386208656116211826273 3055623141734837457801446625322200091624241498672091301834905950902683303414639284475478416 ⟨44, of_decide_eq_true rfl⟩ cert415 cert428 (by decide +kernel) checked415 checked428
/-- The coverage subtree at node 429; `checked429` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert429 : Certificate 303 1228 1652 := (.reject ⟨218, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked429 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148875342385931234245971857927325107628796791275105 3055623141734837457801446625322200091624241495817595916422986188786111364515631419523940752 cert429 = true := by
  decide +kernel
/-- The coverage subtree at node 413; `checked413` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert413 : Certificate 303 1228 1652 := .split ⟨151, of_decide_eq_true rfl⟩ cert414 cert429
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked413 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055623141734837457801446625322200091624241495817595916422986188786111364515631419523940752 cert413 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055623141734837457801446625322200091624241495817595916422986188786111364515631419523940752 13144160376333611310899684091986380974938148875342385931234245971857927325107628796791275105 3055623141734837457801446625322200091624241498672091301834905950902683303414621692289434000 ⟨151, of_decide_eq_true rfl⟩ cert414 cert429 (by decide +kernel) checked414 checked429
/-- The coverage subtree at node 430; `checked430` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert430 : Certificate 303 1228 1652 := (.reject ⟨225, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked430 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326210360325405851328661475343969 3055623141734837457801446625322200091624241495817595916422986188167141344872941282074378640 cert430 = true := by
  decide +kernel
/-- The coverage subtree at node 412; `checked412` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert412 : Certificate 303 1228 1652 := .split ⟨89, of_decide_eq_true rfl⟩ cert413 cert430
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked412 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055623141734837457801446625322200091624241495817595916422986188167141344872941282074378640 cert412 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055623141734837457801446625322200091624241495817595916422986188167141344872941282074378640 13144160376333611310899684091986380974938148872487890545822326210360325405851328661475343969 3055623141734837457801446625322200091624241495817595916422986188786111364515631419523940752 ⟨89, of_decide_eq_true rfl⟩ cert413 cert430 (by decide +kernel) checked413 checked430
/-- The coverage subtree at node 431; `checked431` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert431 : Certificate 303 1228 1652 := (.split ⟨3, of_decide_eq_true rfl⟩
(.reject ⟨242, of_decide_eq_true rfl⟩)
(.split ⟨212, of_decide_eq_true rfl⟩
(.reject ⟨3, of_decide_eq_true rfl⟩)
(.split ⟨272, of_decide_eq_true rfl⟩
(.reject ⟨4, of_decide_eq_true rfl⟩)
(.split ⟨277, of_decide_eq_true rfl⟩
(.reject ⟨5, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨243, of_decide_eq_true rfl⟩)
(.split ⟨242, of_decide_eq_true rfl⟩
(.reject ⟨246, of_decide_eq_true rfl⟩)
(.split ⟨289, of_decide_eq_true rfl⟩
(.reject ⟨247, of_decide_eq_true rfl⟩)
(.split ⟨294, of_decide_eq_true rfl⟩
(.reject ⟨248, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨350, of_decide_eq_true rfl⟩)
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨887, of_decide_eq_true rfl⟩)
(.split ⟨271, of_decide_eq_true rfl⟩
(.reject ⟨370, of_decide_eq_true rfl⟩)
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨1071, of_decide_eq_true rfl⟩)
(.split ⟨283, of_decide_eq_true rfl⟩
(.reject ⟨1077, of_decide_eq_true rfl⟩)
(.split ⟨295, of_decide_eq_true rfl⟩
(.reject ⟨1078, of_decide_eq_true rfl⟩)
(.split ⟨224, of_decide_eq_true rfl⟩
(.reject ⟨1279, of_decide_eq_true rfl⟩)
(.split ⟨225, of_decide_eq_true rfl⟩
(.reject ⟨1282, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨89, of_decide_eq_true rfl⟩
(.split ⟨151, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨82, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1216, of_decide_eq_true rfl⟩)
(.accept ⟨1217, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1218, of_decide_eq_true rfl⟩)
(.accept ⟨1219, of_decide_eq_true rfl⟩))
(.reject ⟨477, of_decide_eq_true rfl⟩))
(.reject ⟨284, of_decide_eq_true rfl⟩)))
(.reject ⟨1046, of_decide_eq_true rfl⟩))
(.reject ⟨340, of_decide_eq_true rfl⟩))
(.reject ⟨177, of_decide_eq_true rfl⟩))
(.reject ⟨218, of_decide_eq_true rfl⟩))
(.reject ⟨206, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.split ⟨82, of_decide_eq_true rfl⟩
(.accept ⟨1223, of_decide_eq_true rfl⟩)
(.reject ⟨351, of_decide_eq_true rfl⟩))
(.split ⟨62, of_decide_eq_true rfl⟩
(.split ⟨99, of_decide_eq_true rfl⟩
(.split ⟨82, of_decide_eq_true rfl⟩
(.accept ⟨1224, of_decide_eq_true rfl⟩)
(.accept ⟨1226, of_decide_eq_true rfl⟩))
(.reject ⟨477, of_decide_eq_true rfl⟩))
(.reject ⟨284, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨930, of_decide_eq_true rfl⟩)))))))))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked431 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386217645723280522849 3055623141734837457801446625322200091624241495817595916422986188167141344863934082819637648 cert431 = true := by
  decide +kernel
/-- The coverage subtree at node 411; `checked411` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert411 : Certificate 303 1228 1652 := .split ⟨53, of_decide_eq_true rfl⟩ cert412 cert431
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked411 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055623141734837457801446625322200091624241495817595916422986188167141344863934082819637648 cert411 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055623141734837457801446625322200091624241495817595916422986188167141344863934082819637648 13144160376333611310899684091986380974938148872487890545822326209741355386217645723280522849 3055623141734837457801446625322200091624241495817595916422986188167141344872941282074378640 ⟨53, of_decide_eq_true rfl⟩ cert412 cert431 (by decide +kernel) checked412 checked431
/-- The coverage subtree at node 432; `checked432` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert432 : Certificate 303 1228 1652 := (.reject ⟨1260, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked432 : Certificate.checkMask projection candidates clauses 13144222541738162534229953514767399327543161429506740214287006267738467031145765090697723489 3055560976330286234471177202541181739019228938798746247958306130170029699926807516147696016 cert432 = true := by
  decide +kernel
/-- The coverage subtree at node 410; `checked410` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert410 : Certificate 303 1228 1652 := .split ⟨285, of_decide_eq_true rfl⟩ cert411 cert432
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked410 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055560976330286234471177202541181739019228938798746247958306130170029699926807516147696016 cert410 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055560976330286234471177202541181739019228938798746247958306130170029699926807516147696016 13144222541738162534229953514767399327543161429506740214287006267738467031145765090697723489 3055623141734837457801446625322200091624241495817595916422986188167141344863934082819637648 ⟨285, of_decide_eq_true rfl⟩ cert411 cert432 (by decide +kernel) checked411 checked432
/-- The coverage subtree at node 433; `checked433` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert433 : Certificate 303 1228 1652 := (.reject ⟨1108, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked433 : Certificate.checkMask projection candidates clauses 13144160376333614929402472758117487961531430393985010960509347011008981619258138771311083105 3055560976330282615968388536410074752425947417301625833271285328902403466877307268862394768 cert433 = true := by
  decide +kernel
/-- The coverage subtree at node 409; `checked409` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert409 : Certificate 303 1228 1652 := .split ⟨251, of_decide_eq_true rfl⟩ cert410 cert433
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked409 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055560976330282615968388536410074752425947417301625833271285328902403466877307268862394768 cert409 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055560976330282615968388536410074752425947417301625833271285328902403466877307268862394768 13144160376333614929402472758117487961531430393985010960509347011008981619258138771311083105 3055560976330286234471177202541181739019228938798746247958306130170029699926807516147696016 ⟨251, of_decide_eq_true rfl⟩ cert410 cert433 (by decide +kernel) checked410 checked433
/-- The coverage subtree at node 434; `checked434` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert434 : Certificate 303 1228 1652 := (.reject ⟨1080, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked434 : Certificate.checkMask projection candidates clauses 13144160376333727102988921408181804545923157560395743815806991850305394843792646437155421793 3055560976330166823879151220214651181440938729393772563286619688338364009293299355732754832 cert434 = true := by
  decide +kernel
/-- The coverage subtree at node 408; `checked408` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert408 : Certificate 303 1228 1652 := .split ⟨256, of_decide_eq_true rfl⟩ cert409 cert434
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked408 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055560976330166823879151220214651181440938729393772563286619688338364009293299355732754832 cert408 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055560976330166823879151220214651181440938729393772563286619688338364009293299355732754832 13144160376333727102988921408181804545923157560395743815806991850305394843792646437155421793 3055560976330282615968388536410074752425947417301625833271285328902403466877307268862394768 ⟨256, of_decide_eq_true rfl⟩ cert409 cert434 (by decide +kernel) checked409 checked434
/-- The coverage subtree at node 435; `checked435` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert435 : Certificate 303 1228 1652 := (.reject ⟨932, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked435 : Certificate.checkMask projection candidates clauses 13144160376333611310899684105150417433507797209727644006281130249603242311277277430814654049 3055560976330166823879151207050614722871290392154019102827815648476477084224660448943882640 cert435 = true := by
  decide +kernel
/-- The coverage subtree at node 407; `checked407` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert407 : Certificate 303 1228 1652 := .split ⟨213, of_decide_eq_true rfl⟩ cert408 cert435
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked407 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055560976330166823879151207050614722871290392154019102827815648476477084224660448943882640 cert407 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055560976330166823879151207050614722871290392154019102827815648476477084224660448943882640 13144160376333611310899684105150417433507797209727644006281130249603242311277277430814654049 3055560976330166823879151220214651181440938729393772563286619688338364009293299355732754832 ⟨213, of_decide_eq_true rfl⟩ cert408 cert435 (by decide +kernel) checked408 checked435
/-- The coverage subtree at node 436; `checked436` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert436 : Certificate 303 1228 1652 := (.reject ⟨852, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked436 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986384113489016565828272463717037813574563437386360756043038305 3055560976330166823879151207050611584320422698813637184933104044643269033046938216926626192 cert436 = true := by
  decide +kernel
/-- The coverage subtree at node 406; `checked406` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert406 : Certificate 303 1228 1652 := .split ⟨191, of_decide_eq_true rfl⟩ cert407 cert436
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked406 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055560976330166823879151207050611584320422698813637184933104044643269033046938216926626192 cert406 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055560976330166823879151207050611584320422698813637184933104044643269033046938216926626192 13144160376333611310899684091986384113489016565828272463717037813574563437386360756043038305 3055560976330166823879151207050614722871290392154019102827815648476477084224660448943882640 ⟨191, of_decide_eq_true rfl⟩ cert407 cert436 (by decide +kernel) checked407 checked436
/-- The coverage subtree at node 437; `checked437` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert437 : Certificate 303 1228 1652 := (.reject ⟨221, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked437 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386496868900177493601 3055560976330166823879151207050611584320422698813637184933104044643269032758707840774914448 cert437 = true := by
  decide +kernel
/-- The coverage subtree at node 405; `checked405` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert405 : Certificate 303 1228 1652 := .split ⟨58, of_decide_eq_true rfl⟩ cert406 cert437
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked405 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055560976330166823879151207050611584320422698813637184933104044643269032758707840774914448 cert405 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055560976330166823879151207050611584320422698813637184933104044643269032758707840774914448 13144160376333611310899684091986380974938148872487890545822326209741355386496868900177493601 3055560976330166823879151207050611584320422698813637184933104044643269033046938216926626192 ⟨58, of_decide_eq_true rfl⟩ cert406 cert437 (by decide +kernel) checked406 checked437
/-- The coverage subtree at node 438; `checked438` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert438 : Certificate 303 1228 1652 := (.reject ⟨10, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked438 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781873 3055560976330166823879151207050611584320422698813637184933104044643269032758707840774914432 cert438 = true := by
  decide +kernel
/-- The coverage subtree at node 404; `checked404` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert404 : Certificate 303 1228 1652 := .split ⟨4, of_decide_eq_true rfl⟩ cert405 cert438
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked404 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055560976330166823879151207050611584320422698813637184933104044643269032758707840774914432 cert404 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055560976330166823879151207050611584320422698813637184933104044643269032758707840774914432 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781873 3055560976330166823879151207050611584320422698813637184933104044643269032758707840774914448 ⟨4, of_decide_eq_true rfl⟩ cert405 cert438 (by decide +kernel) checked405 checked438
/-- The coverage subtree at node 439; `checked439` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert439 : Certificate 303 1228 1652 := (.reject ⟨85, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked439 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524059336289 3055560976330166823879151207050611584320422698813637184933104044643269032758707840741360000 cert439 = true := by
  decide +kernel
/-- The coverage subtree at node 403; `checked403` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert403 : Certificate 303 1228 1652 := .split ⟨25, of_decide_eq_true rfl⟩ cert404 cert439
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked403 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055560976330166823879151207050611584320422698813637184933104044643269032758707840741360000 cert403 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055560976330166823879151207050611584320422698813637184933104044643269032758707840741360000 13144160376333611310899684091986380974938148872487890545822326209741355386208638524059336289 3055560976330166823879151207050611584320422698813637184933104044643269032758707840774914432 ⟨25, of_decide_eq_true rfl⟩ cert404 cert439 (by decide +kernel) checked404 checked439
/-- The coverage subtree at node 446; `checked446` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert446 : Certificate 303 1228 1652 := (.reject ⟨364, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked446 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487901434858067679772186214196076340608548449 3055560976330282615968388523246035155305431389575974951293947977912019625508661958116721028 cert446 = true := by
  decide +kernel
/-- The coverage subtree at node 448; `checked448` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert448 : Certificate 303 1228 1652 := (.reject ⟨116, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked448 : Certificate.checkMask projection candidates clauses 13144160376333727102988921408181804545923157560395754704842733320336225671780084253738188385 3055560976330170442381939873181718570913704223165242095996303138615606400974154292272382340 cert448 = true := by
  decide +kernel
/-- The coverage subtree at node 451; `checked451` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert451 : Certificate 303 1228 1652 := (.reject ⟨159, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked451 : Certificate.checkMask projection candidates clauses 13144160376333730721491710074312911532516439081892875119529754121603851904829584501023489633 3055560991507267544392659573608907731379164159811925111404122347127764619009843773186326916 cert451 = true := by
  decide +kernel
/-- The coverage subtree at node 454; `checked454` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert454 : Certificate 303 1228 1652 := (.reject ⟨606, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked454 : Certificate.checkMask projection candidates clauses 13144160376333730721491710074312911532516439081892875119529754121603851904829584501057044065 3055560991507267544392659573608907731379164159811925111404143263362668384794968468755661188 cert454 = true := by
  decide +kernel
/-- The coverage subtree at node 456; `checked456` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert456 : Certificate 303 1228 1652 := (.reject ⟨607, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked456 : Certificate.checkMask projection candidates clauses 13144160376333730721491710074312911532516439081892875119529774404013455556500008448308330081 3055560991507267544392659573608910869930031853152307029298834584786272784302266753521631620 cert456 = true := by
  decide +kernel
/-- The coverage subtree at node 459; `checked459` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert459 : Certificate 303 1228 1652 := (.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨283, of_decide_eq_true rfl⟩
(.split ⟨213, of_decide_eq_true rfl⟩
(.split ⟨82, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨271, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨4, of_decide_eq_true rfl⟩)
(.accept ⟨5, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨13, of_decide_eq_true rfl⟩)
(.accept ⟨14, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨22, of_decide_eq_true rfl⟩)
(.accept ⟨23, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨31, of_decide_eq_true rfl⟩)
(.accept ⟨32, of_decide_eq_true rfl⟩))))
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨40, of_decide_eq_true rfl⟩)
(.accept ⟨41, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨49, of_decide_eq_true rfl⟩)
(.accept ⟨50, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨58, of_decide_eq_true rfl⟩)
(.accept ⟨59, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨67, of_decide_eq_true rfl⟩)
(.accept ⟨68, of_decide_eq_true rfl⟩)))))
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨103, of_decide_eq_true rfl⟩)
(.accept ⟨104, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨112, of_decide_eq_true rfl⟩)
(.accept ⟨113, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨121, of_decide_eq_true rfl⟩)
(.accept ⟨122, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨130, of_decide_eq_true rfl⟩)
(.accept ⟨131, of_decide_eq_true rfl⟩))))
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨139, of_decide_eq_true rfl⟩)
(.accept ⟨140, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨148, of_decide_eq_true rfl⟩)
(.accept ⟨149, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨157, of_decide_eq_true rfl⟩)
(.accept ⟨158, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨166, of_decide_eq_true rfl⟩)
(.accept ⟨167, of_decide_eq_true rfl⟩))))))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨202, of_decide_eq_true rfl⟩)
(.accept ⟨203, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨211, of_decide_eq_true rfl⟩)
(.accept ⟨212, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨220, of_decide_eq_true rfl⟩)
(.accept ⟨221, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨229, of_decide_eq_true rfl⟩)
(.accept ⟨230, of_decide_eq_true rfl⟩))))
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨238, of_decide_eq_true rfl⟩)
(.accept ⟨239, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨247, of_decide_eq_true rfl⟩)
(.accept ⟨248, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨256, of_decide_eq_true rfl⟩)
(.accept ⟨257, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨265, of_decide_eq_true rfl⟩)
(.accept ⟨266, of_decide_eq_true rfl⟩)))))
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨301, of_decide_eq_true rfl⟩)
(.accept ⟨302, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨310, of_decide_eq_true rfl⟩)
(.accept ⟨311, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨319, of_decide_eq_true rfl⟩)
(.accept ⟨320, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨330, of_decide_eq_true rfl⟩)
(.accept ⟨331, of_decide_eq_true rfl⟩))))
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨339, of_decide_eq_true rfl⟩)
(.accept ⟨340, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨348, of_decide_eq_true rfl⟩)
(.accept ⟨349, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨357, of_decide_eq_true rfl⟩)
(.accept ⟨358, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨366, of_decide_eq_true rfl⟩)
(.accept ⟨367, of_decide_eq_true rfl⟩)))))))
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨271, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨8, of_decide_eq_true rfl⟩)
(.accept ⟨17, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨26, of_decide_eq_true rfl⟩)
(.accept ⟨35, of_decide_eq_true rfl⟩)))
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨44, of_decide_eq_true rfl⟩)
(.accept ⟨53, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨62, of_decide_eq_true rfl⟩)
(.accept ⟨71, of_decide_eq_true rfl⟩))))
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨107, of_decide_eq_true rfl⟩)
(.accept ⟨116, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨125, of_decide_eq_true rfl⟩)
(.accept ⟨134, of_decide_eq_true rfl⟩)))
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨143, of_decide_eq_true rfl⟩)
(.accept ⟨152, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨161, of_decide_eq_true rfl⟩)
(.accept ⟨170, of_decide_eq_true rfl⟩)))))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨206, of_decide_eq_true rfl⟩)
(.accept ⟨215, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨224, of_decide_eq_true rfl⟩)
(.accept ⟨233, of_decide_eq_true rfl⟩)))
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨242, of_decide_eq_true rfl⟩)
(.accept ⟨251, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨260, of_decide_eq_true rfl⟩)
(.accept ⟨269, of_decide_eq_true rfl⟩))))
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨305, of_decide_eq_true rfl⟩)
(.accept ⟨314, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨325, of_decide_eq_true rfl⟩)
(.accept ⟨334, of_decide_eq_true rfl⟩)))
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨343, of_decide_eq_true rfl⟩)
(.accept ⟨352, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨361, of_decide_eq_true rfl⟩)
(.accept ⟨370, of_decide_eq_true rfl⟩))))))))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨271, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨76, of_decide_eq_true rfl⟩)
(.accept ⟨77, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨85, of_decide_eq_true rfl⟩)
(.accept ⟨86, of_decide_eq_true rfl⟩)))
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨175, of_decide_eq_true rfl⟩)
(.accept ⟨176, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨184, of_decide_eq_true rfl⟩)
(.accept ⟨185, of_decide_eq_true rfl⟩))))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨274, of_decide_eq_true rfl⟩)
(.accept ⟨275, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨283, of_decide_eq_true rfl⟩)
(.accept ⟨284, of_decide_eq_true rfl⟩)))
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨375, of_decide_eq_true rfl⟩)
(.accept ⟨376, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨384, of_decide_eq_true rfl⟩)
(.accept ⟨385, of_decide_eq_true rfl⟩)))))
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨271, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨277, of_decide_eq_true rfl⟩
(.accept ⟨80, of_decide_eq_true rfl⟩)
(.accept ⟨89, of_decide_eq_true rfl⟩))
(.split ⟨277, of_decide_eq_true rfl⟩
(.accept ⟨179, of_decide_eq_true rfl⟩)
(.accept ⟨188, of_decide_eq_true rfl⟩)))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨277, of_decide_eq_true rfl⟩
(.accept ⟨278, of_decide_eq_true rfl⟩)
(.accept ⟨287, of_decide_eq_true rfl⟩))
(.split ⟨277, of_decide_eq_true rfl⟩
(.accept ⟨379, of_decide_eq_true rfl⟩)
(.accept ⟨388, of_decide_eq_true rfl⟩))))))
(.reject ⟨931, of_decide_eq_true rfl⟩))
(.reject ⟨930, of_decide_eq_true rfl⟩)))
(.split ⟨271, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨402, of_decide_eq_true rfl⟩)
(.accept ⟨403, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨411, of_decide_eq_true rfl⟩)
(.accept ⟨412, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨483, of_decide_eq_true rfl⟩)
(.accept ⟨484, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨492, of_decide_eq_true rfl⟩)
(.accept ⟨493, of_decide_eq_true rfl⟩))))
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨406, of_decide_eq_true rfl⟩)
(.accept ⟨415, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨487, of_decide_eq_true rfl⟩)
(.accept ⟨496, of_decide_eq_true rfl⟩)))))
(.reject ⟨372, of_decide_eq_true rfl⟩))
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨420, of_decide_eq_true rfl⟩)
(.accept ⟨421, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨429, of_decide_eq_true rfl⟩)
(.accept ⟨430, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨438, of_decide_eq_true rfl⟩)
(.accept ⟨439, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨447, of_decide_eq_true rfl⟩)
(.accept ⟨448, of_decide_eq_true rfl⟩))))
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨501, of_decide_eq_true rfl⟩)
(.accept ⟨502, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨510, of_decide_eq_true rfl⟩)
(.accept ⟨511, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨519, of_decide_eq_true rfl⟩)
(.accept ⟨520, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨528, of_decide_eq_true rfl⟩)
(.accept ⟨529, of_decide_eq_true rfl⟩)))))
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨424, of_decide_eq_true rfl⟩)
(.accept ⟨433, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨442, of_decide_eq_true rfl⟩)
(.accept ⟨451, of_decide_eq_true rfl⟩)))
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨505, of_decide_eq_true rfl⟩)
(.accept ⟨514, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨523, of_decide_eq_true rfl⟩)
(.accept ⟨532, of_decide_eq_true rfl⟩)))))))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨456, of_decide_eq_true rfl⟩)
(.accept ⟨457, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨465, of_decide_eq_true rfl⟩)
(.accept ⟨466, of_decide_eq_true rfl⟩)))
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨537, of_decide_eq_true rfl⟩)
(.accept ⟨538, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨546, of_decide_eq_true rfl⟩)
(.accept ⟨547, of_decide_eq_true rfl⟩))))
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨277, of_decide_eq_true rfl⟩
(.accept ⟨460, of_decide_eq_true rfl⟩)
(.accept ⟨469, of_decide_eq_true rfl⟩))
(.split ⟨277, of_decide_eq_true rfl⟩
(.accept ⟨541, of_decide_eq_true rfl⟩)
(.accept ⟨550, of_decide_eq_true rfl⟩)))))
(.reject ⟨931, of_decide_eq_true rfl⟩))
(.reject ⟨930, of_decide_eq_true rfl⟩)))
(.reject ⟨373, of_decide_eq_true rfl⟩)))
(.reject ⟨887, of_decide_eq_true rfl⟩))
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨271, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨564, of_decide_eq_true rfl⟩)
(.accept ⟨565, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨573, of_decide_eq_true rfl⟩)
(.accept ⟨574, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨591, of_decide_eq_true rfl⟩)
(.accept ⟨592, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨601, of_decide_eq_true rfl⟩)
(.accept ⟨602, of_decide_eq_true rfl⟩))))
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨621, of_decide_eq_true rfl⟩)
(.accept ⟨622, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨630, of_decide_eq_true rfl⟩)
(.accept ⟨631, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨648, of_decide_eq_true rfl⟩)
(.accept ⟨649, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨658, of_decide_eq_true rfl⟩)
(.accept ⟨659, of_decide_eq_true rfl⟩)))))
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨568, of_decide_eq_true rfl⟩)
(.accept ⟨577, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨596, of_decide_eq_true rfl⟩)
(.accept ⟨606, of_decide_eq_true rfl⟩)))
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨625, of_decide_eq_true rfl⟩)
(.accept ⟨634, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨653, of_decide_eq_true rfl⟩)
(.accept ⟨663, of_decide_eq_true rfl⟩))))))
(.reject ⟨370, of_decide_eq_true rfl⟩))
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨678, of_decide_eq_true rfl⟩)
(.accept ⟨679, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨687, of_decide_eq_true rfl⟩)
(.accept ⟨688, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨696, of_decide_eq_true rfl⟩)
(.accept ⟨697, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨705, of_decide_eq_true rfl⟩)
(.accept ⟨706, of_decide_eq_true rfl⟩))))
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨723, of_decide_eq_true rfl⟩)
(.accept ⟨724, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨733, of_decide_eq_true rfl⟩)
(.accept ⟨734, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨743, of_decide_eq_true rfl⟩)
(.accept ⟨744, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨753, of_decide_eq_true rfl⟩)
(.accept ⟨754, of_decide_eq_true rfl⟩)))))
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨773, of_decide_eq_true rfl⟩)
(.accept ⟨774, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨782, of_decide_eq_true rfl⟩)
(.accept ⟨783, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨791, of_decide_eq_true rfl⟩)
(.accept ⟨792, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨802, of_decide_eq_true rfl⟩)
(.accept ⟨803, of_decide_eq_true rfl⟩))))
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨822, of_decide_eq_true rfl⟩)
(.accept ⟨823, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨832, of_decide_eq_true rfl⟩)
(.accept ⟨833, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨842, of_decide_eq_true rfl⟩)
(.accept ⟨843, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨854, of_decide_eq_true rfl⟩)
(.accept ⟨855, of_decide_eq_true rfl⟩))))))
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨682, of_decide_eq_true rfl⟩)
(.accept ⟨691, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨700, of_decide_eq_true rfl⟩)
(.accept ⟨709, of_decide_eq_true rfl⟩)))
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨728, of_decide_eq_true rfl⟩)
(.accept ⟨738, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨748, of_decide_eq_true rfl⟩)
(.accept ⟨758, of_decide_eq_true rfl⟩))))
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨777, of_decide_eq_true rfl⟩)
(.accept ⟨786, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨797, of_decide_eq_true rfl⟩)
(.accept ⟨808, of_decide_eq_true rfl⟩)))
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨827, of_decide_eq_true rfl⟩)
(.accept ⟨837, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨849, of_decide_eq_true rfl⟩)
(.accept ⟨862, of_decide_eq_true rfl⟩))))))))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨271, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨582, of_decide_eq_true rfl⟩)
(.accept ⟨583, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨611, of_decide_eq_true rfl⟩)
(.accept ⟨612, of_decide_eq_true rfl⟩)))
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨639, of_decide_eq_true rfl⟩)
(.accept ⟨640, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨668, of_decide_eq_true rfl⟩)
(.accept ⟨669, of_decide_eq_true rfl⟩))))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨714, of_decide_eq_true rfl⟩)
(.accept ⟨715, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨763, of_decide_eq_true rfl⟩)
(.accept ⟨764, of_decide_eq_true rfl⟩)))
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨813, of_decide_eq_true rfl⟩)
(.accept ⟨814, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨867, of_decide_eq_true rfl⟩)
(.accept ⟨868, of_decide_eq_true rfl⟩)))))
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨271, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.accept ⟨586, of_decide_eq_true rfl⟩)
(.accept ⟨616, of_decide_eq_true rfl⟩))
(.split ⟨115, of_decide_eq_true rfl⟩
(.accept ⟨643, of_decide_eq_true rfl⟩)
(.accept ⟨673, of_decide_eq_true rfl⟩)))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.accept ⟨718, of_decide_eq_true rfl⟩)
(.accept ⟨768, of_decide_eq_true rfl⟩))
(.split ⟨115, of_decide_eq_true rfl⟩
(.accept ⟨817, of_decide_eq_true rfl⟩)
(.accept ⟨872, of_decide_eq_true rfl⟩))))))
(.reject ⟨931, of_decide_eq_true rfl⟩))
(.reject ⟨930, of_decide_eq_true rfl⟩)))
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨271, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨877, of_decide_eq_true rfl⟩)
(.accept ⟨878, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨886, of_decide_eq_true rfl⟩)
(.accept ⟨887, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨904, of_decide_eq_true rfl⟩)
(.accept ⟨905, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨914, of_decide_eq_true rfl⟩)
(.accept ⟨915, of_decide_eq_true rfl⟩))))
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨934, of_decide_eq_true rfl⟩)
(.accept ⟨935, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨943, of_decide_eq_true rfl⟩)
(.accept ⟨944, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨961, of_decide_eq_true rfl⟩)
(.accept ⟨962, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨971, of_decide_eq_true rfl⟩)
(.accept ⟨972, of_decide_eq_true rfl⟩)))))
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨881, of_decide_eq_true rfl⟩)
(.accept ⟨890, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨909, of_decide_eq_true rfl⟩)
(.accept ⟨919, of_decide_eq_true rfl⟩)))
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨938, of_decide_eq_true rfl⟩)
(.accept ⟨947, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨966, of_decide_eq_true rfl⟩)
(.accept ⟨976, of_decide_eq_true rfl⟩))))))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨895, of_decide_eq_true rfl⟩)
(.accept ⟨896, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨924, of_decide_eq_true rfl⟩)
(.accept ⟨925, of_decide_eq_true rfl⟩)))
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨952, of_decide_eq_true rfl⟩)
(.accept ⟨953, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨981, of_decide_eq_true rfl⟩)
(.accept ⟨982, of_decide_eq_true rfl⟩))))
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.accept ⟨899, of_decide_eq_true rfl⟩)
(.accept ⟨929, of_decide_eq_true rfl⟩))
(.split ⟨115, of_decide_eq_true rfl⟩
(.accept ⟨956, of_decide_eq_true rfl⟩)
(.accept ⟨986, of_decide_eq_true rfl⟩)))))
(.reject ⟨930, of_decide_eq_true rfl⟩)))
(.reject ⟨373, of_decide_eq_true rfl⟩))
(.reject ⟨372, of_decide_eq_true rfl⟩)))
(.reject ⟨371, of_decide_eq_true rfl⟩)))
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨8, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨887, of_decide_eq_true rfl⟩)
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨271, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨593, of_decide_eq_true rfl⟩)
(.accept ⟨603, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨650, of_decide_eq_true rfl⟩)
(.accept ⟨660, of_decide_eq_true rfl⟩)))
(.reject ⟨370, of_decide_eq_true rfl⟩))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨725, of_decide_eq_true rfl⟩)
(.accept ⟨735, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨745, of_decide_eq_true rfl⟩)
(.accept ⟨755, of_decide_eq_true rfl⟩)))
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨824, of_decide_eq_true rfl⟩)
(.accept ⟨834, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨844, of_decide_eq_true rfl⟩)
(.accept ⟨856, of_decide_eq_true rfl⟩)))))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨271, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.accept ⟨613, of_decide_eq_true rfl⟩)
(.accept ⟨670, of_decide_eq_true rfl⟩))
(.split ⟨17, of_decide_eq_true rfl⟩
(.accept ⟨765, of_decide_eq_true rfl⟩)
(.accept ⟨869, of_decide_eq_true rfl⟩)))
(.reject ⟨931, of_decide_eq_true rfl⟩))
(.reject ⟨930, of_decide_eq_true rfl⟩)))
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨271, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨906, of_decide_eq_true rfl⟩)
(.accept ⟨916, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨963, of_decide_eq_true rfl⟩)
(.accept ⟨973, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.accept ⟨926, of_decide_eq_true rfl⟩)
(.accept ⟨983, of_decide_eq_true rfl⟩))
(.reject ⟨930, of_decide_eq_true rfl⟩)))
(.reject ⟨373, of_decide_eq_true rfl⟩))
(.reject ⟨372, of_decide_eq_true rfl⟩)))
(.reject ⟨371, of_decide_eq_true rfl⟩)))
(.reject ⟨9, of_decide_eq_true rfl⟩)))
(.reject ⟨6, of_decide_eq_true rfl⟩)))
(.split ⟨212, of_decide_eq_true rfl⟩
(.reject ⟨3, of_decide_eq_true rfl⟩)
(.split ⟨272, of_decide_eq_true rfl⟩
(.reject ⟨4, of_decide_eq_true rfl⟩)
(.split ⟨277, of_decide_eq_true rfl⟩
(.reject ⟨5, of_decide_eq_true rfl⟩)
(.split ⟨1, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨271, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨94, of_decide_eq_true rfl⟩)
(.accept ⟨95, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨193, of_decide_eq_true rfl⟩)
(.accept ⟨194, of_decide_eq_true rfl⟩)))
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨292, of_decide_eq_true rfl⟩)
(.accept ⟨293, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨393, of_decide_eq_true rfl⟩)
(.accept ⟨394, of_decide_eq_true rfl⟩))))
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨271, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.accept ⟨98, of_decide_eq_true rfl⟩)
(.accept ⟨197, of_decide_eq_true rfl⟩))
(.split ⟨17, of_decide_eq_true rfl⟩
(.accept ⟨296, of_decide_eq_true rfl⟩)
(.accept ⟨397, of_decide_eq_true rfl⟩)))))
(.split ⟨271, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨474, of_decide_eq_true rfl⟩)
(.accept ⟨475, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨555, of_decide_eq_true rfl⟩)
(.accept ⟨556, of_decide_eq_true rfl⟩)))
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.accept ⟨478, of_decide_eq_true rfl⟩)
(.accept ⟨559, of_decide_eq_true rfl⟩))))
(.reject ⟨373, of_decide_eq_true rfl⟩)))
(.reject ⟨930, of_decide_eq_true rfl⟩))
(.reject ⟨8, of_decide_eq_true rfl⟩))
(.reject ⟨887, of_decide_eq_true rfl⟩))
(.reject ⟨371, of_decide_eq_true rfl⟩))))))
(.reject ⟨1046, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.reject ⟨343, of_decide_eq_true rfl⟩)
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨341, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.reject ⟨344, of_decide_eq_true rfl⟩)
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨8, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨346, of_decide_eq_true rfl⟩)
(.split ⟨271, of_decide_eq_true rfl⟩
(.reject ⟨347, of_decide_eq_true rfl⟩)
(.split ⟨277, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.reject ⟨352, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.accept ⟨859, of_decide_eq_true rfl⟩)
(.reject ⟨930, of_decide_eq_true rfl⟩))
(.reject ⟨372, of_decide_eq_true rfl⟩)))
(.reject ⟨5, of_decide_eq_true rfl⟩))
(.reject ⟨349, of_decide_eq_true rfl⟩))))
(.reject ⟨9, of_decide_eq_true rfl⟩)))
(.reject ⟨6, of_decide_eq_true rfl⟩))))))
(.reject ⟨934, of_decide_eq_true rfl⟩))
(.reject ⟨815, of_decide_eq_true rfl⟩))
(.reject ⟨246, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked459 : Certificate.checkMask projection candidates clauses 13144160376333730721491710074312914671067306775233257037424486007846663607677730680325586529 3055623156911818774790317255503463402317366719802448843178738626452652210548095893346795908 cert459 = true := by
  decide +kernel
/-- The coverage subtree at node 460; `checked460` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert460 : Certificate 303 1228 1652 := (.split ⟨82, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1069, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨1071, of_decide_eq_true rfl⟩)
(.split ⟨271, of_decide_eq_true rfl⟩
(.reject ⟨1075, of_decide_eq_true rfl⟩)
(.split ⟨277, of_decide_eq_true rfl⟩
(.reject ⟨1076, of_decide_eq_true rfl⟩)
(.split ⟨283, of_decide_eq_true rfl⟩
(.reject ⟨1077, of_decide_eq_true rfl⟩)
(.split ⟨295, of_decide_eq_true rfl⟩
(.reject ⟨1078, of_decide_eq_true rfl⟩)
(.split ⟨225, of_decide_eq_true rfl⟩
(.reject ⟨1282, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨213, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨992, of_decide_eq_true rfl⟩)
(.accept ⟨993, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1001, of_decide_eq_true rfl⟩)
(.accept ⟨1002, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1010, of_decide_eq_true rfl⟩)
(.accept ⟨1011, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1019, of_decide_eq_true rfl⟩)
(.accept ⟨1020, of_decide_eq_true rfl⟩))))
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1046, of_decide_eq_true rfl⟩)
(.accept ⟨1047, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1056, of_decide_eq_true rfl⟩)
(.accept ⟨1057, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1066, of_decide_eq_true rfl⟩)
(.accept ⟨1067, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1076, of_decide_eq_true rfl⟩)
(.accept ⟨1077, of_decide_eq_true rfl⟩)))))
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1106, of_decide_eq_true rfl⟩)
(.accept ⟨1107, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1115, of_decide_eq_true rfl⟩)
(.accept ⟨1116, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1124, of_decide_eq_true rfl⟩)
(.accept ⟨1125, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1133, of_decide_eq_true rfl⟩)
(.accept ⟨1134, of_decide_eq_true rfl⟩))))
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1160, of_decide_eq_true rfl⟩)
(.accept ⟨1161, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1170, of_decide_eq_true rfl⟩)
(.accept ⟨1171, of_decide_eq_true rfl⟩)))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1180, of_decide_eq_true rfl⟩)
(.accept ⟨1181, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1190, of_decide_eq_true rfl⟩)
(.accept ⟨1191, of_decide_eq_true rfl⟩))))))
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨996, of_decide_eq_true rfl⟩)
(.accept ⟨1005, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨1014, of_decide_eq_true rfl⟩)
(.accept ⟨1023, of_decide_eq_true rfl⟩)))
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨1051, of_decide_eq_true rfl⟩)
(.accept ⟨1061, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨1071, of_decide_eq_true rfl⟩)
(.accept ⟨1081, of_decide_eq_true rfl⟩))))
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨1110, of_decide_eq_true rfl⟩)
(.accept ⟨1119, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨1128, of_decide_eq_true rfl⟩)
(.accept ⟨1137, of_decide_eq_true rfl⟩)))
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨1165, of_decide_eq_true rfl⟩)
(.accept ⟨1175, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨1185, of_decide_eq_true rfl⟩)
(.accept ⟨1195, of_decide_eq_true rfl⟩)))))))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1028, of_decide_eq_true rfl⟩)
(.accept ⟨1029, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1086, of_decide_eq_true rfl⟩)
(.accept ⟨1087, of_decide_eq_true rfl⟩)))
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1142, of_decide_eq_true rfl⟩)
(.accept ⟨1143, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1200, of_decide_eq_true rfl⟩)
(.accept ⟨1201, of_decide_eq_true rfl⟩))))
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.accept ⟨1032, of_decide_eq_true rfl⟩)
(.accept ⟨1091, of_decide_eq_true rfl⟩))
(.split ⟨115, of_decide_eq_true rfl⟩
(.accept ⟨1146, of_decide_eq_true rfl⟩)
(.accept ⟨1205, of_decide_eq_true rfl⟩)))))
(.reject ⟨931, of_decide_eq_true rfl⟩))
(.reject ⟨930, of_decide_eq_true rfl⟩)))
(.split ⟨212, of_decide_eq_true rfl⟩
(.reject ⟨3, of_decide_eq_true rfl⟩)
(.split ⟨272, of_decide_eq_true rfl⟩
(.reject ⟨4, of_decide_eq_true rfl⟩)
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1037, of_decide_eq_true rfl⟩)
(.accept ⟨1038, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1096, of_decide_eq_true rfl⟩)
(.accept ⟨1097, of_decide_eq_true rfl⟩)))
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1151, of_decide_eq_true rfl⟩)
(.accept ⟨1152, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1210, of_decide_eq_true rfl⟩)
(.accept ⟨1211, of_decide_eq_true rfl⟩))))
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.accept ⟨1041, of_decide_eq_true rfl⟩)
(.accept ⟨1101, of_decide_eq_true rfl⟩))
(.split ⟨115, of_decide_eq_true rfl⟩
(.accept ⟨1155, of_decide_eq_true rfl⟩)
(.accept ⟨1215, of_decide_eq_true rfl⟩)))))
(.reject ⟨930, of_decide_eq_true rfl⟩)))))
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨8, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨1048, of_decide_eq_true rfl⟩)
(.accept ⟨1058, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨1068, of_decide_eq_true rfl⟩)
(.accept ⟨1078, of_decide_eq_true rfl⟩)))
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨1162, of_decide_eq_true rfl⟩)
(.accept ⟨1172, of_decide_eq_true rfl⟩))
(.split ⟨93, of_decide_eq_true rfl⟩
(.accept ⟨1182, of_decide_eq_true rfl⟩)
(.accept ⟨1192, of_decide_eq_true rfl⟩))))
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨272, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.accept ⟨1088, of_decide_eq_true rfl⟩)
(.accept ⟨1202, of_decide_eq_true rfl⟩))
(.reject ⟨931, of_decide_eq_true rfl⟩))
(.reject ⟨930, of_decide_eq_true rfl⟩)))
(.split ⟨212, of_decide_eq_true rfl⟩
(.reject ⟨3, of_decide_eq_true rfl⟩)
(.split ⟨272, of_decide_eq_true rfl⟩
(.reject ⟨4, of_decide_eq_true rfl⟩)
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨17, of_decide_eq_true rfl⟩
(.accept ⟨1098, of_decide_eq_true rfl⟩)
(.accept ⟨1212, of_decide_eq_true rfl⟩))
(.reject ⟨930, of_decide_eq_true rfl⟩)))))
(.reject ⟨9, of_decide_eq_true rfl⟩)))
(.reject ⟨6, of_decide_eq_true rfl⟩)))
(.reject ⟨934, of_decide_eq_true rfl⟩))
(.split ⟨3, of_decide_eq_true rfl⟩
(.reject ⟨242, of_decide_eq_true rfl⟩)
(.split ⟨212, of_decide_eq_true rfl⟩
(.reject ⟨3, of_decide_eq_true rfl⟩)
(.split ⟨272, of_decide_eq_true rfl⟩
(.reject ⟨4, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨243, of_decide_eq_true rfl⟩)
(.split ⟨289, of_decide_eq_true rfl⟩
(.reject ⟨247, of_decide_eq_true rfl⟩)
(.split ⟨294, of_decide_eq_true rfl⟩
(.reject ⟨248, of_decide_eq_true rfl⟩)
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨350, of_decide_eq_true rfl⟩)
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨224, of_decide_eq_true rfl⟩
(.reject ⟨1279, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨213, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.accept ⟨1220, of_decide_eq_true rfl⟩)
(.accept ⟨1221, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.accept ⟨1225, of_decide_eq_true rfl⟩)))
(.reject ⟨932, of_decide_eq_true rfl⟩))
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.accept ⟨1222, of_decide_eq_true rfl⟩)
(.reject ⟨9, of_decide_eq_true rfl⟩))
(.reject ⟨6, of_decide_eq_true rfl⟩))))
(.reject ⟨930, of_decide_eq_true rfl⟩)))))))))))))))))
(.reject ⟨1046, of_decide_eq_true rfl⟩))
(.reject ⟨345, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked460 : Certificate.checkMask projection candidates clauses 13144160376333730728559098333426451989400496778204931100734421595349139440164155485496065633 3055623156911818767722928996389926083984176716830774779868803038950176378061671088176316804 cert460 = true := by
  decide +kernel
/-- The coverage subtree at node 458; `checked458` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert458 : Certificate 303 1228 1652 := .split ⟨242, of_decide_eq_true rfl⟩ cert459 cert460
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked458 : Certificate.checkMask projection candidates clauses 13144160376333730721491710074312914671067306775233257037424486007846663607677730680325586529 3055623156911818767722928996389926083984176716830774779868803038950176378061671088176316804 cert458 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333730721491710074312914671067306775233257037424486007846663607677730680325586529 3055623156911818767722928996389926083984176716830774779868803038950176378061671088176316804 13144160376333730728559098333426451989400496778204931100734421595349139440164155485496065633 3055623156911818774790317255503463402317366719802448843178738626452652210548095893346795908 ⟨242, of_decide_eq_true rfl⟩ cert459 cert460 (by decide +kernel) checked459 checked460
/-- The coverage subtree at node 461; `checked461` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert461 : Certificate 303 1228 1652 := (.reject ⟨1082, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked461 : Certificate.checkMask projection candidates clauses 13144222541738281944821979497093933023672319332252106705889166065843775252614857246997528161 3055560991507267544392659573608907731379164159811925111404122980953064733124544521504375172 cert461 = true := by
  decide +kernel
/-- The coverage subtree at node 457; `checked457` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert457 : Certificate 303 1228 1652 := .split ⟨285, of_decide_eq_true rfl⟩ cert458 cert461
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked457 : Certificate.checkMask projection candidates clauses 13144160376333730721491710074312914671067306775233257037424486007846663607677730680325586529 3055560991507267544392659573608907731379164159811925111404122980953064733124544521504375172 cert457 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333730721491710074312914671067306775233257037424486007846663607677730680325586529 3055560991507267544392659573608907731379164159811925111404122980953064733124544521504375172 13144222541738281944821979497093933023672319332252106705889166065843775252614857246997528161 3055623156911818767722928996389926083984176716830774779868803038950176378061671088176316804 ⟨285, of_decide_eq_true rfl⟩ cert458 cert461 (by decide +kernel) checked458 checked461
/-- The coverage subtree at node 455; `checked455` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert455 : Certificate 303 1228 1652 := .split ⟨191, of_decide_eq_true rfl⟩ cert456 cert457
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked455 : Certificate.checkMask projection candidates clauses 13144160376333730721491710074312911532516439081892875119529774404013455556500008448308330081 3055560991507267544392659573608907731379164159811925111404122980953064733124544521504375172 cert455 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333730721491710074312911532516439081892875119529774404013455556500008448308330081 3055560991507267544392659573608907731379164159811925111404122980953064733124544521504375172 13144160376333730721491710074312914671067306775233257037424486007846663607677730680325586529 3055560991507267544392659573608910869930031853152307029298834584786272784302266753521631620 ⟨191, of_decide_eq_true rfl⟩ cert456 cert457 (by decide +kernel) checked456 checked457
/-- The coverage subtree at node 453; `checked453` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert453 : Certificate 303 1228 1652 := .split ⟨104, of_decide_eq_true rfl⟩ cert454 cert455
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked453 : Certificate.checkMask projection candidates clauses 13144160376333730721491710074312911532516439081892875119529754121603851904829584501057044065 3055560991507267544392659573608907731379164159811925111404122980953064733124544521504375172 cert453 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333730721491710074312911532516439081892875119529754121603851904829584501057044065 3055560991507267544392659573608907731379164159811925111404122980953064733124544521504375172 13144160376333730721491710074312911532516439081892875119529774404013455556500008448308330081 3055560991507267544392659573608907731379164159811925111404143263362668384794968468755661188 ⟨104, of_decide_eq_true rfl⟩ cert454 cert455 (by decide +kernel) checked454 checked455
/-- The coverage subtree at node 462; `checked462` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert462 : Certificate 303 1228 1652 := (.reject ⟨478, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked462 : Certificate.checkMask projection candidates clauses 13144160376333730721491710074312911532516439081892875119529754755429152018944285249408646753 3055560991507267544392659573608907731379164159811925111404122347127764619009843773152772484 cert462 = true := by
  decide +kernel
/-- The coverage subtree at node 452; `checked452` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert452 : Certificate 303 1228 1652 := .split ⟨99, of_decide_eq_true rfl⟩ cert453 cert462
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked452 : Certificate.checkMask projection candidates clauses 13144160376333730721491710074312911532516439081892875119529754121603851904829584501057044065 3055560991507267544392659573608907731379164159811925111404122347127764619009843773152772484 cert452 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333730721491710074312911532516439081892875119529754121603851904829584501057044065 3055560991507267544392659573608907731379164159811925111404122347127764619009843773152772484 13144160376333730721491710074312911532516439081892875119529754755429152018944285249408646753 3055560991507267544392659573608907731379164159811925111404122980953064733124544521504375172 ⟨99, of_decide_eq_true rfl⟩ cert453 cert462 (by decide +kernel) checked453 checked462
/-- The coverage subtree at node 450; `checked450` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert450 : Certificate 303 1228 1652 := .split ⟨25, of_decide_eq_true rfl⟩ cert451 cert452
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked450 : Certificate.checkMask projection candidates clauses 13144160376333730721491710074312911532516439081892875119529754121603851904829584501023489633 3055560991507267544392659573608907731379164159811925111404122347127764619009843773152772484 cert450 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333730721491710074312911532516439081892875119529754121603851904829584501023489633 3055560991507267544392659573608907731379164159811925111404122347127764619009843773152772484 13144160376333730721491710074312911532516439081892875119529754121603851904829584501057044065 3055560991507267544392659573608907731379164159811925111404122347127764619009843773186326916 ⟨25, of_decide_eq_true rfl⟩ cert451 cert452 (by decide +kernel) checked451 checked452
/-- The coverage subtree at node 463; `checked463` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert463 : Certificate 303 1228 1652 := (.reject ⟨138, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked463 : Certificate.checkMask projection candidates clauses 13144160391510831442005218440871207679575180540036678549624594131383636355914774229189181025 3055560976330166823879151207050611584320422701668121681309282337347980167924654044987081092 cert463 = true := by
  decide +kernel
/-- The coverage subtree at node 449; `checked449` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert449 : Certificate 303 1228 1652 := .split ⟨273, of_decide_eq_true rfl⟩ cert450 cert463
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked449 : Certificate.checkMask projection candidates clauses 13144160376333730721491710074312911532516439081892875119529754121603851904829584501023489633 3055560976330166823879151207050611584320422701668121681309282337347980167924654044987081092 cert449 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333730721491710074312911532516439081892875119529754121603851904829584501023489633 3055560976330166823879151207050611584320422701668121681309282337347980167924654044987081092 13144160391510831442005218440871207679575180540036678549624594131383636355914774229189181025 3055560991507267544392659573608907731379164159811925111404122347127764619009843773152772484 ⟨273, of_decide_eq_true rfl⟩ cert450 cert463 (by decide +kernel) checked450 checked463
/-- The coverage subtree at node 447; `checked447` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert447 : Certificate 303 1228 1652 := .split ⟨251, of_decide_eq_true rfl⟩ cert448 cert449
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked447 : Certificate.checkMask projection candidates clauses 13144160376333727102988921408181804545923157560395754704842733320336225671780084253738188385 3055560976330166823879151207050611584320422701668121681309282337347980167924654044987081092 cert447 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333727102988921408181804545923157560395754704842733320336225671780084253738188385 3055560976330166823879151207050611584320422701668121681309282337347980167924654044987081092 13144160376333730721491710074312911532516439081892875119529754121603851904829584501023489633 3055560976330170442381939873181718570913704223165242095996303138615606400974154292272382340 ⟨251, of_decide_eq_true rfl⟩ cert448 cert449 (by decide +kernel) checked448 checked449
/-- The coverage subtree at node 445; `checked445` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert445 : Certificate 303 1228 1652 := .split ⟨256, of_decide_eq_true rfl⟩ cert446 cert447
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked445 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487901434858067679772186214196076340608548449 3055560976330166823879151207050611584320422701668121681309282337347980167924654044987081092 cert445 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333611310899684091986380974938148872487901434858067679772186214196076340608548449 3055560976330166823879151207050611584320422701668121681309282337347980167924654044987081092 13144160376333727102988921408181804545923157560395754704842733320336225671780084253738188385 3055560976330282615968388523246035155305431389575974951293947977912019625508661958116721028 ⟨256, of_decide_eq_true rfl⟩ cert446 cert447 (by decide +kernel) checked446 checked447
/-- The coverage subtree at node 464; `checked464` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert464 : Certificate 303 1228 1652 := (.reject ⟨177, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked464 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487901434858067679772186214196093932794592865 3055560976330166823879151207050611584320422701668121681309282337347980167924636452801036676 cert464 = true := by
  decide +kernel
/-- The coverage subtree at node 444; `checked444` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert444 : Certificate 303 1228 1652 := .split ⟨44, of_decide_eq_true rfl⟩ cert445 cert464
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked444 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487901434858067679772186214196076340608548449 3055560976330166823879151207050611584320422701668121681309282337347980167924636452801036676 cert444 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333611310899684091986380974938148872487901434858067679772186214196076340608548449 3055560976330166823879151207050611584320422701668121681309282337347980167924636452801036676 13144160376333611310899684091986380974938148872487901434858067679772186214196093932794592865 3055560976330166823879151207050611584320422701668121681309282337347980167924654044987081092 ⟨44, of_decide_eq_true rfl⟩ cert445 cert464 (by decide +kernel) checked445 checked464
/-- The coverage subtree at node 465; `checked465` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert465 : Certificate 303 1228 1652 := (.reject ⟨218, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked465 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148875342396820269987441888758153095066613374041697 3055560976330166823879151207050611584320422698813626295897362575231408229025646180035543428 cert465 = true := by
  decide +kernel
/-- The coverage subtree at node 443; `checked443` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert443 : Certificate 303 1228 1652 := .split ⟨151, of_decide_eq_true rfl⟩ cert444 cert465
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked443 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487901434858067679772186214196076340608548449 3055560976330166823879151207050611584320422698813626295897362575231408229025646180035543428 cert443 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333611310899684091986380974938148872487901434858067679772186214196076340608548449 3055560976330166823879151207050611584320422698813626295897362575231408229025646180035543428 13144160376333611310899684091986380974938148875342396820269987441888758153095066613374041697 3055560976330166823879151207050611584320422701668121681309282337347980167924636452801036676 ⟨151, of_decide_eq_true rfl⟩ cert444 cert465 (by decide +kernel) checked444 checked465
/-- The coverage subtree at node 466; `checked466` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert466 : Certificate 303 1228 1652 := (.reject ⟨205, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked466 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487901434858067680391156233838766478058110561 3055560976330166823879151207050611584320422698813626295897362574612438209382956042585981316 cert466 = true := by
  decide +kernel
/-- The coverage subtree at node 442; `checked442` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert442 : Certificate 303 1228 1652 := .split ⟨89, of_decide_eq_true rfl⟩ cert443 cert466
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked442 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487901434858067679772186214196076340608548449 3055560976330166823879151207050611584320422698813626295897362574612438209382956042585981316 cert442 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333611310899684091986380974938148872487901434858067679772186214196076340608548449 3055560976330166823879151207050611584320422698813626295897362574612438209382956042585981316 13144160376333611310899684091986380974938148872487901434858067680391156233838766478058110561 3055560976330166823879151207050611584320422698813626295897362575231408229025646180035543428 ⟨89, of_decide_eq_true rfl⟩ cert443 cert466 (by decide +kernel) checked443 checked466
/-- The coverage subtree at node 467; `checked467` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert467 : Certificate 303 1228 1652 := (.reject ⟨158, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked467 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487901434858067679772186218807762359035936353 3055560976330166823879151207050611584320422698813626295897362574612438204771270024158593412 cert467 = true := by
  decide +kernel
/-- The coverage subtree at node 441; `checked441` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert441 : Certificate 303 1228 1652 := .split ⟨62, of_decide_eq_true rfl⟩ cert442 cert467
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked441 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487901434858067679772186214196076340608548449 3055560976330166823879151207050611584320422698813626295897362574612438204771270024158593412 cert441 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333611310899684091986380974938148872487901434858067679772186214196076340608548449 3055560976330166823879151207050611584320422698813626295897362574612438204771270024158593412 13144160376333611310899684091986380974938148872487901434858067679772186218807762359035936353 3055560976330166823879151207050611584320422698813626295897362574612438209382956042585981316 ⟨62, of_decide_eq_true rfl⟩ cert442 cert467 (by decide +kernel) checked442 checked467
/-- The coverage subtree at node 468; `checked468` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert468 : Certificate 303 1228 1652 := (.reject ⟨157, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked468 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487901434858067679772186214196076340608548453 3055560976330166823879151207050611584320422698813626295897362574612438204771270024158593408 cert468 = true := by
  decide +kernel
/-- The coverage subtree at node 440; `checked440` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert440 : Certificate 303 1228 1652 := .split ⟨2, of_decide_eq_true rfl⟩ cert441 cert468
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked440 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487901434858067679772186214196076340608548449 3055560976330166823879151207050611584320422698813626295897362574612438204771270024158593408 cert440 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333611310899684091986380974938148872487901434858067679772186214196076340608548449 3055560976330166823879151207050611584320422698813626295897362574612438204771270024158593408 13144160376333611310899684091986380974938148872487901434858067679772186214196076340608548453 3055560976330166823879151207050611584320422698813626295897362574612438204771270024158593412 ⟨2, of_decide_eq_true rfl⟩ cert441 cert468 (by decide +kernel) checked441 checked468
/-- The coverage subtree at node 402; `checked402` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert402 : Certificate 303 1228 1652 := .split ⟨133, of_decide_eq_true rfl⟩ cert403 cert440
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked402 : Certificate.checkMask projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055560976330166823879151207050611584320422698813626295897362574612438204771270024158593408 cert402 = true := by
  exact Certificate.checkMask_split projection candidates clauses 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 3055560976330166823879151207050611584320422698813626295897362574612438204771270024158593408 13144160376333611310899684091986380974938148872487901434858067679772186214196076340608548449 3055560976330166823879151207050611584320422698813637184933104044643269032758707840741360000 ⟨133, of_decide_eq_true rfl⟩ cert403 cert440 (by decide +kernel) checked403 checked440
/-- The coverage subtree at node 400; `checked400` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert400 : Certificate 303 1228 1652 := .split ⟨302, of_decide_eq_true rfl⟩ cert401 cert402
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked400 : Certificate.checkMask projection candidates clauses 4996016470995666965825901338348868330732275297824145543277764412323830187155291699292192353 3055560976330166823879151207050611584320422698813626295897362574612438204771270024158593408 cert400 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4996016470995666965825901338348868330732275297824145543277764412323830187155291699292192353 3055560976330166823879151207050611584320422698813626295897362574612438204771270024158593408 13144160376333611310899684091986380974938148872487890545822326209741355386208638524025781857 11203704881668111168952933960688124228526296273477371298441924372029963403824616848892182912 ⟨302, of_decide_eq_true rfl⟩ cert401 cert402 (by decide +kernel) checked401 checked402
/-- The coverage subtree at node 398; `checked398` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert398 : Certificate 303 1228 1652 := .split ⟨116, of_decide_eq_true rfl⟩ cert399 cert400
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked398 : Certificate.checkMask projection candidates clauses 4996016470995666965825901338348868330732275297824145543194687662587272945098803758024670817 3055560976330166823879151207050611584320422698813626295897362574612438204771270024158593408 cert398 = true := by
  exact Certificate.checkMask_split projection candidates clauses 4996016470995666965825901338348868330732275297824145543194687662587272945098803758024670817 3055560976330166823879151207050611584320422698813626295897362574612438204771270024158593408 4996016470995666965825901338348868330732275297824145543277764412323830187155291699292192353 3055560976330166823879151207050611584320422698813626295980439324348995446827757965426114944 ⟨116, of_decide_eq_true rfl⟩ cert399 cert400 (by decide +kernel) checked399 checked400
/-- The coverage subtree at node 396; `checked396` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert396 : Certificate 303 1228 1652 := .split ⟨301, of_decide_eq_true rfl⟩ cert397 cert398
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked396 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 3055560976330166823879151207050611584320422698813626295897362574612438204771270024158593408 cert396 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 3055560976330166823879151207050611584320422698813626295897362574612438204771270024158593408 4996016470995666965825901338348868330732275297824145543194687662587272945098803758024670817 7129632928999138996416042583869367906423359486145498797169643473321200804297943436525388160 ⟨301, of_decide_eq_true rfl⟩ cert397 cert398 (by decide +kernel) checked397 checked398
/-- The coverage subtree at node 469; `checked469` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert469 : Certificate 303 1228 1652 := (.reject ⟨68, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked469 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345662070369 3055560976330166823879151207050611584320422698813626295897362574612438204771270024154399104 cert469 = true := by
  decide +kernel
/-- The coverage subtree at node 395; `checked395` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert395 : Certificate 303 1228 1652 := .split ⟨22, of_decide_eq_true rfl⟩ cert396 cert469
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked395 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 3055560976330166823879151207050611584320422698813626295897362574612438204771270024154399104 cert395 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 3055560976330166823879151207050611584320422698813626295897362574612438204771270024154399104 921944518326694793289009961530112008629338510492273041922406763878510345572130345662070369 3055560976330166823879151207050611584320422698813626295897362574612438204771270024158593408 ⟨22, of_decide_eq_true rfl⟩ cert396 cert469 (by decide +kernel) checked396 checked469
/-- The coverage subtree at node 470; `checked470` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert470 : Certificate 303 1228 1652 := (.reject ⟨1300, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked470 : Certificate.checkMask projection candidates clauses 2958980494661180879557455649939490169680806904158209292558547213232891645335467051841273441 1018524999995680737610705518641233423268954305147690045261222125258056905007933317971001728 cert470 = true := by
  decide +kernel
/-- The coverage subtree at node 394; `checked394` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert394 : Certificate 303 1228 1652 := .split ⟨300, of_decide_eq_true rfl⟩ cert395 cert470
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked394 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018524999995680737610705518641233423268954305147690045261222125258056905007933317971001728 cert394 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018524999995680737610705518641233423268954305147690045261222125258056905007933317971001728 2958980494661180879557455649939490169680806904158209292558547213232891645335467051841273441 3055560976330166823879151207050611584320422698813626295897362574612438204771270024154399104 ⟨300, of_decide_eq_true rfl⟩ cert395 cert470 (by decide +kernel) checked395 checked470
/-- The coverage subtree at node 471; `checked471` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert471 : Certificate 303 1228 1652 := (.reject ⟨1251, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked471 : Certificate.checkMask projection candidates clauses 921946460995587019018080880992018832148245152899112094061928015690920084476415550866374241 1018523057326788511881634599179326599750047662740850993121700873445647166103648112762503552 cert471 = true := by
  decide +kernel
/-- The coverage subtree at node 393; `checked393` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert393 : Certificate 303 1228 1652 := .split ⟨280, of_decide_eq_true rfl⟩ cert394 cert471
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked393 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018523057326788511881634599179326599750047662740850993121700873445647166103648112762503552 cert393 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018523057326788511881634599179326599750047662740850993121700873445647166103648112762503552 921946460995587019018080880992018832148245152899112094061928015690920084476415550866374241 1018524999995680737610705518641233423268954305147690045261222125258056905007933317971001728 ⟨280, of_decide_eq_true rfl⟩ cert394 cert471 (by decide +kernel) checked394 checked471
/-- The coverage subtree at node 472; `checked472` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert472 : Certificate 303 1228 1652 := (.reject ⟨1253, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked472 : Certificate.checkMask projection candidates clauses 921948403664479244747151800453925655667151795305951146201449267503329823380700756074872417 1018519171989004060423492760255512952712234377927172888842658369820827688295077702345507200 cert472 = true := by
  decide +kernel
/-- The coverage subtree at node 392; `checked392` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert392 : Certificate 303 1228 1652 := .split ⟨281, of_decide_eq_true rfl⟩ cert393 cert472
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked392 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018519171989004060423492760255512952712234377927172888842658369820827688295077702345507200 cert392 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018519171989004060423492760255512952712234377927172888842658369820827688295077702345507200 921948403664479244747151800453925655667151795305951146201449267503329823380700756074872417 1018523057326788511881634599179326599750047662740850993121700873445647166103648112762503552 ⟨281, of_decide_eq_true rfl⟩ cert393 cert472 (by decide +kernel) checked393 checked472
/-- The coverage subtree at node 473; `checked473` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert473 : Certificate 303 1228 1652 := (.reject ⟨561, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked473 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273044580862755448342091379744466218565217 1018519171989004060423492760255512952712234377927172886184202378250995942487463581784818048 cert473 = true := by
  decide +kernel
/-- The coverage subtree at node 391; `checked391` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert391 : Certificate 303 1228 1652 := .split ⟨121, of_decide_eq_true rfl⟩ cert392 cert473
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked391 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018519171989004060423492760255512952712234377927172886184202378250995942487463581784818048 cert391 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018519171989004060423492760255512952712234377927172886184202378250995942487463581784818048 921944518326694793289009961530112008629338510492273044580862755448342091379744466218565217 1018519171989004060423492760255512952712234377927172888842658369820827688295077702345507200 ⟨121, of_decide_eq_true rfl⟩ cert392 cert473 (by decide +kernel) checked392 checked473
/-- The coverage subtree at node 474; `checked474` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert474 : Certificate 303 1228 1652 := (.reject ⟨1246, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked474 : Certificate.checkMask projection candidates clauses 921945489661140906153545421261065420388791831695692567992167389784715215024272948262125153 1018518200654557947558957300524559540952781056723753360114441752344791073035320979180568960 cert474 = true := by
  decide +kernel
/-- The coverage subtree at node 390; `checked390` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert390 : Certificate 303 1228 1652 := .split ⟨279, of_decide_eq_true rfl⟩ cert391 cert474
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked390 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018518200654557947558957300524559540952781056723753360114441752344791073035320979180568960 cert390 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018518200654557947558957300524559540952781056723753360114441752344791073035320979180568960 921945489661140906153545421261065420388791831695692567992167389784715215024272948262125153 1018519171989004060423492760255512952712234377927172886184202378250995942487463581784818048 ⟨279, of_decide_eq_true rfl⟩ cert391 cert474 (by decide +kernel) checked391 checked474
/-- The coverage subtree at node 475; `checked475` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert475 : Certificate 303 1228 1652 := (.reject ⟨1231, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked475 : Certificate.checkMask projection candidates clauses 921944639743500557397076893996481185099270175642700482681126842116785954253648170983407201 1018518079237752183450890368058190364482849391573325919355721674106515464353803153855037824 cert475 = true := by
  decide +kernel
/-- The coverage subtree at node 389; `checked389` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert389 : Certificate 303 1228 1652 := .split ⟨276, of_decide_eq_true rfl⟩ cert390 cert475
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked389 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018518079237752183450890368058190364482849391573325919355721674106515464353803153855037824 cert389 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018518079237752183450890368058190364482849391573325919355721674106515464353803153855037824 921944639743500557397076893996481185099270175642700482681126842116785954253648170983407201 1018518200654557947558957300524559540952781056723753360114441752344791073035320979180568960 ⟨276, of_decide_eq_true rfl⟩ cert390 cert475 (by decide +kernel) checked390 checked475
/-- The coverage subtree at node 476; `checked476` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert476 : Certificate 303 1228 1652 := (.reject ⟨1165, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked476 : Certificate.checkMask projection candidates clauses 921944518326694793289011646526778705544325677180715980649323866200036754357910414633516641 1018518079237752183450888683061523667567862224884882980628804571784989055568023084879397248 cert476 = true := by
  decide +kernel
/-- The coverage subtree at node 388; `checked388` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert388 : Certificate 303 1228 1652 := .split ⟨220, of_decide_eq_true rfl⟩ cert389 cert476
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked388 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018518079237752183450888683061523667567862224884882980628804571784989055568023084879397248 cert388 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018518079237752183450888683061523667567862224884882980628804571784989055568023084879397248 921944518326694793289011646526778705544325677180715980649323866200036754357910414633516641 1018518079237752183450890368058190364482849391573325919355721674106515464353803153855037824 ⟨220, of_decide_eq_true rfl⟩ cert389 cert476 (by decide +kernel) checked389 checked476
/-- The coverage subtree at node 477; `checked477` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert477 : Certificate 303 1228 1652 := (.reject ⟨1163, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked477 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345724984929 1018518079237752183450888683061523667567862224884882980628804571784989055568023084812288384 cert477 = true := by
  decide +kernel
/-- The coverage subtree at node 387; `checked387` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert387 : Certificate 303 1228 1652 := .split ⟨26, of_decide_eq_true rfl⟩ cert388 cert477
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked387 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018518079237752183450888683061523667567862224884882980628804571784989055568023084812288384 cert387 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018518079237752183450888683061523667567862224884882980628804571784989055568023084812288384 921944518326694793289009961530112008629338510492273041922406763878510345572130345724984929 1018518079237752183450888683061523667567862224884882980628804571784989055568023084879397248 ⟨26, of_decide_eq_true rfl⟩ cert388 cert477 (by decide +kernel) checked388 checked477
/-- The coverage subtree at node 478; `checked478` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert478 : Certificate 303 1228 1652 := (.reject ⟨769, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked478 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008677228996144332068746105108476957507560215943226113633 1018518079237752183450888683061523667519971739232823953805106227186541893579937487244050816 cert478 = true := by
  decide +kernel
/-- The coverage subtree at node 386; `checked386` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert386 : Certificate 303 1228 1652 := .split ⟨175, of_decide_eq_true rfl⟩ cert387 cert478
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked386 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018518079237752183450888683061523667519971739232823953805106227186541893579937487244050816 cert386 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018518079237752183450888683061523667519971739232823953805106227186541893579937487244050816 921944518326694793289009961530112008677228996144332068746105108476957507560215943226113633 1018518079237752183450888683061523667567862224884882980628804571784989055568023084812288384 ⟨175, of_decide_eq_true rfl⟩ cert387 cert478 (by decide +kernel) checked387 checked478
/-- The coverage subtree at node 479; `checked479` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert479 : Certificate 303 1228 1652 := (.reject ⟨1105, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked479 : Certificate.checkMask projection candidates clauses 921944518326696602540404294595665501925979271240833249265917164512323462096880469300526689 1018518079237750374199494349995970174223330978484263746461595826552728777055187363601400192 cert479 = true := by
  decide +kernel
/-- The coverage subtree at node 385; `checked385` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert385 : Certificate 303 1228 1652 := .split ⟨250, of_decide_eq_true rfl⟩ cert386 cert479
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked385 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018518079237750374199494349995970174223330978484263746461595826552728777055187363601400192 cert385 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018518079237750374199494349995970174223330978484263746461595826552728777055187363601400192 921944518326696602540404294595665501925979271240833249265917164512323462096880469300526689 1018518079237752183450888683061523667519971739232823953805106227186541893579937487244050816 ⟨250, of_decide_eq_true rfl⟩ cert386 cert479 (by decide +kernel) checked386 checked479
/-- The coverage subtree at node 480; `checked480` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert480 : Certificate 303 1228 1652 := (.reject ⟨227, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked480 : Certificate.checkMask projection candidates clauses 921944518326694793289010382779278682858085302164383776604136039458891947768575362901786209 1018518079237750374199493928746803499994584186812153011779866550972347174858742346357490048 cert480 = true := by
  decide +kernel
/-- The coverage subtree at node 384; `checked384` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert384 : Certificate 303 1228 1652 := .split ⟨218, of_decide_eq_true rfl⟩ cert385 cert480
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked384 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018518079237750374199493928746803499994584186812153011779866550972347174858742346357490048 cert384 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018518079237750374199493928746803499994584186812153011779866550972347174858742346357490048 921944518326694793289010382779278682858085302164383776604136039458891947768575362901786209 1018518079237750374199494349995970174223330978484263746461595826552728777055187363601400192 ⟨218, of_decide_eq_true rfl⟩ cert385 cert480 (by decide +kernel) checked385 checked480
/-- The coverage subtree at node 481; `checked481` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert481 : Certificate 303 1228 1652 := (.reject ⟨1114, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked481 : Certificate.checkMask projection candidates clauses 921944518326723741311319290578967901375590682469236359418573174019520209968132323940286049 1018518079237721426177184599697947607248332014835189694283700140831337310462740368075080064 cert481 = true := by
  decide +kernel
/-- The coverage subtree at node 383; `checked383` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert383 : Certificate 303 1228 1652 := .split ⟨254, of_decide_eq_true rfl⟩ cert384 cert481
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked383 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018518079237721426177184599697947607248332014835189694283700140831337310462740368075080064 cert383 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018518079237721426177184599697947607248332014835189694283700140831337310462740368075080064 921944518326723741311319290578967901375590682469236359418573174019520209968132323940286049 1018518079237750374199493928746803499994584186812153011779866550972347174858742346357490048 ⟨254, of_decide_eq_true rfl⟩ cert384 cert481 (by decide +kernel) checked384 checked481
/-- The coverage subtree at node 482; `checked482` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert482 : Certificate 303 1228 1652 := (.reject ⟨1099, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked482 : Certificate.checkMask projection candidates clauses 921944518326694906367222107346709101960378558039058054881376163918123665354927228385541729 1018518079237721313098972453881350513917291967288404681324730740791723990679943485347414400 cert482 = true := by
  decide +kernel
/-- The coverage subtree at node 382; `checked382` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert382 : Certificate 303 1228 1652 := .split ⟨246, of_decide_eq_true rfl⟩ cert383 cert482
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked382 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018518079237721313098972453881350513917291967288404681324730740791723990679943485347414400 cert382 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018518079237721313098972453881350513917291967288404681324730740791723990679943485347414400 921944518326694906367222107346709101960378558039058054881376163918123665354927228385541729 1018518079237721426177184599697947607248332014835189694283700140831337310462740368075080064 ⟨246, of_decide_eq_true rfl⟩ cert383 cert482 (by decide +kernel) checked383 checked482
/-- The coverage subtree at node 483; `checked483` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert483 : Certificate 303 1228 1652 := (.reject ⟨1095, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked483 : Certificate.checkMask projection candidates clauses 921944518326694849828116034438410555294858534265665548401891463898317005463528787021708897 1018518079237721256559866380973051967251771943515012174845246040771917330788545043983581568 cert483 = true := by
  decide +kernel
/-- The coverage subtree at node 381; `checked381` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert381 : Certificate 303 1228 1652 := .split ⟨245, of_decide_eq_true rfl⟩ cert382 cert483
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked381 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018518079237721256559866380973051967251771943515012174845246040771917330788545043983581568 cert381 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018518079237721256559866380973051967251771943515012174845246040771917330788545043983581568 921944518326694849828116034438410555294858534265665548401891463898317005463528787021708897 1018518079237721313098972453881350513917291967288404681324730740791723990679943485347414400 ⟨245, of_decide_eq_true rfl⟩ cert382 cert483 (by decide +kernel) checked382 checked483
/-- The coverage subtree at node 484; `checked484` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert484 : Certificate 303 1228 1652 := (.reject ⟨1091, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked484 : Certificate.checkMask projection candidates clauses 921944518326694821558562997984261281962098522378969295162149113888413675517829566339792481 1018518079237721228290313344518902693919011931628315921605503690762014000842845823301665152 cert484 = true := by
  decide +kernel
/-- The coverage subtree at node 380; `checked380` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert380 : Certificate 303 1228 1652 := .split ⟨244, of_decide_eq_true rfl⟩ cert381 cert484
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked380 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018518079237721228290313344518902693919011931628315921605503690762014000842845823301665152 cert380 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018518079237721228290313344518902693919011931628315921605503690762014000842845823301665152 921944518326694821558562997984261281962098522378969295162149113888413675517829566339792481 1018518079237721256559866380973051967251771943515012174845246040771917330788545043983581568 ⟨244, of_decide_eq_true rfl⟩ cert381 cert484 (by decide +kernel) checked381 checked484
/-- The coverage subtree at node 485; `checked485` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert485 : Certificate 303 1228 1652 := (.reject ⟨1054, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked485 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112057669195818200716509389511632688404221371782255533145697 1018518079237721228290313344518902644879154623919872454138398821952120125043193913426395520 cert485 = true := by
  decide +kernel
/-- The coverage subtree at node 379; `checked379` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert379 : Certificate 303 1228 1652 := .split ⟨185, of_decide_eq_true rfl⟩ cert380 cert485
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked379 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018518079237721228290313344518902644879154623919872454138398821952120125043193913426395520 cert379 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018518079237721228290313344518902644879154623919872454138398821952120125043193913426395520 921944518326694793289009961530112057669195818200716509389511632688404221371782255533145697 1018518079237721228290313344518902693919011931628315921605503690762014000842845823301665152 ⟨185, of_decide_eq_true rfl⟩ cert380 cert485 (by decide +kernel) checked380 checked485
/-- The coverage subtree at node 486; `checked486` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert486 : Certificate 303 1228 1652 := (.reject ⟨1035, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked486 : Certificate.checkMask projection candidates clauses 921944518326694793295911707876902572416773266354550067374857872850680732127292869881675361 1018518079237721228283411598172112081091719868057595428685947712979949738488031389202596224 cert486 = true := by
  decide +kernel
/-- The coverage subtree at node 378; `checked378` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert378 : Certificate 303 1228 1652 := .split ⟨232, of_decide_eq_true rfl⟩ cert379 cert486
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked378 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018518079237721228283411598172112081091719868057595428685947712979949738488031389202596224 cert378 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018518079237721228283411598172112081091719868057595428685947712979949738488031389202596224 921944518326694793295911707876902572416773266354550067374857872850680732127292869881675361 1018518079237721228290313344518902644879154623919872454138398821952120125043193913426395520 ⟨232, of_decide_eq_true rfl⟩ cert379 cert486 (by decide +kernel) checked379 checked486
/-- The coverage subtree at node 487; `checked487` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert487 : Certificate 303 1228 1652 := (.reject ⟨884, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked487 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530312875884870884276715787183949409203825620946353194762288737 1018518079237721228283411598171911213836187494273152683424405067654634463113808540098183552 cert487 = true := by
  decide +kernel
/-- The coverage subtree at node 377; `checked377` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert377 : Certificate 303 1228 1652 := .split ⟨197, of_decide_eq_true rfl⟩ cert378 cert487
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked377 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018518079237721228283411598171911213836187494273152683424405067654634463113808540098183552 cert377 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018518079237721228283411598171911213836187494273152683424405067654634463113808540098183552 921944518326694793289009961530312875884870884276715787183949409203825620946353194762288737 1018518079237721228283411598172112081091719868057595428685947712979949738488031389202596224 ⟨197, of_decide_eq_true rfl⟩ cert378 cert487 (by decide +kernel) checked378 checked487
/-- The coverage subtree at node 488; `checked488` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert488 : Certificate 303 1228 1652 := (.reject ⟨862, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked488 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530137117036280057215328385080099594544174754993908201795927649 1018518079237721228283411598171886105429245947550097340266712236988970053692030683960131968 cert488 = true := by
  decide +kernel
/-- The coverage subtree at node 376; `checked376` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert376 : Certificate 303 1228 1652 := .split ⟨194, of_decide_eq_true rfl⟩ cert377 cert488
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked376 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018518079237721228283411598171886105429245947550097340266712236988970053692030683960131968 cert376 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018518079237721228283411598171886105429245947550097340266712236988970053692030683960131968 921944518326694793289009961530137117036280057215328385080099594544174754993908201795927649 1018518079237721228283411598171911213836187494273152683424405067654634463113808540098183552 ⟨194, of_decide_eq_true rfl⟩ cert377 cert488 (by decide +kernel) checked377 checked488
/-- The coverage subtree at node 489; `checked489` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert489 : Certificate 303 1228 1652 := (.reject ⟨859, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked489 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530124562832809283853800713501253179211342550283019273726901857 1018518079237721228283411598171873551225775174188569668687865821656137848981141755891106176 cert489 = true := by
  decide +kernel
/-- The coverage subtree at node 375; `checked375` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert375 : Certificate 303 1228 1652 := .split ⟨193, of_decide_eq_true rfl⟩ cert376 cert489
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked375 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018518079237721228283411598171873551225775174188569668687865821656137848981141755891106176 cert375 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018518079237721228283411598171873551225775174188569668687865821656137848981141755891106176 921944518326694793289009961530124562832809283853800713501253179211342550283019273726901857 1018518079237721228283411598171886105429245947550097340266712236988970053692030683960131968 ⟨193, of_decide_eq_true rfl⟩ cert376 cert489 (by decide +kernel) checked376 checked489
/-- The coverage subtree at node 490; `checked490` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert490 : Certificate 303 1228 1652 := (.reject ⟨799, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked490 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112014759320673955828475355794872479747080047086834392284769 1018518079237721228283411598171873545095793010725014235254477713054901114506185267156697472 cert490 = true := by
  decide +kernel
/-- The coverage subtree at node 374; `checked374` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert374 : Certificate 303 1228 1652 := .split ⟨182, of_decide_eq_true rfl⟩ cert375 cert490
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked374 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018518079237721228283411598171873545095793010725014235254477713054901114506185267156697472 cert374 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018518079237721228283411598171873545095793010725014235254477713054901114506185267156697472 921944518326694793289009961530112014759320673955828475355794872479747080047086834392284769 1018518079237721228283411598171873551225775174188569668687865821656137848981141755891106176 ⟨182, of_decide_eq_true rfl⟩ cert375 cert490 (by decide +kernel) checked375 checked490
/-- The coverage subtree at node 491; `checked491` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert491 : Certificate 303 1228 1652 := (.reject ⟨739, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked491 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629339971993910372825324967563343061855150001590419041 1018518079237721228283411598171873545095791549223376904351559509370068398223165611224154496 cert491 = true := by
  decide +kernel
/-- The coverage subtree at node 373; `checked373` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert373 : Certificate 303 1228 1652 := .split ⟨160, of_decide_eq_true rfl⟩ cert374 cert491
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked373 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018518079237721228283411598171873545095791549223376904351559509370068398223165611224154496 cert373 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018518079237721228283411598171873545095791549223376904351559509370068398223165611224154496 921944518326694793289009961530112008629339971993910372825324967563343061855150001590419041 1018518079237721228283411598171873545095793010725014235254477713054901114506185267156697472 ⟨160, of_decide_eq_true rfl⟩ cert374 cert491 (by decide +kernel) checked374 checked491
/-- The coverage subtree at node 492; `checked492` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert492 : Certificate 303 1228 1652 := (.reject ⟨732, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked492 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338601836125375103839151608812390339819074153660001 1018518079237721228283411598171873545095791457879524571170127121639766353455476882728370560 cert492 = true := by
  decide +kernel
/-- The coverage subtree at node 372; `checked372` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert372 : Certificate 303 1228 1652 := .split ⟨156, of_decide_eq_true rfl⟩ cert373 cert492
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked372 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018518079237721228283411598171873545095791457879524571170127121639766353455476882728370560 cert372 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018518079237721228283411598171873545095791457879524571170127121639766353455476882728370560 921944518326694793289009961530112008629338601836125375103839151608812390339819074153660001 1018518079237721228283411598171873545095791549223376904351559509370068398223165611224154496 ⟨156, of_decide_eq_true rfl⟩ cert373 cert492 (by decide +kernel) checked373 checked492
/-- The coverage subtree at node 493; `checked493` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert493 : Certificate 303 1228 1652 := (.reject ⟨719, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked493 : Certificate.checkMask projection candidates clauses 921944579035097675343043427763296596864304343067486762301766802997648149912889258320641633 1018518018529318346229378131938688956860825625304310850790767082520628549114717970065604992 cert493 = true := by
  decide +kernel
/-- The coverage subtree at node 371; `checked371` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert371 : Certificate 303 1228 1652 := .split ⟨275, of_decide_eq_true rfl⟩ cert372 cert493
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked371 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018518018529318346229378131938688956860825625304310850790767082520628549114717970065604992 cert371 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018518018529318346229378131938688956860825625304310850790767082520628549114717970065604992 921944579035097675343043427763296596864304343067486762301766802997648149912889258320641633 1018518079237721228283411598171873545095791457879524571170127121639766353455476882728370560 ⟨275, of_decide_eq_true rfl⟩ cert372 cert493 (by decide +kernel) checked372 checked493
/-- The coverage subtree at node 494; `checked494` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert494 : Certificate 303 1228 1652 := (.reject ⟨62, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked494 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345658924641 1018518018529318346229378131938688956860825625304310850790767082520628549114717970064556416 cert494 = true := by
  decide +kernel
/-- The coverage subtree at node 370; `checked370` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert370 : Certificate 303 1228 1652 := .split ⟨20, of_decide_eq_true rfl⟩ cert371 cert494
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked370 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018518018529318346229378131938688956860825625304310850790767082520628549114717970064556416 cert370 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018518018529318346229378131938688956860825625304310850790767082520628549114717970064556416 921944518326694793289009961530112008629338510492273041922406763878510345572130345658924641 1018518018529318346229378131938688956860825625304310850790767082520628549114717970065604992 ⟨20, of_decide_eq_true rfl⟩ cert371 cert494 (by decide +kernel) checked371 checked494
/-- The coverage subtree at node 495; `checked495` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert495 : Certificate 303 1228 1652 := (.reject ⟨674, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked495 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572132544681131617 1018518018529318346229378131938688956860825625304310850790767082520628549114715771041300864 cert495 = true := by
  decide +kernel
/-- The coverage subtree at node 369; `checked369` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert369 : Certificate 303 1228 1652 := .split ⟨41, of_decide_eq_true rfl⟩ cert370 cert495
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked369 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018518018529318346229378131938688956860825625304310850790767082520628549114715771041300864 cert369 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018518018529318346229378131938688956860825625304310850790767082520628549114715771041300864 921944518326694793289009961530112008629338510492273041922406763878510345572132544681131617 1018518018529318346229378131938688956860825625304310850790767082520628549114717970064556416 ⟨41, of_decide_eq_true rfl⟩ cert370 cert495 (by decide +kernel) checked370 checked495
/-- The coverage subtree at node 367; `checked367` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert367 : Certificate 303 1228 1652 := .split ⟨19, of_decide_eq_true rfl⟩ cert368 cert369
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked367 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657351777 1018518018529318346229378131938688956860825625304310850790767082520628549114715771041300864 cert367 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657351777 1018518018529318346229378131938688956860825625304310850790767082520628549114715771041300864 921944518326694793289009961530112008629338510492273041922406763878510345572130345657876065 1018518018529318346229378131938688956860825625304310850790767082520628549114715771041825152 ⟨19, of_decide_eq_true rfl⟩ cert368 cert369 (by decide +kernel) checked368 checked369
/-- The coverage subtree at node 365; `checked365` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert365 : Certificate 303 1228 1652 := .split ⟨18, of_decide_eq_true rfl⟩ cert366 cert367
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked365 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657089633 1018518018529318346229378131938688956860825625304310850790767082520628549114715771041300864 cert365 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657089633 1018518018529318346229378131938688956860825625304310850790767082520628549114715771041300864 921944518326694793289009961530112008629338510492273041922406763878510345572130345657351777 1018518018529318346229378131938688956860825625304310850790767082520628549114715771041563008 ⟨18, of_decide_eq_true rfl⟩ cert366 cert367 (by decide +kernel) checked366 checked367
/-- The coverage subtree at node 496; `checked496` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert496 : Certificate 303 1228 1652 := (.reject ⟨193, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked496 : Certificate.checkMask projection candidates clauses 921944518327157961645959226311806292569373262123686121861069326134668175908161998175649377 1018518018528855177872428867156994672920790873672897770852104520264470718778684118522741120 cert496 = true := by
  decide +kernel
/-- The coverage subtree at node 364; `checked364` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert364 : Certificate 303 1228 1652 := .split ⟨258, of_decide_eq_true rfl⟩ cert365 cert496
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked364 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657089633 1018518018528855177872428867156994672920790873672897770852104520264470718778684118522741120 cert364 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657089633 1018518018528855177872428867156994672920790873672897770852104520264470718778684118522741120 921944518327157961645959226311806292569373262123686121861069326134668175908161998175649377 1018518018529318346229378131938688956860825625304310850790767082520628549114715771041300864 ⟨258, of_decide_eq_true rfl⟩ cert365 cert496 (by decide +kernel) checked365 checked496
/-- The coverage subtree at node 497; `checked497` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert497 : Certificate 303 1228 1652 := (.reject ⟨234, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked497 : Certificate.checkMask projection candidates clauses 1940462506493937836423232805734801089155072707325241167240476988555700995453798698748788321 30361612134738206022952305592395056676839929645534034295587280068897015765431042432 cert497 = true := by
  decide +kernel
/-- The coverage subtree at node 363; `checked363` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert363 : Certificate 303 1228 1652 := .split ⟨299, of_decide_eq_true rfl⟩ cert364 cert497
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked363 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657089633 30361612134738206022952305592395056676839929645534034295587280068897015765431042432 cert363 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657089633 30361612134738206022952305592395056676839929645534034295587280068897015765431042432 1940462506493937836423232805734801089155072707325241167240476988555700995453798698748788321 1018518018528855177872428867156994672920790873672897770852104520264470718778684118522741120 ⟨299, of_decide_eq_true rfl⟩ cert364 cert497 (by decide +kernel) checked364 checked497
/-- The coverage subtree at node 498; `checked498` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert498 : Certificate 303 1228 1652 := (.reject ⟨634, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked498 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492316598065372644001833657521881611988156001 30361612134738206022952305592395056676839886089391068415463956756947264499099976064 cert498 = true := by
  decide +kernel
/-- The coverage subtree at node 362; `checked362` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert362 : Certificate 303 1228 1652 := .split ⟨135, of_decide_eq_true rfl⟩ cert363 cert498
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked362 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657089633 30361612134738206022952305592395056676839886089391068415463956756947264499099976064 cert362 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657089633 30361612134738206022952305592395056676839886089391068415463956756947264499099976064 921944518326694793289009961530112008629338510492316598065372644001833657521881611988156001 30361612134738206022952305592395056676839929645534034295587280068897015765431042432 ⟨135, of_decide_eq_true rfl⟩ cert363 cert498 (by decide +kernel) checked363 checked498
/-- The coverage subtree at node 499; `checked499` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert499 : Certificate 303 1228 1652 := (.reject ⟨579, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked499 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273212063590224347742077259434061541195361 30361612134738206022952305592395056676839885919249884954994725025259960783215870336 cert499 = true := by
  decide +kernel
/-- The coverage subtree at node 361; `checked361` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert361 : Certificate 303 1228 1652 := .split ⟨127, of_decide_eq_true rfl⟩ cert362 cert499
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked361 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657089633 30361612134738206022952305592395056676839885919249884954994725025259960783215870336 cert361 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657089633 30361612134738206022952305592395056676839885919249884954994725025259960783215870336 921944518326694793289009961530112008629338510492273212063590224347742077259434061541195361 30361612134738206022952305592395056676839886089391068415463956756947264499099976064 ⟨127, of_decide_eq_true rfl⟩ cert362 cert499 (by decide +kernel) checked362 checked499
/-- The coverage subtree at node 500; `checked500` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert500 : Certificate 303 1228 1652 := (.reject ⟨564, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked500 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273047239318747018173837187358586778467937 30361612134738206022952305592395056676839885913932972971855061533644732542094492032 cert500 = true := by
  decide +kernel
/-- The coverage subtree at node 360; `checked360` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert360 : Certificate 303 1228 1652 := .split ⟨122, of_decide_eq_true rfl⟩ cert361 cert500
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked360 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657089633 30361612134738206022952305592395056676839885913932972971855061533644732542094492032 cert360 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657089633 30361612134738206022952305592395056676839885913932972971855061533644732542094492032 921944518326694793289009961530112008629338510492273047239318747018173837187358586778467937 30361612134738206022952305592395056676839885919249884954994725025259960783215870336 ⟨122, of_decide_eq_true rfl⟩ cert361 cert500 (by decide +kernel) checked361 checked500
/-- The coverage subtree at node 501; `checked501` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert501 : Certificate 303 1228 1652 := (.reject ⟨554, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked501 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273042088560263351624829685106228192132705 30361612134738206022952305592395056676839885913766819472381947049531756659559448960 cert501 = true := by
  decide +kernel
/-- The coverage subtree at node 359; `checked359` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert359 : Certificate 303 1228 1652 := .split ⟨117, of_decide_eq_true rfl⟩ cert360 cert501
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked359 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657089633 30361612134738206022952305592395056676839885913766819472381947049531756659559448960 cert359 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657089633 30361612134738206022952305592395056676839885913766819472381947049531756659559448960 921944518326694793289009961530112008629338510492273042088560263351624829685106228192132705 30361612134738206022952305592395056676839885913932972971855061533644732542094492032 ⟨117, of_decide_eq_true rfl⟩ cert360 cert501 (by decide +kernel) checked360 checked501
/-- The coverage subtree at node 502; `checked502` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert502 : Certificate 303 1228 1652 := (.reject ⟨506, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked502 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922416905083312171407342319282732641 30361612134738206022952305592395056676839885913766809331177145223696544685933805952 cert502 = true := by
  decide +kernel
/-- The coverage subtree at node 358; `checked358` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert358 : Certificate 303 1228 1652 := .split ⟨103, of_decide_eq_true rfl⟩ cert359 cert502
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked358 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657089633 30361612134738206022952305592395056676839885913766809331177145223696544685933805952 cert358 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273041922406763878510345572130345657089633 30361612134738206022952305592395056676839885913766809331177145223696544685933805952 921944518326694793289009961530112008629338510492273041922416905083312171407342319282732641 30361612134738206022952305592395056676839885913766819472381947049531756659559448960 ⟨103, of_decide_eq_true rfl⟩ cert359 cert502 (by decide +kernel) checked359 checked502
/-- The coverage subtree at node 356; `checked356` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert356 : Certificate 303 1228 1652 := .split ⟨124, of_decide_eq_true rfl⟩ cert357 cert358
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked356 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 30361612134738206022952305592395056676839885913766809331177145223696544685933805952 cert356 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 30361612134738206022952305592395056676839885913766809331177145223696544685933805952 921944518326694793289009961530112008629338510492273041922406763878510345572130345657089633 30361612134738206022952305592395056676839885935034457263735799190157457650419319168 ⟨124, of_decide_eq_true rfl⟩ cert357 cert358 (by decide +kernel) checked357 checked358
/-- The coverage subtree at node 503; `checked503` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert503 : Certificate 303 1228 1652 := (.reject ⟨482, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked503 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654760098970456607340618877874781793 30361612134738206022952305592395056676839885913766808063526544995467143189230600576 cert503 = true := by
  decide +kernel
/-- The coverage subtree at node 355; `checked355` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert355 : Certificate 303 1228 1652 := .split ⟨100, of_decide_eq_true rfl⟩ cert356 cert503
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked355 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 30361612134738206022952305592395056676839885913766808063526544995467143189230600576 cert355 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 30361612134738206022952305592395056676839885913766808063526544995467143189230600576 921944518326694793289009961530112008629338510492273020654760098970456607340618877874781793 30361612134738206022952305592395056676839885913766809331177145223696544685933805952 ⟨100, of_decide_eq_true rfl⟩ cert356 cert503 (by decide +kernel) checked356 checked503
/-- The coverage subtree at node 504; `checked504` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert504 : Certificate 303 1228 1652 := (.reject ⟨474, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked504 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758910548018893375554974715526753 30361612134738206022952305592395056676839885913766807984298382481202805595686650240 cert504 = true := by
  decide +kernel
/-- The coverage subtree at node 354; `checked354` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert354 : Certificate 303 1228 1652 := .split ⟨96, of_decide_eq_true rfl⟩ cert355 cert504
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked354 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 30361612134738206022952305592395056676839885913766807984298382481202805595686650240 cert354 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 30361612134738206022952305592395056676839885913766807984298382481202805595686650240 921944518326694793289009961530112008629338510492273020654758910548018893375554974715526753 30361612134738206022952305592395056676839885913766808063526544995467143189230600576 ⟨96, of_decide_eq_true rfl⟩ cert355 cert504 (by decide +kernel) checked355 checked504
/-- The coverage subtree at node 505; `checked505` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert505 : Certificate 303 1228 1652 := (.reject ⟨190, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked505 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758870933937636243386177943551585 30361612134738206022952305592395056676839885913766807944684301224070636798914675072 cert505 = true := by
  decide +kernel
/-- The coverage subtree at node 353; `checked353` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert353 : Certificate 303 1228 1652 := .split ⟨95, of_decide_eq_true rfl⟩ cert354 cert505
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked353 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 30361612134738206022952305592395056676839885913766807944684301224070636798914675072 cert353 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 30361612134738206022952305592395056676839885913766807944684301224070636798914675072 921944518326694793289009961530112008629338510492273020654758870933937636243386177943551585 30361612134738206022952305592395056676839885913766807984298382481202805595686650240 ⟨95, of_decide_eq_true rfl⟩ cert354 cert505 (by decide +kernel) checked354 checked505
/-- The coverage subtree at node 506; `checked506` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert506 : Certificate 303 1228 1652 := (.reject ⟨465, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked506 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758851126897007677301779557564001 30361612134738206022952305592395056676839885913766807924877260595504552400528687488 cert506 = true := by
  decide +kernel
/-- The coverage subtree at node 352; `checked352` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert352 : Certificate 303 1228 1652 := .split ⟨94, of_decide_eq_true rfl⟩ cert353 cert506
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked352 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 30361612134738206022952305592395056676839885913766807924877260595504552400528687488 cert352 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 30361612134738206022952305592395056676839885913766807924877260595504552400528687488 921944518326694793289009961530112008629338510492273020654758851126897007677301779557564001 30361612134738206022952305592395056676839885913766807944684301224070636798914675072 ⟨94, of_decide_eq_true rfl⟩ cert353 cert506 (by decide +kernel) checked353 checked506
/-- The coverage subtree at node 507; `checked507` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert507 : Certificate 303 1228 1652 := (.reject ⟨463, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked507 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758836271616536252738480768073313 30361612134738206022952305592395056676839885913766807919925500438363031300932190592 cert507 = true := by
  decide +kernel
/-- The coverage subtree at node 351; `checked351` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert351 : Certificate 303 1228 1652 := .split ⟨92, of_decide_eq_true rfl⟩ cert352 cert507
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked351 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 30361612134738206022952305592395056676839885913766807919925500438363031300932190592 cert351 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 30361612134738206022952305592395056676839885913766807919925500438363031300932190592 921944518326694793289009961530112008629338510492273020654758836271616536252738480768073313 30361612134738206022952305592395056676839885913766807924877260595504552400528687488 ⟨92, of_decide_eq_true rfl⟩ cert352 cert507 (by decide +kernel) checked352 checked507
/-- The coverage subtree at node 508; `checked508` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert508 : Certificate 303 1228 1652 := (.reject ⟨425, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked508 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831339199192225051447966875233 30361612134738206022952305592395056676839885913766807919906157625249197234136891776 cert508 = true := by
  decide +kernel
/-- The coverage subtree at node 350; `checked350` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert350 : Certificate 303 1228 1652 := .split ⟨84, of_decide_eq_true rfl⟩ cert351 cert508
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked350 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 30361612134738206022952305592395056676839885913766807919906157625249197234136891776 cert350 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 30361612134738206022952305592395056676839885913766807919906157625249197234136891776 921944518326694793289009961530112008629338510492273020654758831339199192225051447966875233 30361612134738206022952305592395056676839885913766807919925500438363031300932190592 ⟨84, of_decide_eq_true rfl⟩ cert351 cert508 (by decide +kernel) checked351 checked508
/-- The coverage subtree at node 509; `checked509` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert509 : Certificate 303 1228 1652 := (.reject ⟨417, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked509 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273021983986827104772252015024441451920993 30361612134738206022952305592395056676839885912437579924121241752345390173856547200 cert509 = true := by
  decide +kernel
/-- The coverage subtree at node 349; `checked349` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert349 : Certificate 303 1228 1652 := .split ⟨120, of_decide_eq_true rfl⟩ cert350 cert509
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked349 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 30361612134738206022952305592395056676839885912437579924121241752345390173856547200 cert349 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 30361612134738206022952305592395056676839885912437579924121241752345390173856547200 921944518326694793289009961530112008629338510492273021983986827104772252015024441451920993 30361612134738206022952305592395056676839885913766807919906157625249197234136891776 ⟨120, of_decide_eq_true rfl⟩ cert350 cert509 (by decide +kernel) checked350 checked509
/-- The coverage subtree at node 510; `checked510` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert510 : Certificate 303 1228 1652 := (.reject ⟨359, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked510 : Certificate.checkMask projection candidates clauses 921944518326694793289010172154695345743711906328328387995623469110047180209439889793531489 30361612134738205812327722255280683281003830545096715286331050951247167665234592128 cert510 = true := by
  decide +kernel
/-- The coverage subtree at node 348; `checked348` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert348 : Certificate 303 1228 1652 := .split ⟨217, of_decide_eq_true rfl⟩ cert349 cert510
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked348 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 30361612134738205812327722255280683281003830545096715286331050951247167665234592128 cert348 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 30361612134738205812327722255280683281003830545096715286331050951247167665234592128 921944518326694793289010172154695345743711906328328387995623469110047180209439889793531489 30361612134738206022952305592395056676839885912437579924121241752345390173856547200 ⟨217, of_decide_eq_true rfl⟩ cert349 cert510 (by decide +kernel) checked349 checked510
/-- The coverage subtree at node 511; `checked511` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert511 : Certificate 303 1228 1652 := (.reject ⟨335, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked511 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319861101477700250816790113 30361612134738205812327722255280683281003830545096715286331046228880684795589378432 cert511 = true := by
  decide +kernel
/-- The coverage subtree at node 347; `checked347` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert347 : Certificate 303 1228 1652 := .split ⟨72, of_decide_eq_true rfl⟩ cert348 cert511
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked347 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 30361612134738205812327722255280683281003830545096715286331046228880684795589378432 cert347 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 30361612134738205812327722255280683281003830545096715286331046228880684795589378432 921944518326694793289009961530112008629338510492273020654758831319861101477700250816790113 30361612134738205812327722255280683281003830545096715286331050951247167665234592128 ⟨72, of_decide_eq_true rfl⟩ cert348 cert511 (by decide +kernel) checked348 checked511
/-- The coverage subtree at node 512; `checked512` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert512 : Certificate 303 1228 1652 := (.reject ⟨277, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked512 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856380264138885778423393 30361612134738205812327722255280683281003830545096715286331046227727763290982531456 cert512 = true := by
  decide +kernel
/-- The coverage subtree at node 346; `checked346` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert346 : Certificate 303 1228 1652 := .split ⟨60, of_decide_eq_true rfl⟩ cert347 cert512
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked346 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 30361612134738205812327722255280683281003830545096715286331046227727763290982531456 cert346 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 30361612134738205812327722255280683281003830545096715286331046227727763290982531456 921944518326694793289009961530112008629338510492273020654758831319856380264138885778423393 30361612134738205812327722255280683281003830545096715286331046228880684795589378432 ⟨60, of_decide_eq_true rfl⟩ cert347 cert512 (by decide +kernel) checked347 checked512
/-- The coverage subtree at node 513; `checked513` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert513 : Certificate 303 1228 1652 := (.reject ⟨24, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked513 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576545 30361612134738205812327722255280683281003830545096715286331046227727763290982531328 cert513 = true := by
  decide +kernel
/-- The coverage subtree at node 345; `checked345` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert345 : Certificate 303 1228 1652 := .split ⟨7, of_decide_eq_true rfl⟩ cert346 cert513
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked345 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 30361612134738205812327722255280683281003830545096715286331046227727763290982531328 cert345 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 30361612134738205812327722255280683281003830545096715286331046227727763290982531328 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576545 30361612134738205812327722255280683281003830545096715286331046227727763290982531456 ⟨7, of_decide_eq_true rfl⟩ cert346 cert513 (by decide +kernel) checked346 checked513
/-- The coverage subtree at node 514; `checked514` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert514 : Certificate 303 1228 1652 := (.reject ⟨266, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked514 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831329527785668134414569225825 30361612134738205812327722255280683281003830545096715286321374821170846257584881920 cert514 = true := by
  decide +kernel
/-- The coverage subtree at node 344; `checked344` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert344 : Certificate 303 1228 1652 := .split ⟨83, of_decide_eq_true rfl⟩ cert345 cert514
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked344 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 30361612134738205812327722255280683281003830545096715286321374821170846257584881920 cert344 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 30361612134738205812327722255280683281003830545096715286321374821170846257584881920 921944518326694793289009961530112008629338510492273020654758831329527785668134414569225825 30361612134738205812327722255280683281003830545096715286331046227727763290982531328 ⟨83, of_decide_eq_true rfl⟩ cert345 cert514 (by decide +kernel) checked345 checked514
/-- The coverage subtree at node 515; `checked515` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert515 : Certificate 303 1228 1652 := (.reject ⟨142, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked515 : Certificate.checkMask projection candidates clauses 921944518326694793289009961735800078294489265761644168474427644442698362315414864090152545 30361612134738205812122034185615532525734459397277046473198532837966648774666305792 cert515 = true := by
  decide +kernel
/-- The coverage subtree at node 343; `checked343` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert343 : Certificate 303 1228 1652 := .split ⟨207, of_decide_eq_true rfl⟩ cert344 cert515
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked343 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 30361612134738205812122034185615532525734459397277046473198532837966648774666305792 cert343 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 30361612134738205812122034185615532525734459397277046473198532837966648774666305792 921944518326694793289009961735800078294489265761644168474427644442698362315414864090152545 30361612134738205812327722255280683281003830545096715286321374821170846257584881920 ⟨207, of_decide_eq_true rfl⟩ cert344 cert515 (by decide +kernel) checked344 checked515
/-- The coverage subtree at node 516; `checked516` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert516 : Certificate 303 1228 1652 := (.reject ⟨233, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked516 : Certificate.checkMask projection candidates clauses 921944548680896234316026694646704302746821426779879880844438850879425281281596837502959201 7410693711189079005441891498049609446852537087366453638963935796269318334923008 cert516 = true := by
  decide +kernel
/-- The coverage subtree at node 342; `checked342` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert342 : Certificate 303 1228 1652 := .split ⟨274, of_decide_eq_true rfl⟩ cert343 cert516
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked342 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 7410693711189079005441891498049609446852537087366453638963935796269318334923008 cert342 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 7410693711189079005441891498049609446852537087366453638963935796269318334923008 921944548680896234316026694646704302746821426779879880844438850879425281281596837502959201 30361612134738205812122034185615532525734459397277046473198532837966648774666305792 ⟨274, of_decide_eq_true rfl⟩ cert343 cert516 (by decide +kernel) checked343 checked516
/-- The coverage subtree at node 517; `checked517` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert517 : Certificate 303 1228 1652 := (.reject ⟨230, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked517 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273031288582797599183362341673863414333025 7410693711189079005441891498049609446852526453542487359636952565812836092166400 cert517 = true := by
  decide +kernel
/-- The coverage subtree at node 341; `checked341` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert341 : Certificate 303 1228 1652 := .split ⟨123, of_decide_eq_true rfl⟩ cert342 cert517
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked341 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 7410693711189079005441891498049609446852526453542487359636952565812836092166400 cert341 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 7410693711189079005441891498049609446852526453542487359636952565812836092166400 921944518326694793289009961530112008629338510492273031288582797599183362341673863414333025 7410693711189079005441891498049609446852537087366453638963935796269318334923008 ⟨123, of_decide_eq_true rfl⟩ cert342 cert517 (by decide +kernel) checked342 checked517
/-- The coverage subtree at node 518; `checked518` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert518 : Certificate 303 1228 1652 := (.reject ⟨42, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked518 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171592801 7410693711189079005441891498049609446852526453542487359636952565812836092150016 cert518 = true := by
  decide +kernel
/-- The coverage subtree at node 340; `checked340` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert340 : Certificate 303 1228 1652 := .split ⟨14, of_decide_eq_true rfl⟩ cert341 cert518
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked340 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 7410693711189079005441891498049609446852526453542487359636952565812836092150016 cert340 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 7410693711189079005441891498049609446852526453542487359636952565812836092150016 921944518326694793289009961530112008629338510492273020654758831319856379111217381171592801 7410693711189079005441891498049609446852526453542487359636952565812836092166400 ⟨14, of_decide_eq_true rfl⟩ cert341 cert518 (by decide +kernel) checked341 checked518
/-- The coverage subtree at node 519; `checked519` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert519 : Certificate 303 1228 1652 := (.reject ⟨151, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked519 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319857559702838098582879841 7410693711189079005441891498049609446852526453542487359635771974192118680846592 cert519 = true := by
  decide +kernel
/-- The coverage subtree at node 339; `checked339` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert339 : Certificate 303 1228 1652 := .split ⟨70, of_decide_eq_true rfl⟩ cert340 cert519
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked339 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 7410693711189079005441891498049609446852526453542487359635771974192118680846592 cert339 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 7410693711189079005441891498049609446852526453542487359635771974192118680846592 921944518326694793289009961530112008629338510492273020654758831319857559702838098582879841 7410693711189079005441891498049609446852526453542487359636952565812836092150016 ⟨70, of_decide_eq_true rfl⟩ cert340 cert519 (by decide +kernel) checked340 checked519
/-- The coverage subtree at node 337; `checked337` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert337 : Certificate 303 1228 1652 := .split ⟨31, of_decide_eq_true rfl⟩ cert338 cert339
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked337 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217379024092769 7410693711189079005441891498049609446852526453542487359635771974192118680846592 cert337 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217379024092769 7410693711189079005441891498049609446852526453542487359635771974192118680846592 921944518326694793289009961530112008629338510492273020654758831319856379111217381171576417 7410693711189079005441891498049609446852526453542487359635771974192120828330240 ⟨31, of_decide_eq_true rfl⟩ cert338 cert339 (by decide +kernel) checked338 checked339
/-- The coverage subtree at node 520; `checked520` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert520 : Certificate 303 1228 1652 := (.reject ⟨69, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked520 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217379040869985 7410693711189079005441891498049609446852526453542487359635771974192118664069376 cert520 = true := by
  decide +kernel
/-- The coverage subtree at node 336; `checked336` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert336 : Certificate 303 1228 1652 := .split ⟨24, of_decide_eq_true rfl⟩ cert337 cert520
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked336 : Certificate.checkMask projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217379024092769 7410693711189079005441891498049609446852526453542487359635771974192118664069376 cert336 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289009961530112008629338510492273020654758831319856379111217379024092769 7410693711189079005441891498049609446852526453542487359635771974192118664069376 921944518326694793289009961530112008629338510492273020654758831319856379111217379040869985 7410693711189079005441891498049609446852526453542487359635771974192118680846592 ⟨24, of_decide_eq_true rfl⟩ cert337 cert520 (by decide +kernel) checked337 checked520
/-- The coverage subtree at node 334; `checked334` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert334 : Certificate 303 1228 1652 := .split ⟨221, of_decide_eq_true rfl⟩ cert335 cert336
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked334 : Certificate.checkMask projection candidates clauses 921944518326694793289006591536778614799364177115387143200924626676803561539657241072811617 7410693711189079005441891498049609446852526453542487359635771974192118664069376 cert334 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289006591536778614799364177115387143200924626676803561539657241072811617 7410693711189079005441891498049609446852526453542487359635771974192118664069376 921944518326694793289009961530112008629338510492273020654758831319856379111217379024092769 7410693711192448998775285328023942823738403907376692002688589545752256615350528 ⟨221, of_decide_eq_true rfl⟩ cert335 cert336 (by decide +kernel) checked335 checked336
/-- The coverage subtree at node 521; `checked521` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert521 : Certificate 303 1228 1652 := (.reject ⟨63, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked521 : Certificate.checkMask projection candidates clauses 921944518326694793289006591536778614799364177115408921272407566738465217514532874238344801 7410693711189079005441891498049609446830748382059547297974115999316485498536192 cert521 = true := by
  decide +kernel
/-- The coverage subtree at node 333; `checked333` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert333 : Certificate 303 1228 1652 := .split ⟨134, of_decide_eq_true rfl⟩ cert334 cert521
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked333 : Certificate.checkMask projection candidates clauses 921944518326694793289006591536778614799364177115387143200924626676803561539657241072811617 7410693711189079005441891498049609446830748382059547297974115999316485498536192 cert333 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289006591536778614799364177115387143200924626676803561539657241072811617 7410693711189079005441891498049609446830748382059547297974115999316485498536192 921944518326694793289006591536778614799364177115408921272407566738465217514532874238344801 7410693711189079005441891498049609446852526453542487359635771974192118664069376 ⟨134, of_decide_eq_true rfl⟩ cert334 cert521 (by decide +kernel) checked334 checked521
/-- The coverage subtree at node 522; `checked522` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert522 : Certificate 303 1228 1652 := (.reject ⟨56, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked522 : Certificate.checkMask projection candidates clauses 921944518326694793289006591536778614799364177115387143200924626676803561539657241072877153 7410693711189079005441891498049609446830748382059547297974115999316485498470656 cert522 = true := by
  decide +kernel
/-- The coverage subtree at node 332; `checked332` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert332 : Certificate 303 1228 1652 := .split ⟨16, of_decide_eq_true rfl⟩ cert333 cert522
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked332 : Certificate.checkMask projection candidates clauses 921944518326694793289006591536778614799364177115387143200924626676803561539657241072811617 7410693711189079005441891498049609446830748382059547297974115999316485498470656 cert332 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289006591536778614799364177115387143200924626676803561539657241072811617 7410693711189079005441891498049609446830748382059547297974115999316485498470656 921944518326694793289006591536778614799364177115387143200924626676803561539657241072877153 7410693711189079005441891498049609446830748382059547297974115999316485498536192 ⟨16, of_decide_eq_true rfl⟩ cert333 cert522 (by decide +kernel) checked333 checked522
/-- The coverage subtree at node 523; `checked523` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert523 : Certificate 303 1228 1652 := (.reject ⟨31, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked523 : Certificate.checkMask projection candidates clauses 921944518326694793289006591536778614799364177115387143200924626676803561539657241072811873 7410693711189079005441891498049609446830748382059547297974115999316485498470400 cert523 = true := by
  decide +kernel
/-- The coverage subtree at node 331; `checked331` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert331 : Certificate 303 1228 1652 := .split ⟨8, of_decide_eq_true rfl⟩ cert332 cert523
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked331 : Certificate.checkMask projection candidates clauses 921944518326694793289006591536778614799364177115387143200924626676803561539657241072811617 7410693711189079005441891498049609446830748382059547297974115999316485498470400 cert331 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289006591536778614799364177115387143200924626676803561539657241072811617 7410693711189079005441891498049609446830748382059547297974115999316485498470400 921944518326694793289006591536778614799364177115387143200924626676803561539657241072811873 7410693711189079005441891498049609446830748382059547297974115999316485498470656 ⟨8, of_decide_eq_true rfl⟩ cert332 cert523 (by decide +kernel) checked332 checked523
/-- The coverage subtree at node 524; `checked524` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert524 : Certificate 303 1228 1652 := (.reject ⟨49, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked524 : Certificate.checkMask projection candidates clauses 921944518326694793289007434035111963256857760459608612564383177837566765932547275560631905 7410693711188236507108543040556026102609279018600996137210911606426451010650112 cert524 = true := by
  decide +kernel
/-- The coverage subtree at node 330; `checked330` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert330 : Certificate 303 1228 1652 := .split ⟨219, of_decide_eq_true rfl⟩ cert331 cert524
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked330 : Certificate.checkMask projection candidates clauses 921944518326694793289006591536778614799364177115387143200924626676803561539657241072811617 7410693711188236507108543040556026102609279018600996137210911606426451010650112 cert330 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289006591536778614799364177115387143200924626676803561539657241072811617 7410693711188236507108543040556026102609279018600996137210911606426451010650112 921944518326694793289007434035111963256857760459608612564383177837566765932547275560631905 7410693711189079005441891498049609446830748382059547297974115999316485498470400 ⟨219, of_decide_eq_true rfl⟩ cert331 cert524 (by decide +kernel) checked331 checked524
/-- The coverage subtree at node 525; `checked525` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert525 : Certificate 303 1228 1652 := (.reject ⟨48, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked525 : Certificate.checkMask projection candidates clauses 921944518326694793289006591536778614799364177115387143200924626676803561539657249662746209 7410693711188236507108543040556026102609279018600996137210911606426442420715520 cert525 = true := by
  decide +kernel
/-- The coverage subtree at node 329; `checked329` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert329 : Certificate 303 1228 1652 := .split ⟨33, of_decide_eq_true rfl⟩ cert330 cert525
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked329 : Certificate.checkMask projection candidates clauses 921944518326694793289006591536778614799364177115387143200924626676803561539657241072811617 7410693711188236507108543040556026102609279018600996137210911606426442420715520 cert329 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289006591536778614799364177115387143200924626676803561539657241072811617 7410693711188236507108543040556026102609279018600996137210911606426442420715520 921944518326694793289006591536778614799364177115387143200924626676803561539657249662746209 7410693711188236507108543040556026102609279018600996137210911606426451010650112 ⟨33, of_decide_eq_true rfl⟩ cert330 cert525 (by decide +kernel) checked330 checked525
/-- The coverage subtree at node 526; `checked526` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert526 : Certificate 303 1228 1652 := (.split ⟨19, of_decide_eq_true rfl⟩
(.split ⟨18, of_decide_eq_true rfl⟩
(.split ⟨119, of_decide_eq_true rfl⟩
(.split ⟨76, of_decide_eq_true rfl⟩
(.split ⟨100, of_decide_eq_true rfl⟩
(.reject ⟨652, of_decide_eq_true rfl⟩)
(.split ⟨72, of_decide_eq_true rfl⟩
(.split ⟨7, of_decide_eq_true rfl⟩
(.reject ⟨482, of_decide_eq_true rfl⟩)
(.split ⟨20, of_decide_eq_true rfl⟩
(.reject ⟨16, of_decide_eq_true rfl⟩)
(.split ⟨194, of_decide_eq_true rfl⟩
(.reject ⟨20, of_decide_eq_true rfl⟩)
(.split ⟨197, of_decide_eq_true rfl⟩
(.reject ⟨21, of_decide_eq_true rfl⟩)
(.split ⟨299, of_decide_eq_true rfl⟩
(.reject ⟨22, of_decide_eq_true rfl⟩)
(.split ⟨83, of_decide_eq_true rfl⟩
(.reject ⟨24, of_decide_eq_true rfl⟩)
(.split ⟨8, of_decide_eq_true rfl⟩
(.split ⟨26, of_decide_eq_true rfl⟩
(.reject ⟨61, of_decide_eq_true rfl⟩)
(.split ⟨41, of_decide_eq_true rfl⟩
(.reject ⟨62, of_decide_eq_true rfl⟩)
(.split ⟨220, of_decide_eq_true rfl⟩
(.reject ⟨87, of_decide_eq_true rfl⟩)
(.split ⟨244, of_decide_eq_true rfl⟩
(.reject ⟨144, of_decide_eq_true rfl⟩)
(.split ⟨151, of_decide_eq_true rfl⟩
(.reject ⟨163, of_decide_eq_true rfl⟩)
(.split ⟨89, of_decide_eq_true rfl⟩
(.reject ⟨218, of_decide_eq_true rfl⟩)
(.split ⟨135, of_decide_eq_true rfl⟩
(.reject ⟨234, of_decide_eq_true rfl⟩)
(.split ⟨70, of_decide_eq_true rfl⟩
(.reject ⟨266, of_decide_eq_true rfl⟩)
(.split ⟨28, of_decide_eq_true rfl⟩
(.split ⟨219, of_decide_eq_true rfl⟩
(.reject ⟨151, of_decide_eq_true rfl⟩)
(.split ⟨254, of_decide_eq_true rfl⟩
(.reject ⟨114, of_decide_eq_true rfl⟩)
(.split ⟨33, of_decide_eq_true rfl⟩
(.reject ⟨286, of_decide_eq_true rfl⟩)
(.split ⟨31, of_decide_eq_true rfl⟩
(.split ⟨118, of_decide_eq_true rfl⟩
(.reject ⟨288, of_decide_eq_true rfl⟩)
(.split ⟨156, of_decide_eq_true rfl⟩
(.reject ⟨293, of_decide_eq_true rfl⟩)
(.split ⟨175, of_decide_eq_true rfl⟩
(.reject ⟨294, of_decide_eq_true rfl⟩)
(.split ⟨275, of_decide_eq_true rfl⟩
(.reject ⟨318, of_decide_eq_true rfl⟩)
(.split ⟨117, of_decide_eq_true rfl⟩
(.reject ⟨388, of_decide_eq_true rfl⟩)
(.split ⟨58, of_decide_eq_true rfl⟩
(.reject ⟨392, of_decide_eq_true rfl⟩)
(.split ⟨274, of_decide_eq_true rfl⟩
(.reject ⟨118, of_decide_eq_true rfl⟩)
(.split ⟨245, of_decide_eq_true rfl⟩
(.reject ⟨202, of_decide_eq_true rfl⟩)
(.split ⟨25, of_decide_eq_true rfl⟩
(.reject ⟨221, of_decide_eq_true rfl⟩)
(.split ⟨133, of_decide_eq_true rfl⟩
(.reject ⟨85, of_decide_eq_true rfl⟩)
(.split ⟨256, of_decide_eq_true rfl⟩
(.reject ⟨364, of_decide_eq_true rfl⟩)
(.split ⟨251, of_decide_eq_true rfl⟩
(.reject ⟨116, of_decide_eq_true rfl⟩)
(.split ⟨84, of_decide_eq_true rfl⟩
(.reject ⟨393, of_decide_eq_true rfl⟩)
(.split ⟨94, of_decide_eq_true rfl⟩
(.reject ⟨394, of_decide_eq_true rfl⟩)
(.split ⟨246, of_decide_eq_true rfl⟩
(.reject ⟨203, of_decide_eq_true rfl⟩)
(.split ⟨96, of_decide_eq_true rfl⟩
(.reject ⟨395, of_decide_eq_true rfl⟩)
(.split ⟨160, of_decide_eq_true rfl⟩
(.reject ⟨400, of_decide_eq_true rfl⟩)
(.split ⟨270, of_decide_eq_true rfl⟩
(.reject ⟨408, of_decide_eq_true rfl⟩)
(.split ⟨280, of_decide_eq_true rfl⟩
(.reject ⟨409, of_decide_eq_true rfl⟩)
(.split ⟨82, of_decide_eq_true rfl⟩
(.reject ⟨450, of_decide_eq_true rfl⟩)
(.split ⟨17, of_decide_eq_true rfl⟩
(.reject ⟨346, of_decide_eq_true rfl⟩)
(.split ⟨271, of_decide_eq_true rfl⟩
(.reject ⟨347, of_decide_eq_true rfl⟩)
(.split ⟨104, of_decide_eq_true rfl⟩
(.reject ⟨351, of_decide_eq_true rfl⟩)
(.split ⟨272, of_decide_eq_true rfl⟩
(.reject ⟨352, of_decide_eq_true rfl⟩)
(.split ⟨88, of_decide_eq_true rfl⟩
(.reject ⟨451, of_decide_eq_true rfl⟩)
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
(.split ⟨276, of_decide_eq_true rfl⟩
(.reject ⟨470, of_decide_eq_true rfl⟩)
(.split ⟨124, of_decide_eq_true rfl⟩
(.split ⟨60, of_decide_eq_true rfl⟩
(.reject ⟨485, of_decide_eq_true rfl⟩)
(.split ⟨62, of_decide_eq_true rfl⟩
(.reject ⟨276, of_decide_eq_true rfl⟩)
(.split ⟨99, of_decide_eq_true rfl⟩
(.reject ⟨488, of_decide_eq_true rfl⟩)
(.split ⟨273, of_decide_eq_true rfl⟩
(.reject ⟨479, of_decide_eq_true rfl⟩)
(.split ⟨103, of_decide_eq_true rfl⟩
(.reject ⟨489, of_decide_eq_true rfl⟩)
(.split ⟨182, of_decide_eq_true rfl⟩
(.reject ⟨493, of_decide_eq_true rfl⟩)
(.split ⟨16, of_decide_eq_true rfl⟩
(.reject ⟨506, of_decide_eq_true rfl⟩)
(.split ⟨191, of_decide_eq_true rfl⟩
(.reject ⟨607, of_decide_eq_true rfl⟩)
(.split ⟨127, of_decide_eq_true rfl⟩
(.reject ⟨613, of_decide_eq_true rfl⟩)
(.split ⟨279, of_decide_eq_true rfl⟩
(.reject ⟨582, of_decide_eq_true rfl⟩)
(.split ⟨114, of_decide_eq_true rfl⟩
(.reject ⟨704, of_decide_eq_true rfl⟩)
(.split ⟨167, of_decide_eq_true rfl⟩
(.reject ⟨705, of_decide_eq_true rfl⟩)
(.split ⟨250, of_decide_eq_true rfl⟩
(.reject ⟨769, of_decide_eq_true rfl⟩)
(.split ⟨14, of_decide_eq_true rfl⟩
(.reject ⟨871, of_decide_eq_true rfl⟩)
(.split ⟨207, of_decide_eq_true rfl⟩
(.reject ⟨904, of_decide_eq_true rfl⟩)
(.split ⟨218, of_decide_eq_true rfl⟩
(.reject ⟨1105, of_decide_eq_true rfl⟩)
(.split ⟨1, of_decide_eq_true rfl⟩
(.reject ⟨1136, of_decide_eq_true rfl⟩)
(.split ⟨2, of_decide_eq_true rfl⟩
(.reject ⟨1137, of_decide_eq_true rfl⟩)
(.split ⟨285, of_decide_eq_true rfl⟩
(.reject ⟨599, of_decide_eq_true rfl⟩)
(.split ⟨24, of_decide_eq_true rfl⟩
(.reject ⟨1140, of_decide_eq_true rfl⟩)
(.split ⟨98, of_decide_eq_true rfl⟩
(.reject ⟨1144, of_decide_eq_true rfl⟩)
(.split ⟨277, of_decide_eq_true rfl⟩
(.reject ⟨1156, of_decide_eq_true rfl⟩)
(.split ⟨67, of_decide_eq_true rfl⟩
(.reject ⟨1188, of_decide_eq_true rfl⟩)
(.split ⟨225, of_decide_eq_true rfl⟩
(.reject ⟨1221, of_decide_eq_true rfl⟩)
(.split ⟨281, of_decide_eq_true rfl⟩
(.reject ⟨1251, of_decide_eq_true rfl⟩)
(.split ⟨258, of_decide_eq_true rfl⟩
(.reject ⟨1253, of_decide_eq_true rfl⟩)
(.split ⟨282, of_decide_eq_true rfl⟩
(.reject ⟨1295, of_decide_eq_true rfl⟩)
(.split ⟨261, of_decide_eq_true rfl⟩
(.reject ⟨1255, of_decide_eq_true rfl⟩)
(.split ⟨217, of_decide_eq_true rfl⟩
(.reject ⟨1481, of_decide_eq_true rfl⟩)
(.split ⟨283, of_decide_eq_true rfl⟩
(.reject ⟨1539, of_decide_eq_true rfl⟩)
(.split ⟨53, of_decide_eq_true rfl⟩
(.split ⟨301, of_decide_eq_true rfl⟩
(.split ⟨123, of_decide_eq_true rfl⟩
(.split ⟨221, of_decide_eq_true rfl⟩
(.split ⟨121, of_decide_eq_true rfl⟩
(.split ⟨122, of_decide_eq_true rfl⟩
(.split ⟨116, of_decide_eq_true rfl⟩
(.split ⟨213, of_decide_eq_true rfl⟩
(.split ⟨120, of_decide_eq_true rfl⟩
(.split ⟨106, of_decide_eq_true rfl⟩
(.split ⟨4, of_decide_eq_true rfl⟩
(.split ⟨185, of_decide_eq_true rfl⟩
(.reject ⟨983, of_decide_eq_true rfl⟩)
(.split ⟨3, of_decide_eq_true rfl⟩
(.split ⟨212, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.split ⟨44, of_decide_eq_true rfl⟩
(.split ⟨132, of_decide_eq_true rfl⟩
(.split ⟨93, of_decide_eq_true rfl⟩
(.reject ⟨1158, of_decide_eq_true rfl⟩)
(.split ⟨242, of_decide_eq_true rfl⟩
(.accept ⟨987, of_decide_eq_true rfl⟩)
(.reject ⟨342, of_decide_eq_true rfl⟩)))
(.reject ⟨1134, of_decide_eq_true rfl⟩))
(.reject ⟨176, of_decide_eq_true rfl⟩))
(.reject ⟨1133, of_decide_eq_true rfl⟩))
(.reject ⟨931, of_decide_eq_true rfl⟩))
(.reject ⟨1131, of_decide_eq_true rfl⟩)))
(.reject ⟨982, of_decide_eq_true rfl⟩))
(.reject ⟨981, of_decide_eq_true rfl⟩))
(.reject ⟨980, of_decide_eq_true rfl⟩))
(.reject ⟨934, of_decide_eq_true rfl⟩))
(.reject ⟨624, of_decide_eq_true rfl⟩))
(.reject ⟨563, of_decide_eq_true rfl⟩))
(.reject ⟨560, of_decide_eq_true rfl⟩))
(.reject ⟨321, of_decide_eq_true rfl⟩))
(.reject ⟨208, of_decide_eq_true rfl⟩))
(.reject ⟨171, of_decide_eq_true rfl⟩))
(.split ⟨3, of_decide_eq_true rfl⟩
(.reject ⟨242, of_decide_eq_true rfl⟩)
(.split ⟨212, of_decide_eq_true rfl⟩
(.reject ⟨3, of_decide_eq_true rfl⟩)
(.split ⟨242, of_decide_eq_true rfl⟩
(.reject ⟨246, of_decide_eq_true rfl⟩)
(.split ⟨289, of_decide_eq_true rfl⟩
(.reject ⟨247, of_decide_eq_true rfl⟩)
(.split ⟨294, of_decide_eq_true rfl⟩
(.reject ⟨248, of_decide_eq_true rfl⟩)
(.split ⟨106, of_decide_eq_true rfl⟩
(.reject ⟨340, of_decide_eq_true rfl⟩)
(.split ⟨93, of_decide_eq_true rfl⟩
(.split ⟨115, of_decide_eq_true rfl⟩
(.reject ⟨350, of_decide_eq_true rfl⟩)
(.split ⟨132, of_decide_eq_true rfl⟩
(.reject ⟨529, of_decide_eq_true rfl⟩)
(.split ⟨123, of_decide_eq_true rfl⟩
(.reject ⟨979, of_decide_eq_true rfl⟩)
(.split ⟨120, of_decide_eq_true rfl⟩
(.reject ⟨209, of_decide_eq_true rfl⟩)
(.split ⟨4, of_decide_eq_true rfl⟩
(.reject ⟨211, of_decide_eq_true rfl⟩)
(.accept ⟨1227, of_decide_eq_true rfl⟩))))))
(.reject ⟨342, of_decide_eq_true rfl⟩)))))))))))))))))))))))))))))))))))))))
(.reject ⟨472, of_decide_eq_true rfl⟩)))))))))))))))))))))))))))))))))
(.reject ⟨98, of_decide_eq_true rfl⟩)))))
(.reject ⟨91, of_decide_eq_true rfl⟩))))))))))
(.reject ⟨29, of_decide_eq_true rfl⟩))))))))
(.reject ⟨336, of_decide_eq_true rfl⟩)))
(.reject ⟨339, of_decide_eq_true rfl⟩))
(.reject ⟨555, of_decide_eq_true rfl⟩))
(.reject ⟨58, of_decide_eq_true rfl⟩))
(.reject ⟨59, of_decide_eq_true rfl⟩))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked526 : Certificate.checkMask projection candidates clauses 921944518334105487000194828043887157839920203217996422219525622775328846916163681369767521 38685626229920002123759616 cert526 = true := by
  decide +kernel
/-- The coverage subtree at node 328; `checked328` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert328 : Certificate 303 1228 1652 := .split ⟨262, of_decide_eq_true rfl⟩ cert329 cert526
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked328 : Certificate.checkMask projection candidates clauses 921944518326694793289006591536778614799364177115387143200924626676803561539657241072811617 38685626229920002123759616 cert328 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793289006591536778614799364177115387143200924626676803561539657241072811617 38685626229920002123759616 921944518334105487000194828043887157839920203217996422219525622775328846916163681369767521 7410693711188236507108543040556026102609279018600996137210911606426442420715520 ⟨262, of_decide_eq_true rfl⟩ cert329 cert526 (by decide +kernel) checked329 checked526
/-- The coverage subtree at node 326; `checked326` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert326 : Certificate 303 1228 1652 := .split ⟨228, of_decide_eq_true rfl⟩ cert327 cert328
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked326 : Certificate.checkMask projection candidates clauses 921944518326694793288575232390104204562649504873994829110146432366042912379959583308824161 38685626229920002123759616 cert326 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793288575232390104204562649504873994829110146432366042912379959583308824161 38685626229920002123759616 921944518326694793289006591536778614799364177115387143200924626676803561539657241072811617 431359146674410236714672241392314090778194349446275389617659887747072 ⟨228, of_decide_eq_true rfl⟩ cert327 cert328 (by decide +kernel) checked327 checked328
/-- The coverage subtree at node 324; `checked324` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert324 : Certificate 303 1228 1652 := .split ⟨111, of_decide_eq_true rfl⟩ cert325 cert326
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked324 : Certificate.checkMask projection candidates clauses 921944518326694793288575232390104204562649504873994829107550283936775498565694335144214113 38685626229920002123759616 cert324 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793288575232390104204562649504873994829107550283936775498565694335144214113 38685626229920002123759616 921944518326694793288575232390104204562649504873994829110146432366042912379959583308824161 2596148467953040044185250288369664 ⟨111, of_decide_eq_true rfl⟩ cert325 cert326 (by decide +kernel) checked325 checked326
/-- The coverage subtree at node 322; `checked322` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert322 : Certificate 303 1228 1652 := .split ⟨176, of_decide_eq_true rfl⟩ cert323 cert324
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked322 : Certificate.checkMask projection candidates clauses 921944518326694793288575232390104204466868533569876775460153594739881174589523140007738977 38685626229920002123759616 cert322 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326694793288575232390104204466868533569876775460153594739881174589523140007738977 38685626229920002123759616 921944518326694793288575232390104204562649504873994829107550283936775498565694335144214113 95780971304118053647396689235579950206091197260234752 ⟨176, of_decide_eq_true rfl⟩ cert323 cert324 (by decide +kernel) checked323 checked324
/-- The coverage subtree at node 320; `checked320` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert320 : Certificate 303 1228 1652 := .split ⟨249, of_decide_eq_true rfl⟩ cert321 cert322
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked320 : Certificate.checkMask projection candidates clauses 921944518326693888662878065857327457818548153195596671788398394422974616327148078186413665 38685626229920002123759616 cert320 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326693888662878065857327457818548153195596671788398394422974616327148078186413665 38685626229920002123759616 921944518326694793288575232390104204466868533569876775460153594739881174589523140007738977 904625697166532776746648320380374280103671755200355592184492295063945084928 ⟨249, of_decide_eq_true rfl⟩ cert321 cert322 (by decide +kernel) checked321 checked322
/-- The coverage subtree at node 318; `checked318` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert318 : Certificate 303 1228 1652 := .split ⟨0, of_decide_eq_true rfl⟩ cert319 cert320
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked318 : Certificate.checkMask projection candidates clauses 921944518326693888662878065857327457818548153195596671788398394422974616327148078186413664 38685626229920002123759616 cert318 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326693888662878065857327457818548153195596671788398394422974616327148078186413664 38685626229920002123759616 921944518326693888662878065857327457818548153195596671788398394422974616327148078186413665 38685626229920002123759617 ⟨0, of_decide_eq_true rfl⟩ cert319 cert320 (by decide +kernel) checked319 checked320
/-- The coverage subtree at node 316; `checked316` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert316 : Certificate 303 1228 1652 := .split ⟨174, of_decide_eq_true rfl⟩ cert317 cert318
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked316 : Certificate.checkMask projection candidates clauses 921944518326693888662878065857327457794602910369567158376549222123751035333105279402294880 38685626229920002123759616 cert316 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326693888662878065857327457794602910369567158376549222123751035333105279402294880 38685626229920002123759616 921944518326693888662878065857327457818548153195596671788398394422974616327148078186413664 23945242826029513411849172337909207223962800907878400 ⟨174, of_decide_eq_true rfl⟩ cert317 cert318 (by decide +kernel) checked317 checked318
/-- The coverage subtree at node 314; `checked314` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert314 : Certificate 303 1228 1652 := .split ⟨236, of_decide_eq_true rfl⟩ cert315 cert316
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked314 : Certificate.checkMask projection candidates clauses 921944518326693888552450124308678437195646816573134751137331478569024850450504891821506144 38685626229920002123759616 cert314 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326693888552450124308678437195646816573134751137331478569024850450504891821506144 38685626229920002123759616 921944518326693888662878065857327457794602910369567158376549222123751035333105279402294880 110427941548649020598956093796432407239217743593411811112520389704548352 ⟨236, of_decide_eq_true rfl⟩ cert315 cert316 (by decide +kernel) checked315 checked316
/-- The coverage subtree at node 312; `checked312` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert312 : Certificate 303 1228 1652 := .split ⟨240, of_decide_eq_true rfl⟩ cert313 cert314
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked312 : Certificate.checkMask projection candidates clauses 921944518326693886785603059530294107612349315830216235309847581693405892328898690528886368 38685626229920002123759616 cert312 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518326693886785603059530294107612349315830216235309847581693405892328898690528886368 38685626229920002123759616 921944518326693888552450124308678437195646816573134751137331478569024850450504891821506144 1766847064778384329583297500742918515827483896914304584351526203416379392 ⟨240, of_decide_eq_true rfl⟩ cert313 cert314 (by decide +kernel) checked313 checked314
/-- The coverage subtree at node 310; `checked310` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert310 : Certificate 303 1228 1652 := .split ⟨263, of_decide_eq_true rfl⟩ cert311 cert312
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked310 : Certificate.checkMask projection candidates clauses 921944518311872499363226586516077021531237263624997677272645589496355321575885809934974560 38685626229920002123759616 cert310 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518311872499363226586516077021531237263624997677272645589496355321575885809934974560 38685626229920002123759616 921944518326693886785603059530294107612349315830216235309847581693405892328898690528886368 14821387422376473014217086081112052205218558037201992235736196982932882717671424 ⟨263, of_decide_eq_true rfl⟩ cert311 cert312 (by decide +kernel) checked311 checked312
/-- The coverage subtree at node 308; `checked308` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert308 : Certificate 303 1228 1652 := .split ⟨66, of_decide_eq_true rfl⟩ cert309 cert310
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked308 : Certificate.checkMask projection candidates clauses 921944518311872499363226586516077021531237263624997677272645589496355247788909515096768096 38685626229920002123759616 cert308 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518311872499363226586516077021531237263624997677272645589496355247788909515096768096 38685626229920002123759616 921944518311872499363226586516077021531237263624997677272645589496355321575885809934974560 38685700016896296961966080 ⟨66, of_decide_eq_true rfl⟩ cert309 cert310 (by decide +kernel) checked309 checked310
/-- The coverage subtree at node 306; `checked306` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert306 : Certificate 303 1228 1652 := .split ⟨241, of_decide_eq_true rfl⟩ cert307 cert308
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked306 : Certificate.checkMask projection candidates clauses 921944518311872495829532456959308362364642262139160645617677795745117331545697112511528544 38685626229920002123759616 cert306 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518311872495829532456959308362364642262139160645617677795745117331545697112511528544 38685626229920002123759616 921944518311872499363226586516077021531237263624997677272645589496355247788909515096768096 3533694129556768659166595001485837031654967793789923542473132404708999168 ⟨241, of_decide_eq_true rfl⟩ cert307 cert308 (by decide +kernel) checked307 checked308
/-- The coverage subtree at node 304; `checked304` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert304 : Certificate 303 1228 1652 := .split ⟨5, of_decide_eq_true rfl⟩ cert305 cert306
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked304 : Certificate.checkMask projection candidates clauses 921944518311872495829532456959308362364642262139160645617677795745117331545697112511528512 38685626229920002123759616 cert304 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518311872495829532456959308362364642262139160645617677795745117331545697112511528512 38685626229920002123759616 921944518311872495829532456959308362364642262139160645617677795745117331545697112511528544 38685626229920002123759648 ⟨5, of_decide_eq_true rfl⟩ cert305 cert306 (by decide +kernel) checked305 checked306
/-- The coverage subtree at node 302; `checked302` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert302 : Certificate 303 1228 1652 := .split ⟨56, of_decide_eq_true rfl⟩ cert303 cert304
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked302 : Certificate.checkMask projection candidates clauses 921944518311872495829532456959308362364642262139160645617677795745117331473639518473600576 38685626229920002123759616 cert302 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518311872495829532456959308362364642262139160645617677795745117331473639518473600576 38685626229920002123759616 921944518311872495829532456959308362364642262139160645617677795745117331545697112511528512 38685626301977596161687552 ⟨56, of_decide_eq_true rfl⟩ cert303 cert304 (by decide +kernel) checked303 checked304
/-- The coverage subtree at node 300; `checked300` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert300 : Certificate 303 1228 1652 := .split ⟨6, of_decide_eq_true rfl⟩ cert301 cert302
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked300 : Certificate.checkMask projection candidates clauses 921944518311872495829532456959308362364642262139160645617677795745117331473639518473600512 38685626229920002123759616 cert300 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518311872495829532456959308362364642262139160645617677795745117331473639518473600512 38685626229920002123759616 921944518311872495829532456959308362364642262139160645617677795745117331473639518473600576 38685626229920002123759680 ⟨6, of_decide_eq_true rfl⟩ cert301 cert302 (by decide +kernel) checked301 checked302
/-- The coverage subtree at node 298; `checked298` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert298 : Certificate 303 1228 1652 := .split ⟨69, of_decide_eq_true rfl⟩ cert299 cert300
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked298 : Certificate.checkMask projection candidates clauses 921944518311872495829532456959308362364642262139160645617677795745116741177829159767948800 38685626229920002123759616 cert298 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518311872495829532456959308362364642262139160645617677795745116741177829159767948800 38685626229920002123759616 921944518311872495829532456959308362364642262139160645617677795745117331473639518473600512 38686216525730360829411328 ⟨69, of_decide_eq_true rfl⟩ cert299 cert300 (by decide +kernel) checked299 checked300
/-- The coverage subtree at node 296; `checked296` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert296 : Certificate 303 1228 1652 := .split ⟨239, of_decide_eq_true rfl⟩ cert297 cert298
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked296 : Certificate.checkMask projection candidates clauses 921944518311872494946108924570116197572993511767701387703935847307307262117026059121638912 38685626229920002123759616 cert296 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518311872494946108924570116197572993511767701387703935847307307262117026059121638912 38685626229920002123759616 921944518311872495829532456959308362364642262139160645617677795745116741177829159767948800 883423532389192164791648750371459257913741948476495105290723102770069504 ⟨239, of_decide_eq_true rfl⟩ cert297 cert298 (by decide +kernel) checked297 checked298
/-- The coverage subtree at node 294; `checked294` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert294 : Certificate 303 1228 1652 := .split ⟨131, of_decide_eq_true rfl⟩ cert295 cert296
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked294 : Certificate.checkMask projection candidates clauses 921944518311872494946108924570116197572993511767698665445000479799599555120166604975947264 38685626229920002123759616 cert294 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518311872494946108924570116197572993511767698665445000479799599555120166604975947264 38685626229920002123759616 921944518311872494946108924570116197572993511767701387703935847307307262117026059121638912 2722258935367546393333226779456269451264 ⟨131, of_decide_eq_true rfl⟩ cert295 cert296 (by decide +kernel) checked295 checked296
/-- The coverage subtree at node 292; `checked292` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert292 : Certificate 303 1228 1652 := .split ⟨238, of_decide_eq_true rfl⟩ cert293 cert294
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked292 : Certificate.checkMask projection candidates clauses 921944518311872494504397158375520115177169136581969036488129505580694815589765054652792320 38685626229920002123759616 cert292 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518311872494504397158375520115177169136581969036488129505580694815589765054652792320 38685626229920002123759616 921944518311872494946108924570116197572993511767698665445000479799599555120166604975947264 441711766194596082395824375185729628956870974257590365760321552446914560 ⟨238, of_decide_eq_true rfl⟩ cert293 cert294 (by decide +kernel) checked293 checked294
/-- The coverage subtree at node 290; `checked290` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert290 : Certificate 303 1228 1652 := .split ⟨64, of_decide_eq_true rfl⟩ cert291 cert292
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked290 : Certificate.checkMask projection candidates clauses 921944518311872494504397158375520115177169136581969036488129505580694797143020980943240704 38685626229920002123759616 cert290 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518311872494504397158375520115177169136581969036488129505580694797143020980943240704 38685626229920002123759616 921944518311872494504397158375520115177169136581969036488129505580694815589765054652792320 38685644676664075833311232 ⟨64, of_decide_eq_true rfl⟩ cert291 cert292 (by decide +kernel) checked291 checked292
/-- The coverage subtree at node 288; `checked288` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert288 : Certificate 303 1228 1652 := .split ⟨63, of_decide_eq_true rfl⟩ cert289 cert290
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked288 : Certificate.checkMask projection candidates clauses 921944518311872494504397158375520115177169136581969036488129505580694787919648944088464896 38685626229920002123759616 cert288 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518311872494504397158375520115177169136581969036488129505580694787919648944088464896 38685626229920002123759616 921944518311872494504397158375520115177169136581969036488129505580694797143020980943240704 38685635453292038978535424 ⟨63, of_decide_eq_true rfl⟩ cert289 cert290 (by decide +kernel) checked289 checked290
/-- The coverage subtree at node 286; `checked286` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert286 : Certificate 303 1228 1652 := .split ⟨227, of_decide_eq_true rfl⟩ cert287 cert288
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked286 : Certificate.checkMask projection candidates clauses 921944518311872494504181478802182910058811800461272879442740408425314463339800115206471168 38685626229920002123759616 cert286 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518311872494504181478802182910058811800461272879442740408425314463339800115206471168 38685626229920002123759616 921944518311872494504397158375520115177169136581969036488129505580694787919648944088464896 215679573337205118357336120696157045389097194065950809768831005753344 ⟨227, of_decide_eq_true rfl⟩ cert287 cert288 (by decide +kernel) checked287 checked288
/-- The coverage subtree at node 284; `checked284` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert284 : Certificate 303 1228 1652 := .split ⟨181, of_decide_eq_true rfl⟩ cert285 cert286
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked284 : Certificate.checkMask projection candidates clauses 921944518311872494504181478802182906993820718729495162726046354124696096102321870839266816 38685626229920002123759616 cert284 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518311872494504181478802182906993820718729495162726046354124696096102321870839266816 38685626229920002123759616 921944518311872494504181478802182910058811800461272879442740408425314463339800115206471168 3064991081731777716716694054339303993467398246490963968 ⟨181, of_decide_eq_true rfl⟩ cert285 cert286 (by decide +kernel) checked285 checked286
/-- The coverage subtree at node 282; `checked282` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert282 : Certificate 303 1228 1652 := .split ⟨206, of_decide_eq_true rfl⟩ cert283 cert284
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked282 : Certificate.checkMask projection candidates clauses 921944518311872494504181478699338872161245341094809588816211947563275104500223129379978752 38685626229920002123759616 cert282 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518311872494504181478699338872161245341094809588816211947563275104500223129379978752 38685626229920002123759616 921944518311872494504181478802182906993820718729495162726046354124696096102321870839266816 102844034832575377634685573909834406600106617832018743583047680 ⟨206, of_decide_eq_true rfl⟩ cert283 cert284 (by decide +kernel) checked283 checked284
/-- The coverage subtree at node 280; `checked280` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert280 : Certificate 303 1228 1652 := .split ⟨231, of_decide_eq_true rfl⟩ cert281 cert282
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked280 : Certificate.checkMask projection candidates clauses 921944518311872494500730605525943590267527963163671076089986393077189911222641867268079104 38685626229920002123759616 cert280 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518311872494500730605525943590267527963163671076089986393077189911222641867268079104 38685626229920002123759616 921944518311872494504181478699338872161245341094809588816211947563275104500223129379978752 3450873173395281893717377931138512726225554524770819507501264235659264 ⟨231, of_decide_eq_true rfl⟩ cert281 cert282 (by decide +kernel) checked281 checked282
/-- The coverage subtree at node 278; `checked278` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert278 : Certificate 303 1228 1652 := .split ⟨113, of_decide_eq_true rfl⟩ cert279 cert280
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked278 : Certificate.checkMask projection candidates clauses 921944518311872494500730605525943590267527963163671076079601799360120255965580874609638912 38685626229920002123759616 cert278 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518311872494500730605525943590267527963163671076079601799360120255965580874609638912 38685626229920002123759616 921944518311872494500730605525943590267527963163671076089986393077189911222641867268079104 10384593755755281486980994782199808 ⟨113, of_decide_eq_true rfl⟩ cert279 cert280 (by decide +kernel) checked279 checked280
/-- The coverage subtree at node 276; `checked276` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert276 : Certificate 303 1228 1652 := .split ⟨257, of_decide_eq_true rfl⟩ cert277 cert278
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked276 : Certificate.checkMask projection candidates clauses 921944518311640910322255973135096448297510587347964536110270518232041340797565048350359040 38685626229920002123759616 cert276 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518311640910322255973135096448297510587347964536110270518232041340797565048350359040 38685626229920002123759616 921944518311872494500730605525943590267527963163671076079601799360120255965580874609638912 231584178474632390847141970017375815706539969331281166764541397935828383039488 ⟨257, of_decide_eq_true rfl⟩ cert277 cert278 (by decide +kernel) checked277 checked278
/-- The coverage subtree at node 274; `checked274` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert274 : Certificate 303 1228 1652 := .split ⟨259, of_decide_eq_true rfl⟩ cert275 cert276
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked274 : Certificate.checkMask projection candidates clauses 921944518310714573608357443571707880417441084085138376232945393719725680125501743313239552 38685626229920002123759616 cert274 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518310714573608357443571707880417441084085138376232945393719725680125501743313239552 38685626229920002123759616 921944518311640910322255973135096448297510587347964536110270518232041340797565048350359040 926336713898529563388567880069503262826159877325124551001286901983307160879104 ⟨259, of_decide_eq_true rfl⟩ cert275 cert276 (by decide +kernel) checked275 checked276
/-- The coverage subtree at node 272; `checked272` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert272 : Certificate 303 1228 1652 := .split ⟨177, of_decide_eq_true rfl⟩ cert273 cert274
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked272 : Certificate.checkMask projection candidates clauses 921944518310714573608357443571707880225879141476902268938152015325937032173159353040289280 38685626229920002123759616 cert272 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518310714573608357443571707880225879141476902268938152015325937032173159353040289280 38685626229920002123759616 921944518310714573608357443571707880417441084085138376232945393719725680125501743313239552 191561942608236107294793378432474274182262392396709888 ⟨177, of_decide_eq_true rfl⟩ cert273 cert274 (by decide +kernel) checked273 checked274
/-- The coverage subtree at node 270; `checked270` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert270 : Certificate 303 1228 1652 := .split ⟨255, of_decide_eq_true rfl⟩ cert271 cert272
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked270 : Certificate.checkMask projection candidates clauses 921944518310656677563738785473996094733374797522975633945819195043917303381155396475469312 38685626229920002123759616 cert270 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518310656677563738785473996094733374797522975633945819195043917303381155396475469312 38685626229920002123759616 921944518310714573608357443571707880225879141476902268938152015325937032173159353040289280 57896044618658097711785492504343953926634992332820320705355021923958688579584 ⟨255, of_decide_eq_true rfl⟩ cert271 cert272 (by decide +kernel) checked271 checked272
/-- The coverage subtree at node 268; `checked268` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert268 : Certificate 303 1228 1652 := .split ⟨130, of_decide_eq_true rfl⟩ cert269 cert270
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked268 : Certificate.checkMask projection candidates clauses 921944518310656677563738785473996094733374797522974272816351511290063449882725669402623488 38685626229920002123759616 cert268 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518310656677563738785473996094733374797522974272816351511290063449882725669402623488 38685626229920002123759616 921944518310656677563738785473996094733374797522975633945819195043917303381155396475469312 1361129467683792539479728349729196605440 ⟨130, of_decide_eq_true rfl⟩ cert269 cert270 (by decide +kernel) checked269 checked270
/-- The coverage subtree at node 266; `checked266` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert266 : Certificate 303 1228 1652 := .split ⟨68, of_decide_eq_true rfl⟩ cert267 cert268
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked266 : Certificate.checkMask projection candidates clauses 921944518310656677563738785473996094733374797522974272816351511290063154734820490049797632 38685626229920002123759616 cert266 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518310656677563738785473996094733374797522974272816351511290063154734820490049797632 38685626229920002123759616 921944518310656677563738785473996094733374797522974272816351511290063449882725669402623488 38685921377825181476585472 ⟨68, of_decide_eq_true rfl⟩ cert267 cert268 (by decide +kernel) checked267 checked268
/-- The coverage subtree at node 264; `checked264` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert264 : Certificate 303 1228 1652 := .split ⟨128, of_decide_eq_true rfl⟩ cert265 cert266
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked264 : Certificate.checkMask projection candidates clauses 921944518310656677563738785473996094733374797522973932533984590351599691360213058281586176 38685626229920002123759616 cert264 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518310656677563738785473996094733374797522973932533984590351599691360213058281586176 38685626229920002123759616 921944518310656677563738785473996094733374797522974272816351511290063154734820490049797632 340282366920977149089604527433891971072 ⟨128, of_decide_eq_true rfl⟩ cert265 cert266 (by decide +kernel) checked265 checked266
/-- The coverage subtree at node 262; `checked262` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert262 : Certificate 303 1228 1652 := .split ⟨195, of_decide_eq_true rfl⟩ cert263 cert264
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked262 : Certificate.checkMask projection candidates clauses 921944518310656677563738785473945877919491704076863246218598929020270872516657346005483008 38685626229920002123759616 cert262 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518310656677563738785473945877919491704076863246218598929020270872516657346005483008 38685626229920002123759616 921944518310656677563738785473996094733374797522973932533984590351599691360213058281586176 50216813883093446110686315385661370014445073475714399862784 ⟨195, of_decide_eq_true rfl⟩ cert263 cert264 (by decide +kernel) checked263 checked264
/-- The coverage subtree at node 260; `checked260` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert260 : Certificate 303 1228 1652 := .split ⟨178, of_decide_eq_true rfl⟩ cert261 cert262
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked260 : Certificate.checkMask projection candidates clauses 921944518310656677563738785473945877536367818860391031629012172232693576611972565459582464 38685626229920002123759616 cert260 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518310656677563738785473945877536367818860391031629012172232693576611972565459582464 38685626229920002123759616 921944518310656677563738785473945877919491704076863246218598929020270872516657346005483008 383123885216472214589586756826262922134604782669660160 ⟨178, of_decide_eq_true rfl⟩ cert261 cert262 (by decide +kernel) checked261 checked262
/-- The coverage subtree at node 258; `checked258` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert258 : Certificate 303 1228 1652 := .split ⟨150, of_decide_eq_true rfl⟩ cert259 cert260
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked258 : Certificate.checkMask projection candidates clauses 921944518310656677563738785473945877536367817433143338923052291174407607162477429076835840 38685626229920002123759616 cert258 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518310656677563738785473945877536367817433143338923052291174407607162477429076835840 38685626229920002123759616 921944518310656677563738785473945877536367818860391031629012172232693576611972565459582464 1427247692705959881096971595679415138506506240 ⟨150, of_decide_eq_true rfl⟩ cert259 cert260 (by decide +kernel) checked259 checked260
/-- The coverage subtree at node 256; `checked256` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert256 : Certificate 303 1228 1652 := .split ⟨233, of_decide_eq_true rfl⟩ cert257 cert258
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked256 : Certificate.checkMask projection candidates clauses 921944518310656677549935292780364749961498305708589288018150073230066834052152380629237248 38685626229920002123759616 cert256 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518310656677549935292780364749961498305708589288018150073230066834052152380629237248 38685626229920002123759616 921944518310656677563738785473945877536367817433143338923052291174407607162477429076835840 13803492693581127574869511724554050904902217983026399340245050571358208 ⟨233, of_decide_eq_true rfl⟩ cert257 cert258 (by decide +kernel) checked257 checked258
/-- The coverage subtree at node 254; `checked254` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert254 : Certificate 303 1228 1652 := .split ⟨108, of_decide_eq_true rfl⟩ cert255 cert256
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked254 : Certificate.checkMask projection candidates clauses 921944518310656677549935292780364749961498305708589288017825554676408407325369224608660992 38685626229920002123759616 cert254 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518310656677549935292780364749961498305708589288017825554676408407325369224608660992 38685626229920002123759616 921944518310656677549935292780364749961498305708589288018150073230066834052152380629237248 324518592344052956703158144335872 ⟨108, of_decide_eq_true rfl⟩ cert255 cert256 (by decide +kernel) checked255 checked256
/-- The coverage subtree at node 252; `checked252` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert252 : Certificate 303 1228 1652 := .split ⟨253, of_decide_eq_true rfl⟩ cert253 cert254
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked252 : Certificate.checkMask projection candidates clauses 921944518310642203538780628255936803588372219720107629269742349605903475127368235467456000 38685626229920002123759616 cert252 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518310642203538780628255936803588372219720107629269742349605903475127368235467456000 38685626229920002123759616 921944518310656677549935292780364749961498305708589288017825554676408407325369224608660992 14474011154664524427946373126085988481658748083205109190558427920991264964608 ⟨253, of_decide_eq_true rfl⟩ cert253 cert254 (by decide +kernel) checked253 checked254
/-- The coverage subtree at node 250; `checked250` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert250 : Certificate 303 1228 1652 := .split ⟨109, of_decide_eq_true rfl⟩ cert251 cert252
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked250 : Certificate.checkMask projection candidates clauses 921944518310642203538780628255936803588372219720107629269093312498586621673801923426303488 38685626229920002123759616 cert250 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518310642203538780628255936803588372219720107629269093312498586621673801923426303488 38685626229920002123759616 921944518310642203538780628255936803588372219720107629269742349605903475127368235467456000 649037146002479683486314164912128 ⟨109, of_decide_eq_true rfl⟩ cert251 cert252 (by decide +kernel) checked251 checked252
/-- The coverage subtree at node 248; `checked248` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert248 : Certificate 303 1228 1652 := .split ⟨205, of_decide_eq_true rfl⟩ cert249 cert250
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked248 : Certificate.checkMask projection candidates clauses 921944518310642203538780628204514786172084530902764842314176109217876125872752552696659456 38685626229920002123759616 cert248 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518310642203538780628204514786172084530902764842314176109217876125872752552696659456 38685626229920002123759616 921944518310642203538780628255936803588372219720107629269093312498586621673801923426303488 51422017416287688817342786954917203319396122030969372853403648 ⟨205, of_decide_eq_true rfl⟩ cert249 cert250 (by decide +kernel) checked249 checked250
/-- The coverage subtree at node 246; `checked246` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert246 : Certificate 303 1228 1652 := .split ⟨260, of_decide_eq_true rfl⟩ cert247 cert248
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked246 : Certificate.checkMask projection candidates clauses 921944518308789530110983569077737650411945524377112522559525860193244804528625942622420480 38685626229920002123759616 cert246 = true := by
  exact Certificate.checkMask_split projection candidates clauses 921944518308789530110983569077737650411945524377112522559525860193244804528625942622420480 38685626229920002123759616 921944518310642203538780628204514786172084530902764842314176109217876125872752552696659456 1852673427797059126777135760139006525652319754650249063316947574046612197998592 ⟨260, of_decide_eq_true rfl⟩ cert247 cert248 (by decide +kernel) checked247 checked248
/-- The coverage subtree at node 244; `checked244` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert244 : Certificate 303 1228 1652 := .split ⟨291, of_decide_eq_true rfl⟩ cert245 cert246
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked244 : Certificate.checkMask projection candidates clauses 917965932417511236973740511092563083691141875170733740820002148378099528552525675618156032 38685626229920002123759616 cert244 = true := by
  exact Certificate.checkMask_split projection candidates clauses 917965932417511236973740511092563083691141875170733740820002148378099528552525675618156032 38685626229920002123759616 921944518308789530110983569077737650411945524377112522559525860193244804528625942622420480 3978585891278293137243057985174566720803649206378781739523711853830902206020269128024064 ⟨291, of_decide_eq_true rfl⟩ cert245 cert246 (by decide +kernel) checked245 checked246
/-- The coverage subtree at node 242; `checked242` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert242 : Certificate 303 1228 1652 := .split ⟨59, of_decide_eq_true rfl⟩ cert243 cert244
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked242 : Certificate.checkMask projection candidates clauses 917965932417511236973740511092563083691141875170733740820002148378099527976064923314732544 38685626229920002123759616 cert242 = true := by
  exact Certificate.checkMask_split projection candidates clauses 917965932417511236973740511092563083691141875170733740820002148378099527976064923314732544 38685626229920002123759616 917965932417511236973740511092563083691141875170733740820002148378099528552525675618156032 38685626806380754427183104 ⟨59, of_decide_eq_true rfl⟩ cert243 cert244 (by decide +kernel) checked243 checked244
/-- The coverage subtree at node 240; `checked240` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert240 : Certificate 303 1228 1652 := .split ⟨222, of_decide_eq_true rfl⟩ cert241 cert242
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked240 : Certificate.checkMask projection candidates clauses 917965932417511236973733771105896296031193208416961985912333739091993892832944647412170240 38685626229920002123759616 cert240 = true := by
  exact Certificate.checkMask_split projection candidates clauses 917965932417511236973733771105896296031193208416961985912333739091993892832944647412170240 38685626229920002123759616 917965932417511236973740511092563083691141875170733740820002148378099527976064923314732544 6739986666787659948666753771754907668409324791261373040278026321920 ⟨222, of_decide_eq_true rfl⟩ cert241 cert242 (by decide +kernel) checked241 checked242
/-- The coverage subtree at node 238; `checked238` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert238 : Certificate 303 1228 1652 := .split ⟨237, of_decide_eq_true rfl⟩ cert239 cert240
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked238 : Certificate.checkMask projection candidates clauses 917965932417511236752877888008598254833281020824097171433898251982541523067743872250592768 38685626229920002123759616 cert238 = true := by
  exact Certificate.checkMask_split projection candidates clauses 917965932417511236752877888008598254833281020824097171433898251982541523067743872250592768 38685626229920002123759616 917965932417511236973733771105896296031193208416961985912333739091993892832944647412170240 220855883097298041197912187592864814478435487148137995995120777285337088 ⟨237, of_decide_eq_true rfl⟩ cert239 cert240 (by decide +kernel) checked239 checked240
/-- The coverage subtree at node 236; `checked236` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert236 : Certificate 303 1228 1652 := .split ⟨204, of_decide_eq_true rfl⟩ cert237 cert238
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked236 : Certificate.checkMask projection candidates clauses 917965932417511236752877887982887246125137176415425777956439650342186275167219186885770752 38685626229920002123759616 cert236 = true := by
  exact Certificate.checkMask_split projection candidates clauses 917965932417511236752877887982887246125137176415425777956439650342186275167219186885770752 38685626229920002123759616 917965932417511236752877888008598254833281020824097171433898251982541523067743872250592768 25711008708143844408671393477458601679040874130444687488581632 ⟨204, of_decide_eq_true rfl⟩ cert237 cert238 (by decide +kernel) checked237 checked238
/-- The coverage subtree at node 234; `checked234` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert234 : Certificate 303 1228 1652 := .split ⟨180, of_decide_eq_true rfl⟩ cert235 cert236
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked234 : Certificate.checkMask projection candidates clauses 917965932417511236752877887982887244592641635549536919598092623191877091548480064702168576 38685626229920002123759616 cert234 = true := by
  exact Certificate.checkMask_split projection candidates clauses 917965932417511236752877887982887244592641635549536919598092623191877091548480064702168576 38685626229920002123759616 917965932417511236752877887982887246125137176415425777956439650342186275167219186885770752 1532495540865888858358347027188994809848659124307361792 ⟨180, of_decide_eq_true rfl⟩ cert235 cert236 (by decide +kernel) checked235 checked236
/-- The coverage subtree at node 232; `checked232` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert232 : Certificate 303 1228 1652 := .split ⟨169, of_decide_eq_true rfl⟩ cert233 cert234
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked232 : Certificate.checkMask projection candidates clauses 917965932417511236752877887982887244591893346711223497303972336557526354642416227240164864 38685626229920002123759616 cert232 = true := by
  exact Certificate.checkMask_split projection candidates clauses 917965932417511236752877887982887244591893346711223497303972336557526354642416227240164864 38685626229920002123759616 917965932417511236752877887982887244592641635549536919598092623191877091548480064702168576 748288838313422294120286673036363135983839585763328 ⟨169, of_decide_eq_true rfl⟩ cert233 cert234 (by decide +kernel) checked233 checked234
/-- The coverage subtree at node 230; `checked230` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert230 : Certificate 303 1228 1652 := .split ⟨163, of_decide_eq_true rfl⟩ cert231 cert232
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked230 : Certificate.checkMask projection candidates clauses 917965932417511236752877887982887244591881654698124850080626707078864624378258979779821056 38685626229920002123759616 cert230 = true := by
  exact Certificate.checkMask_split projection candidates clauses 917965932417511236752877887982887244591881654698124850080626707078864624378258979779821056 38685626229920002123759616 917965932417511236752877887982887244591893346711223497303972336557526354642416227240164864 11692013098647223345629517347356494077249584103424 ⟨163, of_decide_eq_true rfl⟩ cert231 cert232 (by decide +kernel) checked231 checked232
/-- The coverage subtree at node 228; `checked228` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert228 : Certificate 303 1228 1652 := .split ⟨39, of_decide_eq_true rfl⟩ cert229 cert230
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked228 : Certificate.checkMask projection candidates clauses 917965932417511236752877887982887244591881654698124850080626707078864624378258430024007168 38685626229920002123759616 cert228 = true := by
  exact Certificate.checkMask_split projection candidates clauses 917965932417511236752877887982887244591881654698124850080626707078864624378258430024007168 38685626229920002123759616 917965932417511236752877887982887244591881654698124850080626707078864624378258979779821056 38685626229920551879573504 ⟨39, of_decide_eq_true rfl⟩ cert229 cert230 (by decide +kernel) checked229 checked230
/-- The coverage subtree at node 226; `checked226` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert226 : Certificate 303 1228 1652 := .split ⟨40, of_decide_eq_true rfl⟩ cert227 cert228
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked226 : Certificate.checkMask projection candidates clauses 917965932417511236752877887982887244591881654698124850080626707078864624378257330512379392 38685626229920002123759616 cert226 = true := by
  exact Certificate.checkMask_split projection candidates clauses 917965932417511236752877887982887244591881654698124850080626707078864624378257330512379392 38685626229920002123759616 917965932417511236752877887982887244591881654698124850080626707078864624378258430024007168 38685626229921101635387392 ⟨40, of_decide_eq_true rfl⟩ cert227 cert228 (by decide +kernel) checked227 checked228
/-- The coverage subtree at node 224; `checked224` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert224 : Certificate 303 1228 1652 := .split ⟨126, of_decide_eq_true rfl⟩ cert225 cert226
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked224 : Certificate.checkMask projection candidates clauses 917965932417511236752877887982887244591881654698124765010034976844248758534605472570326528 38685626229920002123759616 cert224 = true := by
  exact Certificate.checkMask_split projection candidates clauses 917965932417511236752877887982887244591881654698124765010034976844248758534605472570326528 38685626229920002123759616 917965932417511236752877887982887244591881654698124850080626707078864624378257330512379392 85070591730273301492073571860065812480 ⟨126, of_decide_eq_true rfl⟩ cert225 cert226 (by decide +kernel) checked225 checked226
/-- The coverage subtree at node 222; `checked222` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert222 : Certificate 303 1228 1652 := .split ⟨46, of_decide_eq_true rfl⟩ cert223 cert224
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked222 : Certificate.checkMask projection candidates clauses 917965932417511236752877887982887244591881654698124765010034976844248758534535103826148864 38685626229920002123759616 cert222 = true := by
  exact Certificate.checkMask_split projection candidates clauses 917965932417511236752877887982887244591881654698124765010034976844248758534535103826148864 38685626229920002123759616 917965932417511236752877887982887244591881654698124765010034976844248758534605472570326528 38685626229990370867937280 ⟨46, of_decide_eq_true rfl⟩ cert223 cert224 (by decide +kernel) checked223 checked224
/-- The coverage subtree at node 220; `checked220` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert220 : Certificate 303 1228 1652 := .split ⟨47, of_decide_eq_true rfl⟩ cert221 cert222
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked220 : Certificate.checkMask projection candidates clauses 917965932417511236752877887982887244591881654698124765010034976844248758534394366337793536 38685626229920002123759616 cert220 = true := by
  exact Certificate.checkMask_split projection candidates clauses 917965932417511236752877887982887244591881654698124765010034976844248758534394366337793536 38685626229920002123759616 917965932417511236752877887982887244591881654698124765010034976844248758534535103826148864 38685626230060739612114944 ⟨47, of_decide_eq_true rfl⟩ cert221 cert222 (by decide +kernel) checked221 checked222
/-- The coverage subtree at node 218; `checked218` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert218 : Certificate 303 1228 1652 := .split ⟨199, of_decide_eq_true rfl⟩ cert219 cert220
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked218 : Certificate.checkMask projection candidates clauses 917965932417511236752877887982083775569752159560353783963864395542987657037502969920142848 38685626229920002123759616 cert218 = true := by
  exact Certificate.checkMask_split projection candidates clauses 917965932417511236752877887982083775569752159560353783963864395542987657037502969920142848 38685626229920002123759616 917965932417511236752877887982887244591881654698124765010034976844248758534394366337793536 803469022129495137770981046170581339946727726811398541410304 ⟨199, of_decide_eq_true rfl⟩ cert219 cert220 (by decide +kernel) checked219 checked220
/-- The coverage subtree at node 216; `checked216` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert216 : Certificate 303 1228 1652 := .split ⟨200, of_decide_eq_true rfl⟩ cert217 cert218
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked216 : Certificate.checkMask projection candidates clauses 917965932417511236752877887980476837525493169284811821871523232940465454043720177084841472 38685626229920002123759616 cert216 = true := by
  exact Certificate.checkMask_split projection candidates clauses 917965932417511236752877887980476837525493169284811821871523232940465454043720177084841472 38685626229920002123759616 917965932417511236752877887982083775569752159560353783963864395542987657037502969920142848 1606938044258990275541962092341162641207829223702794959060992 ⟨200, of_decide_eq_true rfl⟩ cert217 cert218 (by decide +kernel) checked217 checked218
/-- The coverage subtree at node 214; `checked214` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert214 : Certificate 303 1228 1652 := .split ⟨129, of_decide_eq_true rfl⟩ cert215 cert216
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked214 : Certificate.checkMask projection candidates clauses 917965932417511236752877887980476837525493169284811141306789391063538527294505313548418560 38685626229920002123759616 cert214 = true := by
  exact Certificate.checkMask_split projection candidates clauses 917965932417511236752877887980476837525493169284811141306789391063538527294505313548418560 38685626229920002123759616 917965932417511236752877887980476837525493169284811821871523232940465454043720177084841472 680564733841915612552979134865660182528 ⟨129, of_decide_eq_true rfl⟩ cert215 cert216 (by decide +kernel) checked215 checked216
/-- The coverage subtree at node 212; `checked212` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert212 : Certificate 303 1228 1652 := .split ⟨112, of_decide_eq_true rfl⟩ cert213 cert214
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked212 : Certificate.checkMask projection candidates clauses 917965932417511236752877887980476837525493169284811141301597094205003699665974817219198464 38685626229920002123759616 cert212 = true := by
  exact Certificate.checkMask_split projection candidates clauses 917965932417511236752877887980476837525493169284811141301597094205003699665974817219198464 38685626229920002123759616 917965932417511236752877887980476837525493169284811141306789391063538527294505313548418560 5192296897220453858450498452979712 ⟨112, of_decide_eq_true rfl⟩ cert213 cert214 (by decide +kernel) checked213 checked214
/-- The coverage subtree at node 210; `checked210` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert210 : Certificate 303 1228 1652 := .split ⟨297, of_decide_eq_true rfl⟩ cert211 cert212
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked210 : Certificate.checkMask projection candidates clauses 663336435375700475969322176929304567394059620076569109972079538035706037195557728946273792 38685626229920002123759616 cert210 = true := by
  exact Certificate.checkMask_split projection candidates clauses 663336435375700475969322176929304567394059620076569109972079538035706037195557728946273792 38685626229920002123759616 917965932417511236752877887980476837525493169284811141301597094205003699665974817219198464 254629497041810760783555711051172270131433549208242031329517556207983288700337090396684288 ⟨297, of_decide_eq_true rfl⟩ cert211 cert212 (by decide +kernel) checked211 checked212
/-- The coverage subtree at node 208; `checked208` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert208 : Certificate 303 1228 1652 := .split ⟨290, of_decide_eq_true rfl⟩ cert209 cert210
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked208 : Certificate.checkMask projection candidates clauses 661347142430061329400700647936717284033657795473379719102317682128133399207507595444141568 38685626229920002123759616 cert208 = true := by
  exact Certificate.checkMask_split projection candidates clauses 661347142430061329400700647936717284033657795473379719102317682128133399207507595444141568 38685626229920002123759616 663336435375700475969322176929304567394059620076569109972079538035706037195557728946273792 1989292945639146568621528992587283360401824603189390869761855946258264217970135625891840 ⟨290, of_decide_eq_true rfl⟩ cert209 cert210 (by decide +kernel) checked209 checked210
/-- The coverage subtree at node 206; `checked206` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert206 : Certificate 303 1228 1652 := .split ⟨65, of_decide_eq_true rfl⟩ cert207 cert208
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked206 : Certificate.checkMask projection candidates clauses 661347142430061329400700647936717284033657795473379719102317682128133362314019448025038336 38685626229920002123759616 cert206 = true := by
  exact Certificate.checkMask_split projection candidates clauses 661347142430061329400700647936717284033657795473379719102317682128133362314019448025038336 38685626229920002123759616 661347142430061329400700647936717284033657795473379719102317682128133399207507595444141568 38685663123408149542862848 ⟨65, of_decide_eq_true rfl⟩ cert207 cert208 (by decide +kernel) checked207 checked208
/-- The coverage subtree at node 204; `checked204` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert204 : Certificate 303 1228 1652 := .split ⟨13, of_decide_eq_true rfl⟩ cert205 cert206
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked204 : Certificate.checkMask projection candidates clauses 661347142430061329400700647936717284033657795473379719102317682128133362314019448025030144 38685626229920002123759616 cert204 = true := by
  exact Certificate.checkMask_split projection candidates clauses 661347142430061329400700647936717284033657795473379719102317682128133362314019448025030144 38685626229920002123759616 661347142430061329400700647936717284033657795473379719102317682128133362314019448025038336 38685626229920002123767808 ⟨13, of_decide_eq_true rfl⟩ cert205 cert206 (by decide +kernel) checked205 checked206
/-- The coverage subtree at node 202; `checked202` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert202 : Certificate 303 1228 1652 := .split ⟨12, of_decide_eq_true rfl⟩ cert203 cert204
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked202 : Certificate.checkMask projection candidates clauses 661347142430061329400700647936717284033657795473379719102317682128133362314019448025026048 38685626229920002123759616 cert202 = true := by
  exact Certificate.checkMask_split projection candidates clauses 661347142430061329400700647936717284033657795473379719102317682128133362314019448025026048 38685626229920002123759616 661347142430061329400700647936717284033657795473379719102317682128133362314019448025030144 38685626229920002123763712 ⟨12, of_decide_eq_true rfl⟩ cert203 cert204 (by decide +kernel) checked203 checked204
/-- The coverage subtree at node 200; `checked200` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert200 : Certificate 303 1228 1652 := .split ⟨11, of_decide_eq_true rfl⟩ cert201 cert202
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked200 : Certificate.checkMask projection candidates clauses 661347142430061329400700647936717284033657795473379719102317682128133362314019448025024000 38685626229920002123759616 cert200 = true := by
  exact Certificate.checkMask_split projection candidates clauses 661347142430061329400700647936717284033657795473379719102317682128133362314019448025024000 38685626229920002123759616 661347142430061329400700647936717284033657795473379719102317682128133362314019448025026048 38685626229920002123761664 ⟨11, of_decide_eq_true rfl⟩ cert201 cert202 (by decide +kernel) checked201 checked202
/-- The coverage subtree at node 198; `checked198` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert198 : Certificate 303 1228 1652 := .split ⟨9, of_decide_eq_true rfl⟩ cert199 cert200
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked198 : Certificate.checkMask projection candidates clauses 661347142430061329400700647936717284033657795473379719102317682128133362314019448025023488 38685626229920002123759616 cert198 = true := by
  exact Certificate.checkMask_split projection candidates clauses 661347142430061329400700647936717284033657795473379719102317682128133362314019448025023488 38685626229920002123759616 661347142430061329400700647936717284033657795473379719102317682128133362314019448025024000 38685626229920002123760128 ⟨9, of_decide_eq_true rfl⟩ cert199 cert200 (by decide +kernel) checked199 checked200
/-- The coverage subtree at node 196; `checked196` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert196 : Certificate 303 1228 1652 := .split ⟨10, of_decide_eq_true rfl⟩ cert197 cert198
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked196 : Certificate.checkMask projection candidates clauses 661347142430061329400700647936717284033657795473379719102317682128133362314019448025022464 38685626229920002123759616 cert196 = true := by
  exact Certificate.checkMask_split projection candidates clauses 661347142430061329400700647936717284033657795473379719102317682128133362314019448025022464 38685626229920002123759616 661347142430061329400700647936717284033657795473379719102317682128133362314019448025023488 38685626229920002123760640 ⟨10, of_decide_eq_true rfl⟩ cert197 cert198 (by decide +kernel) checked197 checked198
/-- The coverage subtree at node 194; `checked194` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert194 : Certificate 303 1228 1652 := .split ⟨226, of_decide_eq_true rfl⟩ cert195 cert196
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked194 : Certificate.checkMask projection candidates clauses 661347142430061329400592808150048681474479127413031640579623133550443200024095033584025600 38685626229920002123759616 cert194 = true := by
  exact Certificate.checkMask_split projection candidates clauses 661347142430061329400592808150048681474479127413031640579623133550443200024095033584025600 38685626229920002123759616 661347142430061329400700647936717284033657795473379719102317682128133362314019448025022464 107839786668602559178668060348078522694548616375788519844416564756480 ⟨226, of_decide_eq_true rfl⟩ cert195 cert196 (by decide +kernel) checked195 checked196
/-- The coverage subtree at node 192; `checked192` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert192 : Certificate 303 1228 1652 := .split ⟨105, of_decide_eq_true rfl⟩ cert193 cert194
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked192 : Certificate.checkMask projection candidates clauses 661347142430061329400592808150048681474479127413031640579582568731235896683247139081453568 38685626229920002123759616 cert192 = true := by
  exact Certificate.checkMask_split projection candidates clauses 661347142430061329400592808150048681474479127413031640579582568731235896683247139081453568 38685626229920002123759616 661347142430061329400592808150048681474479127413031640579623133550443200024095033584025600 40564857892929570767896626331648 ⟨105, of_decide_eq_true rfl⟩ cert193 cert194 (by decide +kernel) checked193 checked194
/-- The coverage subtree at node 190; `checked190` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert190 : Certificate 303 1228 1652 := .split ⟨80, of_decide_eq_true rfl⟩ cert191 cert192
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked190 : Certificate.checkMask projection candidates clauses 661347142430061329400592808150048681474479127413031640579582568730026970863632509906747392 38685626229920002123759616 cert190 = true := by
  exact Certificate.checkMask_split projection candidates clauses 661347142430061329400592808150048681474479127413031640579582568730026970863632509906747392 38685626229920002123759616 661347142430061329400592808150048681474479127413031640579582568731235896683247139081453568 39894552049534631298465792 ⟨80, of_decide_eq_true rfl⟩ cert191 cert192 (by decide +kernel) checked191 checked192
/-- The coverage subtree at node 188; `checked188` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert188 : Certificate 303 1228 1652 := .split ⟨54, of_decide_eq_true rfl⟩ cert189 cert190
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked188 : Certificate.checkMask projection candidates clauses 661347142430061329400592808150048681474479127413031640579582568730026970845618111397265408 38685626229920002123759616 cert188 = true := by
  exact Certificate.checkMask_split projection candidates clauses 661347142430061329400592808150048681474479127413031640579582568730026970845618111397265408 38685626229920002123759616 661347142430061329400592808150048681474479127413031640579582568730026970863632509906747392 38685626247934400633241600 ⟨54, of_decide_eq_true rfl⟩ cert189 cert190 (by decide +kernel) checked189 checked190
/-- The coverage subtree at node 186; `checked186` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert186 : Certificate 303 1228 1652 := .split ⟨61, of_decide_eq_true rfl⟩ cert187 cert188
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked186 : Certificate.checkMask projection candidates clauses 661347142430061329400592808150048681474479127413031640579582568730026968539775102183571456 38685626229920002123759616 cert186 = true := by
  exact Certificate.checkMask_split projection candidates clauses 661347142430061329400592808150048681474479127413031640579582568730026968539775102183571456 38685626229920002123759616 661347142430061329400592808150048681474479127413031640579582568730026970845618111397265408 38685628535763011337453568 ⟨61, of_decide_eq_true rfl⟩ cert187 cert188 (by decide +kernel) checked187 checked188
/-- The coverage subtree at node 184; `checked184` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert184 : Certificate 303 1228 1652 := .split ⟨35, of_decide_eq_true rfl⟩ cert185 cert186
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked184 : Certificate.checkMask projection candidates clauses 661347142430061329400592808150048681474479127413031640579582568730026968539775067823833088 38685626229920002123759616 cert184 = true := by
  exact Certificate.checkMask_split projection candidates clauses 661347142430061329400592808150048681474479127413031640579582568730026968539775067823833088 38685626229920002123759616 661347142430061329400592808150048681474479127413031640579582568730026968539775102183571456 38685626229920036483497984 ⟨35, of_decide_eq_true rfl⟩ cert185 cert186 (by decide +kernel) checked185 checked186
/-- The coverage subtree at node 182; `checked182` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert182 : Certificate 303 1228 1652 := .split ⟨144, of_decide_eq_true rfl⟩ cert183 cert184
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked182 : Certificate.checkMask projection candidates clauses 661347142430061329400592808150048681474479127390730895381051945588491250267126706317852672 38685626229920002123759616 cert182 = true := by
  exact Certificate.checkMask_split projection candidates clauses 661347142430061329400592808150048681474479127390730895381051945588491250267126706317852672 38685626229920002123759616 661347142430061329400592808150048681474479127413031640579582568730026968539775067823833088 22300745198530623180221344502568363629740032 ⟨144, of_decide_eq_true rfl⟩ cert183 cert184 (by decide +kernel) checked183 checked184
/-- The coverage subtree at node 180; `checked180` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert180 : Certificate 303 1228 1652 := .split ⟨145, of_decide_eq_true rfl⟩ cert181 cert182
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked180 : Certificate.checkMask projection candidates clauses 661347142430061329400592808150048681474479127346129404983990699305419813721829983305891840 38685626229920002123759616 cert180 = true := by
  exact Certificate.checkMask_split projection candidates clauses 661347142430061329400592808150048681474479127346129404983990699305419813721829983305891840 38685626229920002123759616 661347142430061329400592808150048681474479127390730895381051945588491250267126706317852672 44601490397061246321757062775216725135720448 ⟨145, of_decide_eq_true rfl⟩ cert181 cert182 (by decide +kernel) checked181 checked182
/-- The coverage subtree at node 178; `checked178` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert178 : Certificate 303 1228 1652 := .split ⟨125, of_decide_eq_true rfl⟩ cert179 cert180
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked178 : Certificate.checkMask projection candidates clauses 661347142430061329400592808150048681474479127346129362448694834188111880800004054334865408 38685626229920002123759616 cert178 = true := by
  exact Certificate.checkMask_split projection candidates clauses 661347142430061329400592808150048681474479127346129362448694834188111880800004054334865408 38685626229920002123759616 661347142430061329400592808150048681474479127346129404983990699305419813721829983305891840 42535295865155993559151745931094786048 ⟨125, of_decide_eq_true rfl⟩ cert179 cert180 (by decide +kernel) checked179 checked180
/-- The coverage subtree at node 176; `checked176` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert176 : Certificate 303 1228 1652 := .split ⟨139, of_decide_eq_true rfl⟩ cert177 cert178
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked176 : Certificate.checkMask projection candidates clauses 661347142430061329400592808150048681474479127345432464161240752214938889603983793037803520 38685626229920002123759616 cert176 = true := by
  exact Certificate.checkMask_split projection candidates clauses 661347142430061329400592808150048681474479127345432464161240752214938889603983793037803520 38685626229920002123759616 661347142430061329400592808150048681474479127346129362448694834188111880800004054334865408 696898287454082011858617425940263420821504 ⟨139, of_decide_eq_true rfl⟩ cert177 cert178 (by decide +kernel) checked177 checked178
/-- The coverage subtree at node 174; `checked174` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert174 : Certificate 303 1228 1652 := .split ⟨142, of_decide_eq_true rfl⟩ cert175 cert176
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked174 : Certificate.checkMask projection candidates clauses 661347142430061329400592808150048681474479127339857277861608096429554960035821702661308416 38685626229920002123759616 cert174 = true := by
  exact Certificate.checkMask_split projection candidates clauses 661347142430061329400592808150048681474479127339857277861608096429554960035821702661308416 38685626229920002123759616 661347142430061329400592808150048681474479127345432464161240752214938889603983793037803520 5575186299632655824069555798082092500254720 ⟨142, of_decide_eq_true rfl⟩ cert175 cert176 (by decide +kernel) checked175 checked176
/-- The coverage subtree at node 527; `checked527` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert527 : Certificate 303 1228 1652 := (.reject ⟨654, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked527 : Certificate.checkMask projection candidates clauses 661347142430061329400592808150048681474479127339857277861608096429554960035821771380785152 38685626229919933404282880 cert527 = true := by
  decide +kernel
/-- The coverage subtree at node 173; `checked173` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert173 : Certificate 303 1228 1652 := .split ⟨36, of_decide_eq_true rfl⟩ cert174 cert527
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked173 : Certificate.checkMask projection candidates clauses 661347142430061329400592808150048681474479127339857277861608096429554960035821702661308416 38685626229919933404282880 cert173 = true := by
  exact Certificate.checkMask_split projection candidates clauses 661347142430061329400592808150048681474479127339857277861608096429554960035821702661308416 38685626229919933404282880 661347142430061329400592808150048681474479127339857277861608096429554960035821771380785152 38685626229920002123759616 ⟨36, of_decide_eq_true rfl⟩ cert174 cert527 (by decide +kernel) checked174 checked527
/-- The coverage subtree at node 171; `checked171` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert171 : Certificate 303 1228 1652 := .split ⟨286, of_decide_eq_true rfl⟩ cert172 cert173
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked171 : Certificate.checkMask projection candidates clauses 661222811620958882740053962588011976264454013302157940932247980435331670161568569317425152 38685626229919933404282880 cert171 = true := by
  exact Certificate.checkMask_split projection candidates clauses 661222811620958882740053962588011976264454013302157940932247980435331670161568569317425152 38685626229919933404282880 661347142430061329400592808150048681474479127339857277861608096429554960035821702661308416 124330809102446660538845562036705210025114037699336929360116032908916104173066748166144 ⟨286, of_decide_eq_true rfl⟩ cert172 cert173 (by decide +kernel) checked172 checked173
/-- The coverage subtree at node 169; `checked169` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert169 : Certificate 303 1228 1652 := .split ⟨230, of_decide_eq_true rfl⟩ cert170 cert171
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked169 : Certificate.checkMask projection candidates clauses 661222811620958882738328526001314335317595324336588684569135203192289073522777938261475328 38685626229919933404282880 cert169 = true := by
  exact Certificate.checkMask_split projection candidates clauses 661222811620958882738328526001314335317595324336588684569135203192289073522777938261475328 38685626229919933404282880 661222811620958882740053962588011976264454013302157940932247980435331670161568569317425152 1725436586697640946858688965569256363112777281728222868710564460232704 ⟨230, of_decide_eq_true rfl⟩ cert170 cert171 (by decide +kernel) checked170 checked171
/-- The coverage subtree at node 167; `checked167` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert167 : Certificate 303 1228 1652 := .split ⟨211, of_decide_eq_true rfl⟩ cert168 cert169
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked167 : Certificate.checkMask projection candidates clauses 661222811620958882738328522710305220675183240026650319454434193226817342255618211564257280 38685626229919933404282880 cert167 = true := by
  exact Certificate.checkMask_split projection candidates clauses 661222811620958882738328522710305220675183240026650319454434193226817342255618211564257280 38685626229919933404282880 661222811620958882738328526001314335317595324336588684569135203192289073522777938261475328 3291009114642412084309938365114701010004157357497079660101500928 ⟨211, of_decide_eq_true rfl⟩ cert168 cert169 (by decide +kernel) checked168 checked169
/-- The coverage subtree at node 165; `checked165` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert165 : Certificate 303 1228 1652 := .split ⟨287, of_decide_eq_true rfl⟩ cert166 cert167
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked165 : Certificate.checkMask projection candidates clauses 660974150002753989417250831586231810255133011951251645595713961238370762507111944876490752 38685626229919933404282880 cert165 = true := by
  exact Certificate.checkMask_split projection candidates clauses 660974150002753989417250831586231810255133011951251645595713961238370762507111944876490752 38685626229919933404282880 661222811620958882738328522710305220675183240026650319454434193226817342255618211564257280 248661618204893321077691124073410420050228075398673858720232027132205978426200092049408 ⟨287, of_decide_eq_true rfl⟩ cert166 cert167 (by decide +kernel) checked166 checked167
/-- The coverage subtree at node 163; `checked163` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert163 : Certificate 303 1228 1652 := .split ⟨202, of_decide_eq_true rfl⟩ cert164 cert165
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked163 : Certificate.checkMask projection candidates clauses 660974150002753989417250831579804058078097050849083797226349310828281950531980773535285248 38685626229919933404282880 cert163 = true := by
  exact Certificate.checkMask_split projection candidates clauses 660974150002753989417250831579804058078097050849083797226349310828281950531980773535285248 38685626229919933404282880 660974150002753989417250831586231810255133011951251645595713961238370762507111944876490752 6427752177035961102167848369364650448774438205051104745488384 ⟨202, of_decide_eq_true rfl⟩ cert164 cert165 (by decide +kernel) checked164 checked165
/-- The coverage subtree at node 528; `checked528` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert528 : Certificate 303 1228 1652 := (.reject ⟨235, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked528 : Certificate.checkMask projection candidates clauses 660974150002753989417250831579804058078097050849083797226349310828281950534232573348970496 38685626227668133590597632 cert528 = true := by
  decide +kernel
/-- The coverage subtree at node 162; `checked162` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert162 : Certificate 303 1228 1652 := .split ⟨51, of_decide_eq_true rfl⟩ cert163 cert528
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked162 : Certificate.checkMask projection candidates clauses 660974150002753989417250831579804058078097050849083797226349310828281950531980773535285248 38685626227668133590597632 cert162 = true := by
  exact Certificate.checkMask_split projection candidates clauses 660974150002753989417250831579804058078097050849083797226349310828281950531980773535285248 38685626227668133590597632 660974150002753989417250831579804058078097050849083797226349310828281950534232573348970496 38685626229919933404282880 ⟨51, of_decide_eq_true rfl⟩ cert163 cert528 (by decide +kernel) checked163 checked528
/-- The coverage subtree at node 160; `checked160` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert160 : Certificate 303 1228 1652 := .split ⟨296, of_decide_eq_true rfl⟩ cert161 cert162
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked160 : Certificate.checkMask projection candidates clauses 533659401481848609025472976054217923012380276244962781561590532743633119296772229398822912 38685626227668133590597632 cert160 = true := by
  exact Certificate.checkMask_split projection candidates clauses 533659401481848609025472976054217923012380276244962781561590532743633119296772229398822912 38685626227668133590597632 660974150002753989417250831579804058078097050849083797226349310828281950531980773535285248 127314748520905380391777855525586135065716774604121015664758778123334457462876677727059968 ⟨296, of_decide_eq_true rfl⟩ cert161 cert162 (by decide +kernel) checked161 checked162
/-- The coverage subtree at node 158; `checked158` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert158 : Certificate 303 1228 1652 := .split ⟨79, of_decide_eq_true rfl⟩ cert159 cert160
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked158 : Certificate.checkMask projection candidates clauses 533659401481848609025472976054217923012380276244962781561590532743028656386964914811469824 38685626227668133590597632 cert158 = true := by
  exact Certificate.checkMask_split projection candidates clauses 533659401481848609025472976054217923012380276244962781561590532743028656386964914811469824 38685626227668133590597632 533659401481848609025472976054217923012380276244962781561590532743633119296772229398822912 39290089137475448177950720 ⟨79, of_decide_eq_true rfl⟩ cert159 cert160 (by decide +kernel) checked159 checked160
/-- The coverage subtree at node 156; `checked156` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert156 : Certificate 303 1228 1652 := .split ⟨23, of_decide_eq_true rfl⟩ cert157 cert158
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked156 : Certificate.checkMask projection candidates clauses 533659401481848609025472976054217923012380276244962781561590532743028656386964914803081216 38685626227668133590597632 cert156 = true := by
  exact Certificate.checkMask_split projection candidates clauses 533659401481848609025472976054217923012380276244962781561590532743028656386964914803081216 38685626227668133590597632 533659401481848609025472976054217923012380276244962781561590532743028656386964914811469824 38685626227668133598986240 ⟨23, of_decide_eq_true rfl⟩ cert157 cert158 (by decide +kernel) checked157 checked158
/-- The coverage subtree at node 154; `checked154` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert154 : Certificate 303 1228 1652 := .split ⟨29, of_decide_eq_true rfl⟩ cert155 cert156
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked154 : Certificate.checkMask projection candidates clauses 533659401481848609025472976054217923012380276244962781561590532743028656386964914266210304 38685626227668133590597632 cert154 = true := by
  exact Certificate.checkMask_split projection candidates clauses 533659401481848609025472976054217923012380276244962781561590532743028656386964914266210304 38685626227668133590597632 533659401481848609025472976054217923012380276244962781561590532743028656386964914803081216 38685626227668134127468544 ⟨29, of_decide_eq_true rfl⟩ cert155 cert156 (by decide +kernel) checked155 checked156
/-- The coverage subtree at node 152; `checked152` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert152 : Certificate 303 1228 1652 := .split ⟨32, of_decide_eq_true rfl⟩ cert153 cert154
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked152 : Certificate.checkMask projection candidates clauses 533659401481848609025472976054217923012380276244962781561590532743028656386964909971243008 38685626227668133590597632 cert152 = true := by
  exact Certificate.checkMask_split projection candidates clauses 533659401481848609025472976054217923012380276244962781561590532743028656386964909971243008 38685626227668133590597632 533659401481848609025472976054217923012380276244962781561590532743028656386964914266210304 38685626227668137885564928 ⟨32, of_decide_eq_true rfl⟩ cert153 cert154 (by decide +kernel) checked153 checked154
/-- The coverage subtree at node 150; `checked150` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert150 : Certificate 303 1228 1652 := .split ⟨30, of_decide_eq_true rfl⟩ cert151 cert152
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked150 : Certificate.checkMask projection candidates clauses 533659401481848609025472976054217923012380276244962781561590532743028656386964908897501184 38685626227668133590597632 cert150 = true := by
  exact Certificate.checkMask_split projection candidates clauses 533659401481848609025472976054217923012380276244962781561590532743028656386964908897501184 38685626227668133590597632 533659401481848609025472976054217923012380276244962781561590532743028656386964909971243008 38685626227668134664339456 ⟨30, of_decide_eq_true rfl⟩ cert151 cert152 (by decide +kernel) checked151 checked152
/-- The coverage subtree at node 148; `checked148` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert148 : Certificate 303 1228 1652 := .split ⟨107, of_decide_eq_true rfl⟩ cert149 cert150
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked148 : Certificate.checkMask projection candidates clauses 533659401481848609025472976054217923012380276244962781561428273466199443023573330887213056 38685626227668133590597632 cert148 = true := by
  exact Certificate.checkMask_split projection candidates clauses 533659401481848609025472976054217923012380276244962781561428273466199443023573330887213056 38685626227668133590597632 533659401481848609025472976054217923012380276244962781561590532743028656386964908897501184 162259315514839591059711600885760 ⟨107, of_decide_eq_true rfl⟩ cert149 cert150 (by decide +kernel) checked149 checked150
/-- The coverage subtree at node 146; `checked146` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert146 : Certificate 303 1228 1652 := .split ⟨91, of_decide_eq_true rfl⟩ cert147 cert148
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked146 : Certificate.checkMask projection candidates clauses 533659401481848609025472976054217923012380276244962781561428270990319364452812781088964608 38685626227668133590597632 cert146 = true := by
  exact Certificate.checkMask_split projection candidates clauses 533659401481848609025472976054217923012380276244962781561428270990319364452812781088964608 38685626227668133590597632 533659401481848609025472976054217923012380276244962781561428273466199443023573330887213056 2514565704798428683388846080 ⟨91, of_decide_eq_true rfl⟩ cert147 cert148 (by decide +kernel) checked147 checked148
/-- The coverage subtree at node 144; `checked144` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert144 : Certificate 303 1228 1652 := .split ⟨55, of_decide_eq_true rfl⟩ cert145 cert146
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked144 : Certificate.checkMask projection candidates clauses 533659401481848609025472976054217923012380276244962781561428270990319364416783984070000640 38685626227668133590597632 cert144 = true := by
  exact Certificate.checkMask_split projection candidates clauses 533659401481848609025472976054217923012380276244962781561428270990319364416783984070000640 38685626227668133590597632 533659401481848609025472976054217923012380276244962781561428270990319364452812781088964608 38685626263696930609561600 ⟨55, of_decide_eq_true rfl⟩ cert145 cert146 (by decide +kernel) checked145 checked146
/-- The coverage subtree at node 142; `checked142` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert142 : Certificate 303 1228 1652 := .split ⟨292, of_decide_eq_true rfl⟩ cert143 cert144
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked142 : Certificate.checkMask projection candidates clauses 525702229699292022750986860083868789570772977832205218082380847360028812464583450061471744 38685626227668133590597632 cert142 = true := by
  exact Certificate.checkMask_split projection candidates clauses 525702229699292022750986860083868789570772977832205218082380847360028812464583450061471744 38685626227668133590597632 533659401481848609025472976054217923012380276244962781561428270990319364416783984070000640 7957171782556586274486115970349133441607298412757563479047423668976178179868667599126528 ⟨292, of_decide_eq_true rfl⟩ cert143 cert144 (by decide +kernel) checked143 checked144
/-- The coverage subtree at node 140; `checked140` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert140 : Certificate 303 1228 1652 := .split ⟨75, of_decide_eq_true rfl⟩ cert141 cert142
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked140 : Certificate.checkMask projection candidates clauses 525702229699292022750986860083868789570772977832205218082380847359991033532720492899762176 38685626227668133590597632 cert140 = true := by
  exact Certificate.checkMask_split projection candidates clauses 525702229699292022750986860083868789570772977832205218082380847359991033532720492899762176 38685626227668133590597632 525702229699292022750986860083868789570772977832205218082380847360028812464583450061471744 38723405159531090752307200 ⟨75, of_decide_eq_true rfl⟩ cert141 cert142 (by decide +kernel) checked141 checked142
/-- The coverage subtree at node 138; `checked138` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert138 : Certificate 303 1228 1652 := .split ⟨57, of_decide_eq_true rfl⟩ cert139 cert140
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked138 : Certificate.checkMask projection candidates clauses 525702229699292022750986860083868789570772977832205218082380847359991033388605304823906304 38685626227668133590597632 cert138 = true := by
  exact Certificate.checkMask_split projection candidates clauses 525702229699292022750986860083868789570772977832205218082380847359991033388605304823906304 38685626227668133590597632 525702229699292022750986860083868789570772977832205218082380847359991033532720492899762176 38685626371783321666453504 ⟨57, of_decide_eq_true rfl⟩ cert139 cert140 (by decide +kernel) checked139 checked140
/-- The coverage subtree at node 529; `checked529` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert529 : Certificate 303 1228 1652 := (.reject ⟨427, of_decide_eq_true rfl⟩)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked529 : Certificate.checkMask projection candidates clauses 525702229699292022750986860083868789570772977832205218082380847398676659616273438414503936 0 cert529 = true := by
  decide +kernel
/-- The coverage subtree at node 137; `checked137` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert137 : Certificate 303 1228 1652 := .split ⟨85, of_decide_eq_true rfl⟩ cert138 cert529
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked137 : Certificate.checkMask projection candidates clauses 525702229699292022750986860083868789570772977832205218082380847359991033388605304823906304 0 cert137 = true := by
  exact Certificate.checkMask_split projection candidates clauses 525702229699292022750986860083868789570772977832205218082380847359991033388605304823906304 0 525702229699292022750986860083868789570772977832205218082380847398676659616273438414503936 38685626227668133590597632 ⟨85, of_decide_eq_true rfl⟩ cert138 cert529 (by decide +kernel) checked138 checked529
/-- The coverage subtree at node 135; `checked135` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert135 : Certificate 303 1228 1652 := .split ⟨215, of_decide_eq_true rfl⟩ cert136 cert137
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked135 : Certificate.checkMask projection candidates clauses 525702229699292022750986807427722955292179628873191376247164687912443333114049677668417536 0 cert135 = true := by
  exact Certificate.checkMask_split projection candidates clauses 525702229699292022750986807427722955292179628873191376247164687912443333114049677668417536 0 525702229699292022750986860083868789570772977832205218082380847359991033388605304823906304 52656145834278593348959013841835216159447547700274555627155488768 ⟨215, of_decide_eq_true rfl⟩ cert136 cert137 (by decide +kernel) checked136 checked137
/-- The coverage subtree at node 133; `checked133` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert133 : Certificate 303 1228 1652 := .split ⟨110, of_decide_eq_true rfl⟩ cert134 cert135
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked133 : Certificate.checkMask projection candidates clauses 525702229699292022750986807427722955292179628873191376245866613697809626206917053586112512 0 cert133 = true := by
  exact Certificate.checkMask_split projection candidates clauses 525702229699292022750986807427722955292179628873191376245866613697809626206917053586112512 0 525702229699292022750986807427722955292179628873191376247164687912443333114049677668417536 1298074214633706907132624082305024 ⟨110, of_decide_eq_true rfl⟩ cert134 cert135 (by decide +kernel) checked134 checked135
/-- The coverage subtree at node 131; `checked131` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert131 : Certificate 303 1228 1652 := .split ⟨216, of_decide_eq_true rfl⟩ cert132 cert133
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked131 : Certificate.checkMask projection candidates clauses 525702229699292022750986702115431286734992930955163692575434294802714225657805799275134976 0 cert131 = true := by
  exact Certificate.checkMask_split projection candidates clauses 525702229699292022750986702115431286734992930955163692575434294802714225657805799275134976 0 525702229699292022750986807427722955292179628873191376245866613697809626206917053586112512 105312291668557186697918027683670432318895095400549111254310977536 ⟨216, of_decide_eq_true rfl⟩ cert132 cert133 (by decide +kernel) checked132 checked133
/-- The coverage subtree at node 129; `checked129` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert129 : Certificate 303 1228 1652 := .split ⟨48, of_decide_eq_true rfl⟩ cert130 cert131
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked129 : Certificate.checkMask projection candidates clauses 525702229699292022750986702115431286734992930955163692575434294802714225657524324298424320 0 cert129 = true := by
  exact Certificate.checkMask_split projection candidates clauses 525702229699292022750986702115431286734992930955163692575434294802714225657524324298424320 0 525702229699292022750986702115431286734992930955163692575434294802714225657805799275134976 281474976710656 ⟨48, of_decide_eq_true rfl⟩ cert130 cert131 (by decide +kernel) checked130 checked131
/-- The coverage subtree at node 127; `checked127` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert127 : Certificate 303 1228 1652 := .split ⟨201, of_decide_eq_true rfl⟩ cert128 cert129
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked127 : Certificate.checkMask projection candidates clauses 525702229699292022750986702112217410646474950404079768390751969597669819669958738627821568 0 cert127 = true := by
  exact Certificate.checkMask_split projection candidates clauses 525702229699292022750986702112217410646474950404079768390751969597669819669958738627821568 0 525702229699292022750986702115431286734992930955163692575434294802714225657524324298424320 3213876088517980551083924184682325205044405987565585670602752 ⟨201, of_decide_eq_true rfl⟩ cert128 cert129 (by decide +kernel) checked128 checked129
/-- The coverage subtree at node 125; `checked125` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert125 : Certificate 303 1228 1652 := .split ⟨81, of_decide_eq_true rfl⟩ cert126 cert127
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked125 : Certificate.checkMask projection candidates clauses 525702229699292022750986702112217410646474950404079768390751969595251968030729480278409216 0 cert125 = true := by
  exact Certificate.checkMask_split projection candidates clauses 525702229699292022750986702112217410646474950404079768390751969595251968030729480278409216 0 525702229699292022750986702112217410646474950404079768390751969597669819669958738627821568 2417851639229258349412352 ⟨81, of_decide_eq_true rfl⟩ cert126 cert127 (by decide +kernel) checked126 checked127
/-- The coverage subtree at node 123; `checked123` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert123 : Certificate 303 1228 1652 := .split ⟨278, of_decide_eq_true rfl⟩ cert124 cert125
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked123 : Certificate.checkMask projection candidates clauses 525701744032068966318718972246740704766748289802370005355871656642149533304658178976284672 0 cert123 = true := by
  exact Certificate.checkMask_split projection candidates clauses 525701744032068966318718972246740704766748289802370005355871656642149533304658178976284672 0 525702229699292022750986702112217410646474950404079768390751969595251968030729480278409216 485667223056432267729865476705879726660601709763034880312953102434726071301302124544 ⟨278, of_decide_eq_true rfl⟩ cert124 cert125 (by decide +kernel) checked124 checked125
/-- The coverage subtree at node 121; `checked121` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert121 : Certificate 303 1228 1652 := .split ⟨252, of_decide_eq_true rfl⟩ cert122 cert123
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked121 : Certificate.checkMask projection candidates clauses 525701744032061729313141639984526731580185246808129175981830054106897067205657684405682176 0 cert121 = true := by
  exact Certificate.checkMask_split projection candidates clauses 525701744032061729313141639984526731580185246808129175981830054106897067205657684405682176 0 525701744032068966318718972246740704766748289802370005355871656642149533304658178976284672 7237005577332262213973186563042994240829374041602535252466099000494570602496 ⟨252, of_decide_eq_true rfl⟩ cert122 cert123 (by decide +kernel) checked122 checked123
/-- The coverage subtree at node 119; `checked119` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert119 : Certificate 303 1228 1652 := .split ⟨34, of_decide_eq_true rfl⟩ cert120 cert121
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked119 : Certificate.checkMask projection candidates clauses 525701744032061729313141639984526731580185246808129175981830054106897067205657667225812992 0 cert119 = true := by
  exact Certificate.checkMask_split projection candidates clauses 525701744032061729313141639984526731580185246808129175981830054106897067205657667225812992 0 525701744032061729313141639984526731580185246808129175981830054106897067205657684405682176 17179869184 ⟨34, of_decide_eq_true rfl⟩ cert120 cert121 (by decide +kernel) checked120 checked121
/-- The coverage subtree at node 117; `checked117` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert117 : Certificate 303 1228 1652 := .split ⟨21, of_decide_eq_true rfl⟩ cert118 cert119
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked117 : Certificate.checkMask projection candidates clauses 525701744032061729313141639984526731580185246808129175981830054106897067205657667223715840 0 cert117 = true := by
  exact Certificate.checkMask_split projection candidates clauses 525701744032061729313141639984526731580185246808129175981830054106897067205657667223715840 0 525701744032061729313141639984526731580185246808129175981830054106897067205657667225812992 2097152 ⟨21, of_decide_eq_true rfl⟩ cert118 cert119 (by decide +kernel) checked118 checked119
/-- The coverage subtree at node 115; `checked115` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert115 : Certificate 303 1228 1652 := .split ⟨45, of_decide_eq_true rfl⟩ cert116 cert117
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked115 : Certificate.checkMask projection candidates clauses 525701744032061729313141639984526731580185246808129175981830054106897067205622482851627008 0 cert115 = true := by
  exact Certificate.checkMask_split projection candidates clauses 525701744032061729313141639984526731580185246808129175981830054106897067205622482851627008 0 525701744032061729313141639984526731580185246808129175981830054106897067205657667223715840 35184372088832 ⟨45, of_decide_eq_true rfl⟩ cert116 cert117 (by decide +kernel) checked116 checked117
/-- The coverage subtree at node 113; `checked113` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert113 : Certificate 303 1228 1652 := .split ⟨229, of_decide_eq_true rfl⟩ cert114 cert115
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked113 : Certificate.checkMask projection candidates clauses 525701744032061729312278921691177911106755902325344547800273665485375768886227167323652096 0 cert113 = true := by
  exact Certificate.checkMask_split projection candidates clauses 525701744032061729312278921691177911106755902325344547800273665485375768886227167323652096 0 525701744032061729313141639984526731580185246808129175981830054106897067205622482851627008 862718293348820473429344482784628181556388621521298319395315527974912 ⟨229, of_decide_eq_true rfl⟩ cert114 cert115 (by decide +kernel) checked114 checked115
/-- The coverage subtree at node 111; `checked111` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert111 : Certificate 303 1228 1652 := .split ⟨87, of_decide_eq_true rfl⟩ cert112 cert113
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked111 : Certificate.checkMask projection candidates clauses 525701744032061729312278921691177911106755902325344547800273665330633263975554632961261568 0 cert111 = true := by
  exact Certificate.checkMask_split projection candidates clauses 525701744032061729312278921691177911106755902325344547800273665330633263975554632961261568 0 525701744032061729312278921691177911106755902325344547800273665485375768886227167323652096 154742504910672534362390528 ⟨87, of_decide_eq_true rfl⟩ cert112 cert113 (by decide +kernel) checked112 checked113
/-- The coverage subtree at node 109; `checked109` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert109 : Certificate 303 1228 1652 := .split ⟨86, of_decide_eq_true rfl⟩ cert110 cert111
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked109 : Certificate.checkMask projection candidates clauses 525701744032061729312278921691177911106755902325344547800273665253262011520218365780066304 0 cert109 = true := by
  exact Certificate.checkMask_split projection candidates clauses 525701744032061729312278921691177911106755902325344547800273665253262011520218365780066304 0 525701744032061729312278921691177911106755902325344547800273665330633263975554632961261568 77371252455336267181195264 ⟨86, of_decide_eq_true rfl⟩ cert110 cert111 (by decide +kernel) checked110 checked111
/-- The coverage subtree at node 107; `checked107` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert107 : Certificate 303 1228 1652 := .split ⟨179, of_decide_eq_true rfl⟩ cert108 cert109
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked107 : Certificate.checkMask projection candidates clauses 525701744032061729312278921691177910340508131892400118621100151678107419710848804688265216 0 cert107 = true := by
  exact Certificate.checkMask_split projection candidates clauses 525701744032061729312278921691177910340508131892400118621100151678107419710848804688265216 0 525701744032061729312278921691177911106755902325344547800273665253262011520218365780066304 766247770432944429179173513575154591809369561091801088 ⟨179, of_decide_eq_true rfl⟩ cert108 cert109 (by decide +kernel) checked108 checked109
/-- The coverage subtree at node 105; `checked105` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert105 : Certificate 303 1228 1652 := .split ⟨153, of_decide_eq_true rfl⟩ cert106 cert107
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked105 : Certificate.checkMask projection candidates clauses 525701744032061729312278921691177910340508120474418576973421103211819664114887713626292224 0 cert105 = true := by
  exact Certificate.checkMask_split projection candidates clauses 525701744032061729312278921691177910340508120474418576973421103211819664114887713626292224 0 525701744032061729312278921691177910340508131892400118621100151678107419710848804688265216 11417981541647679048466287755595961091061972992 ⟨153, of_decide_eq_true rfl⟩ cert106 cert107 (by decide +kernel) checked106 checked107
/-- The coverage subtree at node 103; `checked103` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert103 : Certificate 303 1228 1652 := .split ⟨97, of_decide_eq_true rfl⟩ cert104 cert105
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked103 : Certificate.checkMask projection candidates clauses 525701744032061729312278921691177910340508120474418576973420944755494635586212526538391552 0 cert103 = true := by
  exact Certificate.checkMask_split projection candidates clauses 525701744032061729312278921691177910340508120474418576973420944755494635586212526538391552 0 525701744032061729312278921691177910340508120474418576973421103211819664114887713626292224 158456325028528675187087900672 ⟨97, of_decide_eq_true rfl⟩ cert104 cert105 (by decide +kernel) checked104 checked105
/-- The coverage subtree at node 101; `checked101` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert101 : Certificate 303 1228 1652 := .split ⟨101, of_decide_eq_true rfl⟩ cert102 cert103
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked101 : Certificate.checkMask projection candidates clauses 525701744032061729312278921691177910340508120474418576973418409454294179127409533131980800 0 cert101 = true := by
  exact Certificate.checkMask_split projection candidates clauses 525701744032061729312278921691177910340508120474418576973418409454294179127409533131980800 0 525701744032061729312278921691177910340508120474418576973420944755494635586212526538391552 2535301200456458802993406410752 ⟨101, of_decide_eq_true rfl⟩ cert102 cert103 (by decide +kernel) checked102 checked103
/-- The coverage subtree at node 99; `checked99` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert99 : Certificate 303 1228 1652 := .split ⟨102, of_decide_eq_true rfl⟩ cert100 cert101
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked99 : Certificate.checkMask projection candidates clauses 525701744032061729312278921691177910340508120474418576973413338851893266209803546319159296 0 cert99 = true := by
  exact Certificate.checkMask_split projection candidates clauses 525701744032061729312278921691177910340508120474418576973413338851893266209803546319159296 0 525701744032061729312278921691177910340508120474418576973418409454294179127409533131980800 5070602400912917605986812821504 ⟨102, of_decide_eq_true rfl⟩ cert100 cert101 (by decide +kernel) checked100 checked101
/-- The coverage subtree at node 97; `checked97` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert97 : Certificate 303 1228 1652 := .split ⟨73, of_decide_eq_true rfl⟩ cert98 cert99
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked97 : Certificate.checkMask projection candidates clauses 525701744032061729312278921691177910340508120474418576973413338851883821476837807028731904 0 cert97 = true := by
  exact Certificate.checkMask_split projection candidates clauses 525701744032061729312278921691177910340508120474418576973413338851883821476837807028731904 0 525701744032061729312278921691177910340508120474418576973413338851893266209803546319159296 9444732965739290427392 ⟨73, of_decide_eq_true rfl⟩ cert98 cert99 (by decide +kernel) checked98 checked99
/-- The coverage subtree at node 95; `checked95` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert95 : Certificate 303 1228 1652 := .split ⟨203, of_decide_eq_true rfl⟩ cert96 cert97
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked95 : Certificate.checkMask projection candidates clauses 525701744032061729312278921678322405986436198270082880234684038031706197526575464346320896 0 cert95 = true := by
  exact Certificate.checkMask_split projection candidates clauses 525701744032061729312278921678322405986436198270082880234684038031706197526575464346320896 0 525701744032061729312278921691177910340508120474418576973413338851883821476837807028731904 12855504354071922204335696738729300820177623950262342682411008 ⟨203, of_decide_eq_true rfl⟩ cert96 cert97 (by decide +kernel) checked96 checked97
/-- The coverage subtree at node 93; `checked93` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert93 : Certificate 303 1228 1652 := .split ⟨149, of_decide_eq_true rfl⟩ cert94 cert95
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked93 : Certificate.checkMask projection candidates clauses 525701744032061729312278921678322405986436197556459033881704097502563212801827896154947584 0 cert93 = true := by
  exact Certificate.checkMask_split projection candidates clauses 525701744032061729312278921678322405986436197556459033881704097502563212801827896154947584 0 525701744032061729312278921678322405986436198270082880234684038031706197526575464346320896 713623846352979940529142984724747568191373312 ⟨149, of_decide_eq_true rfl⟩ cert94 cert95 (by decide +kernel) checked94 checked95
/-- The coverage subtree at node 91; `checked91` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert91 : Certificate 303 1228 1652 := .split ⟨74, of_decide_eq_true rfl⟩ cert92 cert93
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked91 : Certificate.checkMask projection candidates clauses 525701744032061729312278921678322405986436197556459033881704097502544323335896417574092800 0 cert91 = true := by
  exact Certificate.checkMask_split projection candidates clauses 525701744032061729312278921678322405986436197556459033881704097502544323335896417574092800 0 525701744032061729312278921678322405986436197556459033881704097502563212801827896154947584 18889465931478580854784 ⟨74, of_decide_eq_true rfl⟩ cert92 cert93 (by decide +kernel) checked92 checked93
/-- The coverage subtree at node 89; `checked89` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert89 : Certificate 303 1228 1652 := .split ⟨183, of_decide_eq_true rfl⟩ cert90 cert91
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked89 : Certificate.checkMask projection candidates clauses 525701744032061729312278921678322393726471870629348167014927880300070854385983440105275392 0 cert89 = true := by
  exact Certificate.checkMask_split projection candidates clauses 525701744032061729312278921678322393726471870629348167014927880300070854385983440105275392 0 525701744032061729312278921678322405986436197556459033881704097502544323335896417574092800 12259964326927110866866776217202473468949912977468817408 ⟨183, of_decide_eq_true rfl⟩ cert90 cert91 (by decide +kernel) checked90 checked91
/-- The coverage subtree at node 87; `checked87` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert87 : Certificate 303 1228 1652 := .split ⟨52, of_decide_eq_true rfl⟩ cert88 cert89
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked87 : Certificate.checkMask projection candidates clauses 525701744032061729312278921678322393726471870629348167014927880300070854381479840477904896 0 cert87 = true := by
  exact Certificate.checkMask_split projection candidates clauses 525701744032061729312278921678322393726471870629348167014927880300070854381479840477904896 0 525701744032061729312278921678322393726471870629348167014927880300070854385983440105275392 4503599627370496 ⟨52, of_decide_eq_true rfl⟩ cert88 cert89 (by decide +kernel) checked88 checked89
/-- The coverage subtree at node 85; `checked85` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert85 : Certificate 303 1228 1652 := .split ⟨184, of_decide_eq_true rfl⟩ cert86 cert87
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked85 : Certificate.checkMask projection candidates clauses 525701744032061729312278921678322369206543216775126433281375445895123916481653885540270080 0 cert85 = true := by
  exact Certificate.checkMask_split projection candidates clauses 525701744032061729312278921678322369206543216775126433281375445895123916481653885540270080 0 525701744032061729312278921678322393726471870629348167014927880300070854381479840477904896 24519928653854221733733552434404946937899825954937634816 ⟨184, of_decide_eq_true rfl⟩ cert86 cert87 (by decide +kernel) checked86 checked87
/-- The coverage subtree at node 83; `checked83` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert83 : Certificate 303 1228 1652 := .split ⟨42, of_decide_eq_true rfl⟩ cert84 cert85
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked83 : Certificate.checkMask projection candidates clauses 525701744032061729312278921678322369206543216775126433281375445895123916481649487493758976 0 cert83 = true := by
  exact Certificate.checkMask_split projection candidates clauses 525701744032061729312278921678322369206543216775126433281375445895123916481649487493758976 0 525701744032061729312278921678322369206543216775126433281375445895123916481653885540270080 4398046511104 ⟨42, of_decide_eq_true rfl⟩ cert84 cert85 (by decide +kernel) checked84 checked85
/-- The coverage subtree at node 81; `checked81` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert81 : Certificate 303 1228 1652 := .split ⟨293, of_decide_eq_true rfl⟩ cert82 cert83
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked81 : Certificate.checkMask projection candidates clauses 509787400466948556763306689737624102323328619949611306323280598634542812577248419476701184 0 cert81 = true := by
  exact Certificate.checkMask_split projection candidates clauses 509787400466948556763306689737624102323328619949611306323280598634542812577248419476701184 0 525701744032061729312278921678322369206543216775126433281375445895123916481649487493758976 15914343565113172548972231940698266883214596825515126958094847260581103904401068017057792 ⟨293, of_decide_eq_true rfl⟩ cert82 cert83 (by decide +kernel) checked82 checked83
/-- The coverage subtree at node 79; `checked79` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert79 : Certificate 303 1228 1652 := .split ⟨234, of_decide_eq_true rfl⟩ cert80 cert81
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked79 : Certificate.checkMask projection candidates clauses 509787400466948556735699704350461847173589596500503204513476162745861266356598322581504000 0 cert79 = true := by
  exact Certificate.checkMask_split projection candidates clauses 509787400466948556735699704350461847173589596500503204513476162745861266356598322581504000 0 509787400466948556763306689737624102323328619949611306323280598634542812577248419476701184 27606985387162255149739023449108101809804435888681546220650096895197184 ⟨234, of_decide_eq_true rfl⟩ cert80 cert81 (by decide +kernel) checked80 checked81
/-- The coverage subtree at node 77; `checked77` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert77 : Certificate 303 1228 1652 := .split ⟨196, of_decide_eq_true rfl⟩ cert78 cert79
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked77 : Certificate.checkMask projection candidates clauses 509787400466948556735699704350361413545823409608281831882704840083203628669486898029297664 0 cert77 = true := by
  exact Certificate.checkMask_split projection candidates clauses 509787400466948556735699704350361413545823409608281831882704840083203628669486898029297664 0 509787400466948556735699704350461847173589596500503204513476162745861266356598322581504000 100433627766186892221372630771322662657637687111424552206336 ⟨196, of_decide_eq_true rfl⟩ cert78 cert79 (by decide +kernel) checked78 checked79
/-- The coverage subtree at node 75; `checked75` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert75 : Certificate 303 1228 1652 := .split ⟨186, of_decide_eq_true rfl⟩ cert76 cert77
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked75 : Certificate.checkMask projection candidates clauses 509787400466948556735699704350361315466108794191394896948495102463415877070183078278758400 0 cert75 = true := by
  exact Certificate.checkMask_split projection candidates clauses 509787400466948556735699704350361315466108794191394896948495102463415877070183078278758400 0 509787400466948556735699704350361413545823409608281831882704840083203628669486898029297664 98079714615416886934934209737619787751599303819750539264 ⟨186, of_decide_eq_true rfl⟩ cert76 cert77 (by decide +kernel) checked76 checked77
/-- The coverage subtree at node 73; `checked73` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert73 : Certificate 303 1228 1652 := .split ⟨170, of_decide_eq_true rfl⟩ cert74 cert75
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked73 : Certificate.checkMask projection candidates clauses 509787400466948556735699704350361315464612216514768052360254529194714403258055403354750976 0 cert73 = true := by
  exact Certificate.checkMask_split projection candidates clauses 509787400466948556735699704350361315464612216514768052360254529194714403258055403354750976 0 509787400466948556735699704350361315466108794191394896948495102463415877070183078278758400 1496577676626844588240573268701473812127674924007424 ⟨170, of_decide_eq_true rfl⟩ cert74 cert75 (by decide +kernel) checked74 checked75
/-- The coverage subtree at node 71; `checked71` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert71 : Certificate 303 1228 1652 := .split ⟨138, of_decide_eq_true rfl⟩ cert72 cert73
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked71 : Certificate.checkMask projection candidates clauses 509787400466948556735699704350361315464612216514419603216527488208127907660045272706220032 0 cert71 = true := by
  exact Certificate.checkMask_split projection candidates clauses 509787400466948556735699704350361315464612216514419603216527488208127907660045272706220032 0 509787400466948556735699704350361315464612216514768052360254529194714403258055403354750976 348449143727040986586495598010130648530944 ⟨138, of_decide_eq_true rfl⟩ cert72 cert73 (by decide +kernel) checked72 checked73
/-- The coverage subtree at node 69; `checked69` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert69 : Certificate 303 1228 1652 := .split ⟨71, of_decide_eq_true rfl⟩ cert70 cert71
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked69 : Certificate.checkMask projection candidates clauses 509787400466948556735699704350361315464612216514419603216527488208125546476803837883613184 0 cert69 = true := by
  exact Certificate.checkMask_split projection candidates clauses 509787400466948556735699704350361315464612216514419603216527488208125546476803837883613184 0 509787400466948556735699704350361315464612216514419603216527488208127907660045272706220032 2361183241434822606848 ⟨71, of_decide_eq_true rfl⟩ cert70 cert71 (by decide +kernel) checked70 checked71
/-- The coverage subtree at node 67; `checked67` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert67 : Certificate 303 1228 1652 := .split ⟨214, of_decide_eq_true rfl⟩ cert68 cert69
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked67 : Certificate.checkMask projection candidates clauses 509787400466948556735699678022288398325315542034912682298919408484351696339526024305868800 0 cert67 = true := by
  exact Certificate.checkMask_split projection candidates clauses 509787400466948556735699678022288398325315542034912682298919408484351696339526024305868800 0 509787400466948556735699704350361315464612216514419603216527488208125546476803837883613184 26328072917139296674479506920917608079723773850137277813577744384 ⟨214, of_decide_eq_true rfl⟩ cert68 cert69 (by decide +kernel) checked68 checked69
/-- The coverage subtree at node 65; `checked65` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert65 : Certificate 303 1228 1652 := .split ⟨43, of_decide_eq_true rfl⟩ cert66 cert67
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked65 : Certificate.checkMask projection candidates clauses 509787400466948556735699678022288398325315542034912682298919408484351696339517228212846592 0 cert65 = true := by
  exact Certificate.checkMask_split projection candidates clauses 509787400466948556735699678022288398325315542034912682298919408484351696339517228212846592 0 509787400466948556735699678022288398325315542034912682298919408484351696339526024305868800 8796093022208 ⟨43, of_decide_eq_true rfl⟩ cert66 cert67 (by decide +kernel) checked66 checked67
/-- The coverage subtree at node 63; `checked63` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert63 : Certificate 303 1228 1652 := .split ⟨235, of_decide_eq_true rfl⟩ cert64 cert65
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked63 : Certificate.checkMask projection candidates clauses 509787400466948556680485707247963888025837495136696478679310536706988603898217034422452224 0 cert63 = true := by
  exact Certificate.checkMask_split projection candidates clauses 509787400466948556680485707247963888025837495136696478679310536706988603898217034422452224 0 509787400466948556735699678022288398325315542034912682298919408484351696339517228212846592 55213970774324510299478046898216203619608871777363092441300193790394368 ⟨235, of_decide_eq_true rfl⟩ cert64 cert65 (by decide +kernel) checked64 checked65
/-- The coverage subtree at node 61; `checked61` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert61 : Certificate 303 1228 1652 := .split ⟨90, of_decide_eq_true rfl⟩ cert62 cert63
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked61 : Certificate.checkMask projection candidates clauses 509787400466948556680485707247963888025837495136696478679310535469048564612836759523328000 0 cert61 = true := by
  exact Certificate.checkMask_split projection candidates clauses 509787400466948556680485707247963888025837495136696478679310535469048564612836759523328000 0 509787400466948556680485707247963888025837495136696478679310536706988603898217034422452224 1237940039285380274899124224 ⟨90, of_decide_eq_true rfl⟩ cert62 cert63 (by decide +kernel) checked62 checked63
/-- The coverage subtree at node 59; `checked59` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert59 : Certificate 303 1228 1652 := .split ⟨198, of_decide_eq_true rfl⟩ cert60 cert61
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked59 : Certificate.checkMask projection candidates clauses 509787400466948556680485707247562153514772747567810988156225244818418013864391061314502656 0 cert59 = true := by
  exact Certificate.checkMask_split projection candidates clauses 509787400466948556680485707247562153514772747567810988156225244818418013864391061314502656 0 509787400466948556680485707247963888025837495136696478679310535469048564612836759523328000 401734511064747568885490523085290650630550748445698208825344 ⟨198, of_decide_eq_true rfl⟩ cert60 cert61 (by decide +kernel) checked60 checked61
/-- The coverage subtree at node 57; `checked57` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert57 : Certificate 303 1228 1652 := .split ⟨15, of_decide_eq_true rfl⟩ cert58 cert59
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked57 : Certificate.checkMask projection candidates clauses 509787400466948556680485707247562153514772747567810988156225244818418013864391061314469888 0 cert57 = true := by
  exact Certificate.checkMask_split projection candidates clauses 509787400466948556680485707247562153514772747567810988156225244818418013864391061314469888 0 509787400466948556680485707247562153514772747567810988156225244818418013864391061314502656 32768 ⟨15, of_decide_eq_true rfl⟩ cert58 cert59 (by decide +kernel) checked58 checked59
/-- The coverage subtree at node 55; `checked55` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert55 : Certificate 303 1228 1652 := .split ⟨50, of_decide_eq_true rfl⟩ cert56 cert57
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked55 : Certificate.checkMask projection candidates clauses 509787400466948556680485707247562153514772747567810988156225244818418013863265161407627264 0 cert55 = true := by
  exact Certificate.checkMask_split projection candidates clauses 509787400466948556680485707247562153514772747567810988156225244818418013863265161407627264 0 509787400466948556680485707247562153514772747567810988156225244818418013864391061314469888 1125899906842624 ⟨50, of_decide_eq_true rfl⟩ cert56 cert57 (by decide +kernel) checked56 checked57
/-- The coverage subtree at node 53; `checked53` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert53 : Certificate 303 1228 1652 := .split ⟨223, of_decide_eq_true rfl⟩ cert54 cert55
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked53 : Certificate.checkMask projection candidates clauses 509787400466948556680472227274228578194875414060267478340888426246206743577024609602502656 0 cert53 = true := by
  exact Certificate.checkMask_split projection candidates clauses 509787400466948556680472227274228578194875414060267478340888426246206743577024609602502656 0 509787400466948556680485707247562153514772747567810988156225244818418013863265161407627264 13479973333575319897333507543509815336818572211270286240551805124608 ⟨223, of_decide_eq_true rfl⟩ cert54 cert55 (by decide +kernel) checked54 checked55
/-- The coverage subtree at node 51; `checked51` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert51 : Certificate 303 1228 1652 := .split ⟨210, of_decide_eq_true rfl⟩ cert52 cert53
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked51 : Certificate.checkMask projection candidates clauses 509787400466948556680472225628724020873669371905298295783537921263470877943444746253893632 0 cert51 = true := by
  exact Certificate.checkMask_split projection candidates clauses 509787400466948556680472225628724020873669371905298295783537921263470877943444746253893632 0 509787400466948556680472227274228578194875414060267478340888426246206743577024609602502656 1645504557321206042154969182557350504982735865633579863348609024 ⟨210, of_decide_eq_true rfl⟩ cert52 cert53 (by decide +kernel) checked52 checked53
/-- The coverage subtree at node 49; `checked49` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert49 : Certificate 303 1228 1652 := .split ⟨243, of_decide_eq_true rfl⟩ cert50 cert51
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked49 : Certificate.checkMask projection candidates clauses 509787400466948542545695707401649384207289365961950169163666746258519212970595135912935424 0 cert49 = true := by
  exact Certificate.checkMask_split projection candidates clauses 509787400466948542545695707401649384207289365961950169163666746258519212970595135912935424 0 509787400466948556680472225628724020873669371905298295783537921263470877943444746253893632 14134776518227074636666380005943348126619871175004951664972849610340958208 ⟨243, of_decide_eq_true rfl⟩ cert50 cert51 (by decide +kernel) checked50 checked51
/-- The coverage subtree at node 47; `checked47` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert47 : Certificate 303 1228 1652 := .split ⟨208, of_decide_eq_true rfl⟩ cert48 cert49
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked47 : Certificate.checkMask projection candidates clauses 509787400466948542545695706990273244876987855423207873524329120012835246562200170075783168 0 cert47 = true := by
  exact Certificate.checkMask_split projection candidates clauses 509787400466948542545695706990273244876987855423207873524329120012835246562200170075783168 0 509787400466948542545695707401649384207289365961950169163666746258519212970595135912935424 411376139330301510538742295639337626245683966408394965837152256 ⟨208, of_decide_eq_true rfl⟩ cert48 cert49 (by decide +kernel) checked48 checked49
/-- The coverage subtree at node 45; `checked45` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert45 : Certificate 303 1228 1652 := .split ⟨162, of_decide_eq_true rfl⟩ cert46 cert47
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked45 : Certificate.checkMask projection candidates clauses 509787400466948542545695706990273244876982009416658549912656305273504381430121546345611264 0 cert45 = true := by
  exact Certificate.checkMask_split projection candidates clauses 509787400466948542545695706990273244876982009416658549912656305273504381430121546345611264 0 509787400466948542545695706990273244876987855423207873524329120012835246562200170075783168 5846006549323611672814739330865132078623730171904 ⟨162, of_decide_eq_true rfl⟩ cert46 cert47 (by decide +kernel) checked46 checked47
/-- The coverage subtree at node 43; `checked43` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert43 : Certificate 303 1228 1652 := .split ⟨288, of_decide_eq_true rfl⟩ cert44 cert45
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked43 : Certificate.checkMask projection candidates clauses 509290077230538755903540324742126424036881553265861202195215841296611221933109012970078208 0 cert43 = true := by
  exact Certificate.checkMask_split projection candidates clauses 509290077230538755903540324742126424036881553265861202195215841296611221933109012970078208 0 509787400466948542545695706990273244876982009416658549912656305273504381430121546345611264 497323236409786642155382248146820840100456150797347717440463976893159497012533375533056 ⟨288, of_decide_eq_true rfl⟩ cert44 cert45 (by decide +kernel) checked44 checked45
/-- The coverage subtree at node 41; `checked41` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert41 : Certificate 303 1228 1652 := .split ⟨298, of_decide_eq_true rfl⟩ cert42 cert43
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked41 : Certificate.checkMask projection candidates clauses 31083146917234336428902639781883774014454849377139536180728958015896992274836424228864 0 cert41 = true := by
  exact Certificate.checkMask_split projection candidates clauses 31083146917234336428902639781883774014454849377139536180728958015896992274836424228864 0 509290077230538755903540324742126424036881553265861202195215841296611221933109012970078208 509258994083621521567111422102344540262867098416484062659035112338595324940834176545849344 ⟨298, of_decide_eq_true rfl⟩ cert42 cert43 (by decide +kernel) checked42 checked43
/-- The coverage subtree at node 39; `checked39` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert39 : Certificate 303 1228 1652 := .split ⟨38, of_decide_eq_true rfl⟩ cert40 cert41
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked39 : Certificate.checkMask projection candidates clauses 31083146917234336428902639781883774014454849377139536180728958015896992274561546321920 0 cert39 = true := by
  exact Certificate.checkMask_split projection candidates clauses 31083146917234336428902639781883774014454849377139536180728958015896992274561546321920 0 31083146917234336428902639781883774014454849377139536180728958015896992274836424228864 274877906944 ⟨38, of_decide_eq_true rfl⟩ cert40 cert41 (by decide +kernel) checked40 checked41
/-- The coverage subtree at node 37; `checked37` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert37 : Certificate 303 1228 1652 := .split ⟨284, of_decide_eq_true rfl⟩ cert38 cert39
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked37 : Certificate.checkMask projection candidates clauses 444641622671294191249272707471508176339952305303840699959460074523711278210351104 0 cert37 = true := by
  exact Certificate.checkMask_split projection candidates clauses 444641622671294191249272707471508176339952305303840699959460074523711278210351104 0 31083146917234336428902639781883774014454849377139536180728958015896992274561546321920 31082702275611665134711390509176302506278509424834232340028998555822468563283335970816 ⟨284, of_decide_eq_true rfl⟩ cert38 cert39 (by decide +kernel) checked38 checked39
/-- The coverage subtree at node 35; `checked35` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert35 : Certificate 303 1228 1652 := .split ⟨146, of_decide_eq_true rfl⟩ cert36 cert37
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked35 : Certificate.checkMask projection candidates clauses 444641622671294191249272707471508176250749324509718207393317201433117832186429440 0 cert35 = true := by
  exact Certificate.checkMask_split projection candidates clauses 444641622671294191249272707471508176250749324509718207393317201433117832186429440 0 444641622671294191249272707471508176339952305303840699959460074523711278210351104 89202980794122492566142873090593446023921664 ⟨146, of_decide_eq_true rfl⟩ cert36 cert37 (by decide +kernel) checked36 checked37
/-- The coverage subtree at node 33; `checked33` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert33 : Certificate 303 1228 1652 := .split ⟨143, of_decide_eq_true rfl⟩ cert34 cert35
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked33 : Certificate.checkMask projection candidates clauses 444641622671294191249272707471508176239598951910452895822549342296793651433439232 0 cert33 = true := by
  exact Certificate.checkMask_split projection candidates clauses 444641622671294191249272707471508176239598951910452895822549342296793651433439232 0 444641622671294191249272707471508176250749324509718207393317201433117832186429440 11150372599265311570767859136324180752990208 ⟨143, of_decide_eq_true rfl⟩ cert34 cert35 (by decide +kernel) checked34 checked35
/-- The coverage subtree at node 31; `checked31` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert31 : Certificate 303 1228 1652 := .split ⟨141, of_decide_eq_true rfl⟩ cert32 cert33
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked31 : Certificate.checkMask projection candidates clauses 444641622671294191249272707471508176236811358760636567929857377512712606245191680 0 cert31 = true := by
  exact Certificate.checkMask_split projection candidates clauses 444641622671294191249272707471508176236811358760636567929857377512712606245191680 0 444641622671294191249272707471508176239598951910452895822549342296793651433439232 2787593149816327892691964784081045188247552 ⟨141, of_decide_eq_true rfl⟩ cert32 cert33 (by decide +kernel) checked32 checked33
/-- The coverage subtree at node 29; `checked29` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert29 : Certificate 303 1228 1652 := .split ⟨37, of_decide_eq_true rfl⟩ cert30 cert31
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked29 : Certificate.checkMask projection candidates clauses 444641622671294191249272707471508176236811358760636567929857377512712468806238208 0 cert29 = true := by
  exact Certificate.checkMask_split projection candidates clauses 444641622671294191249272707471508176236811358760636567929857377512712468806238208 0 444641622671294191249272707471508176236811358760636567929857377512712606245191680 137438953472 ⟨37, of_decide_eq_true rfl⟩ cert30 cert31 (by decide +kernel) checked30 checked31
/-- The coverage subtree at node 27; `checked27` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert27 : Certificate 303 1228 1652 := .split ⟨264, of_decide_eq_true rfl⟩ cert28 cert29
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked27 : Certificate.checkMask projection candidates clauses 414998847826541245220838535309284071826374242686232583535756236006686707618414592 0 cert27 = true := by
  exact Certificate.checkMask_split projection candidates clauses 414998847826541245220838535309284071826374242686232583535756236006686707618414592 0 444641622671294191249272707471508176236811358760636567929857377512712468806238208 29642774844752946028434172162224104410437116074403984394101141506025761187823616 ⟨264, of_decide_eq_true rfl⟩ cert28 cert29 (by decide +kernel) checked28 checked29
/-- The coverage subtree at node 25; `checked25` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert25 : Certificate 303 1228 1652 := .split ⟨209, of_decide_eq_true rfl⟩ cert26 cert27
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked25 : Certificate.checkMask projection candidates clauses 414998847826541244398086256648681050748889651407557331044388303189896775944110080 0 cert25 = true := by
  exact Certificate.checkMask_split projection candidates clauses 414998847826541244398086256648681050748889651407557331044388303189896775944110080 0 414998847826541245220838535309284071826374242686232583535756236006686707618414592 822752278660603021077484591278675252491367932816789931674304512 ⟨209, of_decide_eq_true rfl⟩ cert26 cert27 (by decide +kernel) checked26 checked27
/-- The coverage subtree at node 23; `checked23` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert23 : Certificate 303 1228 1652 := .split ⟨265, of_decide_eq_true rfl⟩ cert24 cert25
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked23 : Certificate.checkMask projection candidates clauses 355713298137035352341217912324232841928015419258749362256186020177845253568462848 0 cert23 = true := by
  exact Certificate.checkMask_split projection candidates clauses 355713298137035352341217912324232841928015419258749362256186020177845253568462848 0 414998847826541244398086256648681050748889651407557331044388303189896775944110080 59285549689505892056868344324448208820874232148807968788202283012051522375647232 ⟨265, of_decide_eq_true rfl⟩ cert24 cert25 (by decide +kernel) checked24 checked25
/-- The coverage subtree at node 21; `checked21` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert21 : Certificate 303 1228 1652 := .split ⟨78, of_decide_eq_true rfl⟩ cert22 cert23
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked21 : Certificate.checkMask projection candidates clauses 355713298137035352341217912324232841928015419258749362255883788722941596274786304 0 cert21 = true := by
  exact Certificate.checkMask_split projection candidates clauses 355713298137035352341217912324232841928015419258749362255883788722941596274786304 0 355713298137035352341217912324232841928015419258749362256186020177845253568462848 302231454903657293676544 ⟨78, of_decide_eq_true rfl⟩ cert22 cert23 (by decide +kernel) checked22 checked23
/-- The coverage subtree at node 19; `checked19` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert19 : Certificate 303 1228 1652 := .split ⟨49, of_decide_eq_true rfl⟩ cert20 cert21
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked19 : Certificate.checkMask projection candidates clauses 355713298137035352341217912324232841928015419258749362255883788722378646321364992 0 cert19 = true := by
  exact Certificate.checkMask_split projection candidates clauses 355713298137035352341217912324232841928015419258749362255883788722378646321364992 0 355713298137035352341217912324232841928015419258749362255883788722941596274786304 562949953421312 ⟨49, of_decide_eq_true rfl⟩ cert20 cert21 (by decide +kernel) checked20 checked21
/-- The coverage subtree at node 17; `checked17` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert17 : Certificate 303 1228 1652 := .split ⟨192, of_decide_eq_true rfl⟩ cert18 cert19
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked17 : Certificate.checkMask projection candidates clauses 355713298137035352341211635222497455247251583469326154589467686366934182286852096 0 cert17 = true := by
  exact Certificate.checkMask_split projection candidates clauses 355713298137035352341211635222497455247251583469326154589467686366934182286852096 0 355713298137035352341217912324232841928015419258749362255883788722378646321364992 6277101735386680763835789423207666416102355444464034512896 ⟨192, of_decide_eq_true rfl⟩ cert18 cert19 (by decide +kernel) checked18 checked19
/-- The coverage subtree at node 15; `checked15` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert15 : Certificate 303 1228 1652 := .split ⟨266, of_decide_eq_true rfl⟩ cert16 cert17
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked15 : Certificate.checkMask projection candidates clauses 237142198758023568227474946573601037605503119171710217013063120342831137535557632 0 cert15 = true := by
  exact Certificate.checkMask_split projection candidates clauses 237142198758023568227474946573601037605503119171710217013063120342831137535557632 0 355713298137035352341211635222497455247251583469326154589467686366934182286852096 118571099379011784113736688648896417641748464297615937576404566024103044751294464 ⟨266, of_decide_eq_true rfl⟩ cert16 cert17 (by decide +kernel) checked16 checked17
/-- The coverage subtree at node 13; `checked13` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert13 : Certificate 303 1228 1652 := .split ⟨190, of_decide_eq_true rfl⟩ cert14 cert15
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked13 : Certificate.checkMask projection candidates clauses 237142198758023568227473377298167190935312160224354415096459094753970021526929408 0 cert13 = true := by
  exact Certificate.checkMask_split projection candidates clauses 237142198758023568227473377298167190935312160224354415096459094753970021526929408 0 237142198758023568227474946573601037605503119171710217013063120342831137535557632 1569275433846670190958947355801916604025588861116008628224 ⟨190, of_decide_eq_true rfl⟩ cert14 cert15 (by decide +kernel) checked14 checked15
/-- The coverage subtree at node 11; `checked11` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert11 : Certificate 303 1228 1652 := .split ⟨157, of_decide_eq_true rfl⟩ cert12 cert13
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked11 : Certificate.checkMask projection candidates clauses 237142198758023568227473377298167008247607493861489639635855005218592564535361536 0 cert11 = true := by
  exact Certificate.checkMask_split projection candidates clauses 237142198758023568227473377298167008247607493861489639635855005218592564535361536 0 237142198758023568227473377298167190935312160224354415096459094753970021526929408 182687704666362864775460604089535377456991567872 ⟨157, of_decide_eq_true rfl⟩ cert12 cert13 (by decide +kernel) checked12 checked13
/-- The coverage subtree at node 9; `checked9` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert9 : Certificate 303 1228 1652 := .split ⟨152, of_decide_eq_true rfl⟩ cert10 cert11
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked9 : Certificate.checkMask projection candidates clauses 237142198758023568227473377298167002538616723037650115402711127420612019004375040 0 cert9 = true := by
  exact Certificate.checkMask_split projection candidates clauses 237142198758023568227473377298167002538616723037650115402711127420612019004375040 0 237142198758023568227473377298167008247607493861489639635855005218592564535361536 5708990770823839524233143877797980545530986496 ⟨152, of_decide_eq_true rfl⟩ cert10 cert11 (by decide +kernel) checked10 checked11
/-- The coverage subtree at node 7; `checked7` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert7 : Certificate 303 1228 1652 := .split ⟨267, of_decide_eq_true rfl⟩ cert8 cert9
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked7 : Certificate.checkMask projection candidates clauses 374167255119794442418240249901995372405929501786112 0 cert7 = true := by
  exact Certificate.checkMask_split projection candidates clauses 374167255119794442418240249901995372405929501786112 0 237142198758023568227473377298167002538616723037650115402711127420612019004375040 237142198758023568227473377297792835283496928595231875152809132048206089502588928 ⟨267, of_decide_eq_true rfl⟩ cert8 cert9 (by decide +kernel) checked8 checked9
/-- The coverage subtree at node 5; `checked5` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert5 : Certificate 303 1228 1652 := .split ⟨168, of_decide_eq_true rfl⟩ cert6 cert7
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked5 : Certificate.checkMask projection candidates clauses 22835963083295358096932726626919374010770784256 0 cert5 = true := by
  exact Certificate.checkMask_split projection candidates clauses 22835963083295358096932726626919374010770784256 0 374167255119794442418240249901995372405929501786112 374144419156711147060143317175368453031918731001856 ⟨168, of_decide_eq_true rfl⟩ cert6 cert7 (by decide +kernel) checked6 checked7
/-- The coverage subtree at node 3; `checked3` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert3 : Certificate 303 1228 1652 := .split ⟨154, of_decide_eq_true rfl⟩ cert4 cert5
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked3 : Certificate.checkMask projection candidates clauses 151115727451828646838272 0 cert3 = true := by
  exact Certificate.checkMask_split projection candidates clauses 151115727451828646838272 0 22835963083295358096932726626919374010770784256 22835963083295358096932575511191922182123945984 ⟨154, of_decide_eq_true rfl⟩ cert4 cert5 (by decide +kernel) checked4 checked5
/-- The coverage subtree at node 1; `checked1` gives its partial assignment as masks of
the coordinates fixed true and of those fixed false. -/
noncomputable def cert1 : Certificate 303 1228 1652 := .split ⟨77, of_decide_eq_true rfl⟩ cert2 cert3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem checked1 : Certificate.checkMask projection candidates clauses 0 0 cert1 = true := by
  exact Certificate.checkMask_split projection candidates clauses 0 0 151115727451828646838272 151115727451828646838272 ⟨77, of_decide_eq_true rfl⟩ cert2 cert3 (by decide +kernel) checked2 checked3
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem coverage (r : Row 303) (h : ∀ i, Satisfies (clauses i) r) :
    ∃ j, (fun i ↦ r (projection i)) = candidates j :=
  Certificate.coversMask projection candidates clauses cert1 checked1 r h
end TopologyByExample.Slices.CompactConnectedCWComplexes.Candidates
